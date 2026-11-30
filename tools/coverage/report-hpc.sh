#!/usr/bin/env bash
# Runs INSIDE the haskell:9.10.3-bookworm container (see measure.sh): `hpc`
# must be the one shipped with the GHC that built the binary, or it cannot
# read the .mix files. /cov = scratch/coverage, /src = the upstream checkout.
set -euo pipefail
cd /cov
HPCDIR=$(find /src/.stack-work/dist -type d -name hpc | head -1)
[ -n "$HPCDIR" ] || { echo "report-hpc: no hpc dir under /src/.stack-work/dist" >&2; exit 1; }
ls tix/*.tix >/dev/null 2>&1 || { echo "report-hpc: no tix files — did the suite run?" >&2; exit 1; }
hpc sum --union --output=suite.tix tix/*.tix
hpc report suite.tix --hpcdir="$HPCDIR" --srcdir=/src > hpc-total.txt
hpc report suite.tix --hpcdir="$HPCDIR" --srcdir=/src --per-module > hpc-per-module.txt
# `hpc draft` lists what never ran, per function: unused alternatives, named
# local functions, booleans never seen both ways. This, not the percentages,
# is the file to mine for gap candidates.
hpc draft  suite.tix --hpcdir="$HPCDIR" --srcdir=/src > hpc-draft.txt
rm -rf html && hpc markup suite.tix --hpcdir="$HPCDIR" --srcdir=/src --destdir=html >/dev/null
echo "tix files: $(ls tix/*.tix | wc -l | tr -d ' ')"
cat hpc-total.txt
