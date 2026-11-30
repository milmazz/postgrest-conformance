# HPC implementation-coverage measurement

Measures which PostgREST **expressions** the conformance suite executes, by
running the suite against a PostgREST built with GHC's Haskell Program
Coverage instrumentation. Answers "how much of the implementation do we
touch?", which the it-block census cannot.

**This does not run in scheduled CI, by design.** It needs a from-source
`stack build --coverage` of PostgREST (GHC 9.10.3) and a multi-GB tree. The
build took about ten minutes on a 10-core arm64 Mac on 2026-11-29; a slower
or colder host should budget an hour. The scheduled workflow runs the cheap
channels; this is local, on demand.

## One command

```sh
scripts/fresh-db                 # the fixture database must exist first
tools/coverage/measure.sh        # build (once per pin), run the suite, report
```

`measure.sh` checks out upstream at the **commit** in `PIN`, builds the
instrumented binary unless one built at that commit is already there, runs
the whole suite against it, and writes `hpc-summary.txt`, `hpc-draft.txt`,
`hpc-per-module.txt` and `html/` under `scratch/coverage/`. It stops before
reporting when the instrumented binary does not pass the suite. The rest of
this file is what the script does and why, for when it breaks.

## Where the rig lives

The scripts are tracked, in `tools/coverage/`; everything they produce sits
under `scratch/coverage/`, which is **gitignored**:

```
tools/coverage/
  measure.sh                 # the driver (host)
  build-instrumented.sh      # runs in haskell:9.10.3-bookworm
  postgrest-cov-wrapper      # per-process HPCTIXFILE wrapper, handed to `oracle run -bin`
  run-suite.sh               # runs the suite in golang:1.27-bookworm
  report-hpc.sh              # sums tix and emits reports, in the haskell container
  hpcsummary.py              # condenses per-module output into a sortable table
  itblock-census.py          # which upstream it-blocks cases/ and spec/ cite (no build needed)

scratch/coverage/
  postgrest/                 # upstream source checkout at the pinned commit
    .stack-work/dist/<arch>/ghc-9.10.3/hpc/   # .mix files (the coverage index)
    covbin/postgrest                           # the instrumented binary (~66 MB)
  tix/                       # one .tix per PostgREST process (106 at 860 cases)
  hpc-*.txt, html/           # the reports
```

Until 2026-11-29 the scripts themselves lived only in `scratch/`, so a fresh
clone could not repeat the measurement and the suite.4 numbers went stale
for three months (issue #41). Consequences that remain:

- **A fresh clone still has no binary.** The build is the cost.
- **The binary is pin-specific.** `measure.sh` stamps the commit it built at
  and rebuilds when `PIN` moves. Numbers from a binary built at another pin
  describe the *old* implementation — label every derived row with its pin.
- **The wrapper's paths are the container's** (`/repo/...`). It cannot take
  them from the environment: the oracle passes child processes only
  `PGRST_*` and `PATH`.

## Procedure

1. **Check out upstream at the pinned commit** into `scratch/coverage/postgrest`
   (the sha from `PIN`, not just the tag).

2. **Build instrumented** (`build-instrumented.sh`), which copies the binary
   to `covbin/postgrest`:
   ```sh
   stack build --coverage
   ```
   Must be a **glibc/dynamic** build, not the static musl release build — the
   release artifact carries no `.mix` index and cannot be measured. Two traps,
   each of which cost a failed build: the flag is `--coverage`
   (`--enable-coverage` is cabal's spelling and stack rejects it), and the
   image must be `haskell:9.10.3-bookworm` — the plain `haskell:9.10.3` tag is
   Debian bullseye, whose apt repositories stopped resolving when its LTS
   ended (the same wall `make db-up` hit).

3. **Run the suite against the wrapper.** `postgrest-cov-wrapper` gives every
   PostgREST process a unique `HPCTIXFILE` and then `exec`s the real binary, so
   `SIGTERM` from the oracle's `instance.Stop` reaches PostgREST directly and
   the RTS writes its tix on clean exit. Without the `exec`, the wrapper eats
   the signal and you get zero tix files.

   ```sh
   go run ./cmd/oracle run -bin /repo/tools/coverage/postgrest-cov-wrapper \
     -report /repo/scratch/coverage/report.json
   ```

   **The suite must still pass in full (860/860 at v16.6).** If the
   instrumented binary diverges from the release binary, the measurement is
   describing different software than the suite pins and the numbers are void.

4. **Sum and report** (`report-hpc.sh`, in a `haskell:9.10.3` container so
   `hpc` matches the building GHC exactly — a mismatched `hpc` will not read
   the `.mix` files):
   ```sh
   hpc sum --union --output=suite.tix tix/*.tix
   hpc report suite.tix --hpcdir=$HPCDIR --per-module
   ```

5. **Condense**: `hpcsummary.py` → module, expressions %, alternatives %,
   booleans %, raw missed-expression and missed-alternative counts, plus the
   whole-library and scoped totals.

## Three environment traps that cost real time

- **Sequence baseline, keyed by host.** `oracle run` restores every sequence
  to the baseline `db-setup` recorded, and files that record under the
  database **host** name (`tools/oracle/.cache/sequences/<host>_<port>_<db>.json`).
  The suite container reaches the database as `host.docker.internal`, so the
  run dies at once with `no sequence baseline` unless the record made under
  `localhost` is copied to that name — which `measure.sh` does. Same database,
  two names.

- **libpq version.** The instrumented glibc binary links a newer libpq than
  Debian bookworm ships. `run-suite.sh` installs `libpq5` +
  `postgresql-client-18` from the PGDG apt repo. Distro libpq fails at runtime.

- **Locale / stdio encoding.** The oracle's `BuildEnv` passes children only
  `PGRST_*` and `PATH`, so the GHC RTS sees no locale and falls back to ASCII
  stdio encoding. Instances whose config names the non-ASCII `SPECIAL` schema
  then **crash while logging it**. The official static musl binary defaults to
  UTF-8 and hides this; the glibc build honors locale. The wrapper therefore
  sets `LC_ALL=C.UTF-8` in the exec chain. Remove that line and the run fails
  in a way that looks like a suite bug.

## Reading the output

Use the **scoped** denominator for the headline, not the whole library. The
scope is the request-handling surface a black-box HTTP suite can reach:
`ApiRequest*`, `Plan*`, `Query*`, `Response*`, `RangeQuery`, `MediaType`,
`Error*`, `Auth`/`Auth.Jwt`/`Auth.Types`, `Cors`, `App`, `MainTx`. Excluded as
startup/infra/observability: `AppState*`, `Cache.Sieve`, `CLI`, `Client`,
`Config*`, `Logger*`, `Metrics`, `Network`, `Observation`, `SchemaCache*`,
`Admin`, `Unix`, `Debounce`, `TimeIt`, `Version`, `Auth.JwtCache`.

Mine **unused alternatives and named local functions**, not the declaration
percentage — `hpc` counts derived `Show`/`ToJSON` instances and record
accessors as declarations, which drags `*.Types` modules down for reasons that
have nothing to do with behavior.

**Boolean coverage is the sharpest signal.** At suite.4 it read 52% against 84%
expression coverage: nearly half the branch conditions were only ever observed
taking one value. The suite *runs through* those branches without ever
*discriminating* them — exactly the gap a coverage percentage hides.

`hpc-draft.txt` is the file to read for this: per function, it lists every
alternative, local function and boolean that never ran. It is how the v16.6
measurement found that `findRel`'s self-relationship branch had no case.

Totals wobble by an expression between runs of the same suite (17,710 and
17,711 on two consecutive 860-case runs); quote the percentage, not the last
digit.

## Baseline (v16.6.0-suite.1, pinned v16.6, measured 2026-11-29)

| Measure | 832 cases (before the batch) | 860 cases |
|---|---|---|
| Expression coverage, whole library (61 modules) | 85.8% (17,603/20,528) | 86.3% (17,710/20,528) |
| Expression coverage, scoped request path (30 modules) | 91.0% (11,590/12,735) | 91.8% (11,693/12,735) |
| Case-alternative coverage, scoped | 80.3% (1,108/1,380) | 81.7% (1,127/1,380) |
| Boolean branch coverage, whole binary | 56% (164/293) | 56% (165/293) |
| Upstream it-blocks cited by `cases/` | 45.3% (574/1,266) | 46.7% (591/1,266) |
| … cited by `cases/` or the `spec/` model | 49.4% (626/1,266) | 50.8% (643/1,266) |

The ranked misses from this run are in `COVERAGE.md`'s 2026-11-29 refresh box.

### Previous baseline (suite.4, pinned v16.0, measured 2026-08-23)

| Measure | Value |
|---|---|
| Expression coverage, whole library (60 modules) | 84.0% (16,971/20,195) |
| Expression coverage, scoped request path | 88.8% (11,261/12,685) |
| Case-alternative coverage, scoped | 78.2% (1,070/1,369) |
| Boolean branch coverage, whole binary | 52% (156/295) |
| Upstream it-blocks cited by `cases/` | 45.7% (579/1,266) |
| … cited by `cases/` or the `spec/` model | 50.6% (640/1,266) |

That run's rig and its write-up (`scratch/coverage/FINDINGS.md`) were never
tracked and are gone. Its it-block census came from a script that went with
them; the v16.6 figures above use `tools/coverage/itblock-census.py` (an
it-block is cited when any cited line or range falls inside it — pass spec
file names to list a file's it-blocks one by one), so the two censuses are not
comparable to the last it-block — the 579 → 574 "drop" across a tree that
only grew is method, not coverage.
