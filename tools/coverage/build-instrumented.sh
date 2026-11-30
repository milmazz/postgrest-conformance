#!/usr/bin/env bash
# Runs INSIDE the haskell:9.10.3-bookworm container (see measure.sh), with the
# upstream checkout mounted at /src. Builds PostgREST with HPC instrumentation
# as a glibc/dynamic binary and copies it to /src/covbin/postgrest. The .mix
# files (the coverage index) land in /src/.stack-work/dist/*/ghc-*/hpc/.
#
# Two things here cost a failed build each to find out:
#   - the plain `haskell:9.10.3` tag is Debian bullseye, whose apt repos are
#     gone (LTS ended 2026-08-31) — hence the -bookworm image and PGDG's
#     bookworm repo for libpq;
#   - the stack flag is `--coverage`; `--enable-coverage` is cabal's spelling
#     and stack rejects it.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq curl ca-certificates gnupg pkg-config zlib1g-dev >/dev/null
install -d /usr/share/postgresql-common/pgdg
curl -fsSL -o /usr/share/postgresql-common/pgdg/apt.postgresql.org.asc https://www.postgresql.org/media/keys/ACCC4CF8.asc
. /etc/os-release
echo "deb [signed-by=/usr/share/postgresql-common/pgdg/apt.postgresql.org.asc] https://apt.postgresql.org/pub/repos/apt ${VERSION_CODENAME}-pgdg main" > /etc/apt/sources.list.d/pgdg.list
apt-get update -qq
apt-get install -y -qq libpq-dev >/dev/null
echo "== toolchain: ghc $(ghc --numeric-version) / stack $(stack --numeric-version) / $(pg_config --version) / ${VERSION_CODENAME}"
cd /src
# -j caps: GHC at -O2 on PostgREST's larger modules is memory-hungry, and
# Docker Desktop's default VM has 8 GB.
stack --allow-different-user --system-ghc --no-install-ghc build \
  --coverage -j"${STACK_JOBS:-4}" --ghc-options="-j${GHC_JOBS:-3}" \
  --copy-bins --local-bin-path /src/covbin
ls -la /src/covbin
echo "== BUILD OK"
