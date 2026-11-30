#!/usr/bin/env bash
# Runs INSIDE the golang:*-bookworm container (see measure.sh), with the repo
# mounted at /repo. Runs the whole suite against the instrumented binary via
# postgrest-cov-wrapper; the fixture database is the host's oracle-pg
# container, already built by `oracle db-setup` (scripts/fresh-db).
#
# libpq comes from PGDG on purpose: the instrumented binary was linked against
# PGDG's libpq-dev, which is newer than the one Debian bookworm ships.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq curl ca-certificates gnupg >/dev/null
install -d /usr/share/postgresql-common/pgdg
curl -fsSL -o /usr/share/postgresql-common/pgdg/apt.postgresql.org.asc https://www.postgresql.org/media/keys/ACCC4CF8.asc
echo "deb [signed-by=/usr/share/postgresql-common/pgdg/apt.postgresql.org.asc] https://apt.postgresql.org/pub/repos/apt bookworm-pgdg main" > /etc/apt/sources.list.d/pgdg.list
apt-get update -qq
apt-get install -y -qq libpq5 postgresql-client-18 libgmp10 >/dev/null
if ldd /repo/scratch/coverage/postgrest/covbin/postgrest | grep -i 'not found'; then
  echo "run-suite: the instrumented binary has unresolved shared libraries" >&2
  exit 1
fi
/repo/tools/coverage/postgrest-cov-wrapper --version
mkdir -p /repo/scratch/coverage/tix
rm -f /repo/scratch/coverage/tix/*.tix
cd /repo/tools/oracle
go run ./cmd/oracle run -bin /repo/tools/coverage/postgrest-cov-wrapper \
  -report /repo/scratch/coverage/report.json "$@"
