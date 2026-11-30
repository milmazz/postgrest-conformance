#!/usr/bin/env bash
# HPC expression coverage of the pinned PostgREST, as exercised by the suite.
#
#   tools/coverage/measure.sh [--rebuild] [--db NAME]
#
# Builds an HPC-instrumented PostgREST at the commit in PIN (once; ~10 minutes
# on a warm stack cache, far longer on a cold one), runs the whole suite
# against it, and writes the reports to scratch/coverage/ (gitignored):
#
#   hpc-summary.txt     per-module table + whole-library and scoped totals
#   hpc-draft.txt       what never ran, per function — mine this for gaps
#   hpc-per-module.txt  raw `hpc report --per-module`
#   html/               `hpc markup`, line-by-line
#
# Needs Docker and a fixture database already built by `scripts/fresh-db`
# (the oracle-pg container on PGPORT, default 6432). Read-only towards the
# tree: nothing outside scratch/ and the oracle's own .cache/ is written.
#
# The numbers are only meaningful if the instrumented binary passes the suite
# in full — a divergence means it is not the software the suite pins. The
# script stops before reporting when the run is not green.
set -euo pipefail

REPO_ROOT="${REPO_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"
COV="$REPO_ROOT/scratch/coverage"
HASKELL_IMAGE="${HASKELL_IMAGE:-haskell:9.10.3-bookworm}"
GO_IMAGE="${GO_IMAGE:-golang:1.27-bookworm}"
DB_NAME="postgrest_conf_oracle"
PGPORT="${PGPORT:-6432}"
REBUILD=0

while [ $# -gt 0 ]; do
  case "$1" in
    --rebuild) REBUILD=1 ;;
    --db) shift; DB_NAME="${1:?--db needs a name}" ;;
    -h|--help) sed -n '2,20p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "measure: unknown argument: $1" >&2; exit 2 ;;
  esac
  shift
done

PIN_TAG="$(sed -n 's/^postgrest:[[:space:]]*//p' "$REPO_ROOT/PIN")"
PIN_SHA="$(sed -n 's/^commit:[[:space:]]*//p' "$REPO_ROOT/PIN")"
[ -n "$PIN_TAG" ] && [ -n "$PIN_SHA" ] || { echo "measure: cannot read tag/commit from PIN" >&2; exit 1; }
docker info >/dev/null 2>&1 || { echo "measure: Docker is not running" >&2; exit 1; }

echo "==> upstream checkout at $PIN_TAG ($PIN_SHA)"
mkdir -p "$COV"
if [ ! -d "$COV/postgrest/.git" ]; then
  git clone --quiet https://github.com/PostgREST/postgrest.git "$COV/postgrest"
fi
if [ "$(git -C "$COV/postgrest" rev-parse HEAD)" != "$PIN_SHA" ]; then
  git -C "$COV/postgrest" fetch --quiet --tags origin
  git -C "$COV/postgrest" checkout --quiet "$PIN_SHA"
fi

# The binary is pin-specific: one built at another commit measures other software.
STAMP="$COV/postgrest/covbin/.built-at"
if [ "$REBUILD" -eq 1 ] || [ ! -x "$COV/postgrest/covbin/postgrest" ] \
   || [ "$(cat "$STAMP" 2>/dev/null || true)" != "$PIN_SHA" ]; then
  echo "==> instrumented build (log: scratch/coverage/build.log)"
  docker run --rm -v "$COV/postgrest:/src" \
    -v "$REPO_ROOT/tools/coverage/build-instrumented.sh:/build-instrumented.sh:ro" \
    -v pgrst-stack-root:/root/.stack -w /src \
    "$HASKELL_IMAGE" /build-instrumented.sh > "$COV/build.log" 2>&1 \
    || { tail -30 "$COV/build.log" >&2; echo "measure: build failed" >&2; exit 1; }
  printf '%s\n' "$PIN_SHA" > "$STAMP"
else
  echo "==> instrumented build: up to date"
fi

# `oracle run` restores every sequence to the baseline `db-setup` recorded,
# and keys that record by the database HOST. Inside the container the host is
# host.docker.internal, so hand it the record made under the host's own name.
SEQ="$REPO_ROOT/tools/oracle/.cache/sequences"
HOST_KEY="${PGHOST:-localhost}_${PGPORT}_${DB_NAME}.json"
[ -f "$SEQ/$HOST_KEY" ] || {
  echo "measure: no sequence baseline for $DB_NAME ($SEQ/$HOST_KEY)." >&2
  echo "         Build the fixture database first: scripts/fresh-db" >&2
  exit 1
}
cp "$SEQ/$HOST_KEY" "$SEQ/host.docker.internal_${PGPORT}_${DB_NAME}.json"

echo "==> suite against the instrumented binary (log: scratch/coverage/run.log)"
if ! docker run --rm --add-host=host.docker.internal:host-gateway \
    -v "$REPO_ROOT:/repo" -v pgrst-go-cache:/root/.cache -v pgrst-go-mod:/go/pkg/mod \
    -e PGHOST=host.docker.internal -e PGPORT="$PGPORT" \
    "$GO_IMAGE" /repo/tools/coverage/run-suite.sh -db "$DB_NAME" > "$COV/run.log" 2>&1; then
  tail -40 "$COV/run.log" >&2
  echo "measure: the instrumented binary did not pass the suite — numbers would be void" >&2
  exit 1
fi
grep '^TOTAL' "$COV/run.log"

echo "==> hpc reports"
docker run --rm -v "$COV:/cov" -v "$COV/postgrest:/src" \
  -v "$REPO_ROOT/tools/coverage/report-hpc.sh:/report-hpc.sh:ro" \
  "$HASKELL_IMAGE" /report-hpc.sh
python3 "$REPO_ROOT/tools/coverage/hpcsummary.py" "$COV/hpc-per-module.txt" > "$COV/hpc-summary.txt"
tail -4 "$COV/hpc-summary.txt"
echo "done: reports in $COV"
