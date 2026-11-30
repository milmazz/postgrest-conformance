# Conformance case index

Cross-reference of the **860** conformance cases under [`cases/`](cases/).
Pinned target: **PostgREST v16.6** — re-pinned from v16.4 and re-verified
mechanically on **2026-11-29** at the 860-case state: 860 files, 860 distinct
integer ids, 0 schema violations, and every
`raw.githubusercontent.com/PostgREST/postgrest/<ref>/` URL across `spec/`
(18 files) and `cases/` — **2293** of them — carries the single ref `v16.6`,
matching `PIN`. This re-pin, too, moved line anchors and not just the ref:
v16.5 switched fourmolu to trailing commas (which permutes lines inside
records) and v16.5/v16.6 inserted code in `ApiRequest.hs`, `App.hs`,
`Error.hs`, `Plan.hs`, `Response.hs` and `Response/OpenAPI.hs`, so 1,036 `#L`
anchors, `source_line:` fields and prose line references were re-mapped to
the line holding the same content at v16.6, and every one of the 2,318
URL anchor endpoints was then checked against the v16.4 line it replaced
(see [`CHANGELOG.md`](CHANGELOG.md)). At the previous pin — **v16.4**,
re-pinned from v16.0 on **2026-10-02** at the 824-case state — the same scan
counted **2224**; that re-pin had to absorb upstream's fourmolu reformat and
the split of `test/io/test_io.py`. The 2193 → 2224 delta was that re-pin's
twelve new cases and the anchors of the claims it rewrote. (At the v16.0 pin,
on 2026-08-29, the same scan counted **2193**. The count read 2093 at the 762-case
state and 2149 right after the spread/aggregates passes — +56: 39 new
`source:` anchors, one per case, plus 17 in `spec/select.yaml`. The PR #18
review fold then moved 2149 to 2147: its `spec/ordering.yaml`
`order.spread_embed` rewrite dropped four raw URLs from the gap text and
added one entry anchor (62 → 59), while `spec/select.yaml` gained one
gap-list Source (69 → 70) — the review's own sentence here said 2149,
measured before its own edit, which is the same self-referential drift it
was correcting elsewhere. From that corrected 2147, the `--ready` CLI pass
added 18 to reach **2165**: 4 case anchors, 3 section anchors in
`spec/config.yaml` (Client.hs, CLI.hs, Network.hs), and 11 more from that
pass's review fold, which moved the four `--ready` error strings out of YAML
comments into a machine-readable `cli.ready_flag.messages:` map — five
flavors carrying a `source:` and a `message_source:` each, plus one
`exit_source:`. Further back, an earlier revision said 2088; the
same scan at that state returns 2090, so that figure was a miscount. From
2165 the `db-aggregates-enabled` in-db pass added 7 to reach **2172**, and the select nested-empty-projection pass added 4 to reach **2176**, and the PGRST200 noRelBetweenHint pass added 17 to reach **2193**: case
1749's own `source:` plus the three corroborating URLs in its `notes:` (the
`no-defaults.config` file value, the `db_config.sql` role setting and the
`no-defaults-with-db.config` golden — the three that make the assertion
discriminating), and three key-level anchors in `spec/config.yaml`. Zero
refs are stale at any of these states.) The state verified
includes the
**2026-08-22 mutations citation-audit fix pass** (cases **1360, 1368, 1373**:
PGRST205 messages re-qualified to the request's active schema
`mutations.…`, anchors moved onto `Error.hs#L255` — now committed at
`80015a1`) **and the 2026-08-23 headers citation-audit fix pass** (issue #4:
case **1573** gains `config: {server-trace-header: ""}` pinning upstream's
`configServerTraceHeader = Nothing` context, `spec/headers.yaml` gains the
matching CONFIG CONTEXT note; no `source:` anchor moved — see
[`COVERAGE.md`](COVERAGE.md) → *Review status*) **and the 2026-08-23
spread/aggregates pass** (cases **11100–11138**: the two spread to-many
contexts, aggregates on spreads, and select's first overflow band) **and the
2026-08-24 `--ready` CLI pass** (cases **1745–1748**: the four
pre-connection and connection failure flavors of the `--ready` health-check
flag, plus the `cli.ready_flag` model section and its two gaps) **and the
2026-08-29 `db-aggregates-enabled` in-db pass** (case **1749**, closing the
config band: the first entry of `dbSettingsNames` driven through
`ALTER ROLE … SET pgrst.*`, plus the `reloadable_keys_cased` map and the
key's `reloadable:` block in `spec/config.yaml`). The
tree's
implementation-anchored `source:` count stands at **60** (with 2
docs-anchored: 1279, 1682); the "53" figures quoted in the pass narratives
below are historical snapshots of earlier states.

Each case is one YAML file `NNNN_<slug>.yaml` validated against
[`case.schema.json`](case.schema.json). Cases are grouped into 17 feature
areas; each area owns a non-overlapping id band. At runtime the database is
built from the **numbered fixture chain** `fixtures/01_roles.sql` …
`fixtures/07_analyze.sql` (see [`fixtures/README.md`](fixtures/README.md) and
[`HARNESS.md`](HARNESS.md)); the per-area fixture *fragments* this index maps
each area to are preserved at [`fixtures/provenance/`](fixtures/provenance/)
(frozen, historical — not loaded at runtime) except `headers.sql` and
`rpc.sql`, which live on as **live generator inputs** at
[`fixtures/inputs/`](fixtures/inputs/).

> **Path note (suite scaffolded out of milmazz/bier).** This index was written
> while the suite lived inside [milmazz/bier](https://github.com/milmazz/bier)
> and its narrative retains that repo's paths as provenance. Read them mapped:
> `cases/` → `cases/`, `fixtures/<f>` →
> `fixtures/provenance/<f>` (or `fixtures/inputs/<f>` for `headers.sql` /
> `rpc.sql`), `conformance/fixtures.sql` → the consolidated base now split into
> `fixtures/02_base.sql`+`06_area_schemas.sql`, and harness internals
> (`test/support/*.ex`, `lib/bier/*`, `mix bier.fixtures.load`) → the
> implementer contract in [`HARNESS.md`](HARNESS.md), which formalizes the same
> behavior repo-independently. The loader's area-schema code itself
> (`lib/mix/tasks/bier.fixtures.load.ex`: `isolate_mutations/1`,
> `isolate_representations/1`, the mirror loop) moved here verbatim as
> [`tools/regen_area_schemas.exs`](tools/regen_area_schemas.exs); present-tense
> citations name that file, and a `bier.fixtures.load.ex:<lines>` citation left
> in a dated record describes the bier-era file, whose "function-heavy areas
> are NOT mirrored" comment (`:28-34`) survives only as the `@mirror_schemas`
> list at `tools/regen_area_schemas.exs:5`.

The `schema:` field inside a case is a **fixture-set label, not a filename**:
the harness contract ([`HARNESS.md`](HARNESS.md) §"Schema → Accept-Profile";
reference implementation `test/support/http_case.ex` in bier) sends any label
other than `null`/`public`/`test` as an `Accept-Profile: <label>` header, so
the label must name a schema the shared conformance server exposes *or*
resolve through one of its aliases / profile lists. Several labels are not
schema names on disk — `unicode` → `تست`, `multi` → the `v1`/`v2` pair — and
several are overridden by an explicit header. See the **Label caveats**
section below.

The first `/`-delimited segment of each case's `feature:` field is the
**authoritative** area assignment. The id bands below are derived from what is on
disk now; read the `feature:` prefix if a row ever looks ambiguous.

> **Non-contiguous bands.** **Six** areas do not occupy a single contiguous
> range and regenerating this file must preserve that rather than collapsing it:
>
> - **select** (new 2026-08-23) uses **11100–11165** on top of its full primary
>   band **1100–1149** (all 50 primary ids are in use). Unlike every earlier
>   overflow, this one is **declared**: `spec/select.yaml` claims the closed
>   range **[11100..11199]** (follow-up 19's convention), so 11166–11199 are
>   reserved for select and **only** ids past 11199 are up for future band
>   grabs. `11100` sorts immediately after `1110` in a *lexical* listing, so
>   these 66 interleave with select's **own** 1110–1119 block — the only
>   self-interleaving band in the tree, chosen so the collision stays inside
>   one area.
> - **auth** uses **11800–11818** on top of its full primary band **1450–1499**
>   (all 50 primary ids are in use). `11800` sorts immediately after `1180` in a
>   *lexical* listing, so they interleave with the filters area's 1180–1199 cases
>   unless ids are sorted **numerically**.
> - **operators** uses **10200–10236** on top of its full primary band
>   **1050–1099** (all 50 primary ids are in use) — 37 contiguous ids with no
>   gaps, and **10237+ is free**. `10200` sorts immediately after `1020`
>   lexically, so these 37 interleave with the *ordering* area's 1200-block the
>   same way auth's do with filters'.
> - **mutations** (new this pass) uses **11400–11405 + 11407–11415** on top of its
>   now-full primary band **1350–1399** (all 50 primary ids are in use; 1398 and
>   1399 took the last two). **11406 is absent on purpose** — see below —
>   and **11416+ is free**. `11400` sorts immediately after `1140` lexically, so
>   these 15 interleave with the *select* area's 1140–1149 block.
> - **representations** uses **1300–1327 + 1330–1333** — **32** cases, one single
>   internal hole at **1328–1329**, which is per-sub-feature spacing before the
>   PUT block starts at 1330. **1315–1319 and 1325–1327 are all occupied**
>   (headers-only/no-PK/duplicate-token/unknown-token, then the two
>   `return=`-not-echoed cases and the fixed `Preference-Applied` order), so this
>   area's only free primary ids are 1328, 1329 and 1334–1349. An earlier
>   revision of this page described 1315–1319 and 1325–1329 as empty spacing;
>   that was stale — always re-derive the band from the `feature:` prefix.
> - **content_negotiation** uses **12400–12401** on top of its
>   now-full primary band **1600–1649** (all 50 primary ids are in use; 1647,
>   1648 and 1649 took the last three). **12402+ is free.** It is the tree's
>   **fourth** 5-digit band and the **only one that lands in an empty lexical
>   neighbourhood**: `12400` sorts between `1232` (ordering's last) and `1250`
>   (pagination's first), i.e. into the free 1233–1249 slice, so it interleaves
>   with nothing. That is luck, not design — `content_negotiation.yaml` declares
>   no overflow range, exactly as `operators.yaml` and `mutations.yaml` do not.
>
> **There are now FIVE 5-digit bands, so `ls cases/` is actively
> misleading — always `ls | sort -n`.** The `feature:` prefix remains
> authoritative; an id's numeric neighbourhood never decides its area.
>
> **The domain_representations pass opened NO fifth band and left the area
> contiguous, which is the first time an area that grew by 16 cases did not have
> to make a band decision.** Its primary band had room: **1800–1820 → 1800–1836**,
> unbroken, with **1837–1849 free** before the area's slice ends. That is worth
> naming because the four 5-digit bands all came from areas whose primary band
> filled at 50 while nobody was watching the headroom — **the domain_representations
> band is 50 wide (1800–1849) and is now 74 % used**, so the next substantial pass
> here *will* face follow-up 19's question. The `computed_rels_datarep_response`
> gap already reserves **[1837..1849]** in prose for the case it would enable, which
> is the closest thing in the tree to an area declaring its own headroom.
>
> **An id was REUSED this pass, which no previous pass has done, and it is the
> single most misleading thing on disk if you read ids as stable handles.**
> `1623_octet_stream_no_charset.yaml` was **deleted** and `1623` re-issued to
> `1623_octet_stream_not_registered_scalar_rpc_406.yaml` — a different request
> (`GET /rpc/add_them` instead of `POST /rpc/unnamed_bytea_param`), a different
> sub-feature (`octet-stream/not-registered-406` instead of
> `octet-stream/no-charset`) and the opposite expectation (**406/PGRST107**
> instead of 200). The deleted case's assertion was not dropped: its
> no-charset `Content-Type` claim was **folded into case 1622**, which now
> asserts it directly alongside `body_raw` byte equality. **Contrast 11406**,
> where the mutations pass deleted a case and left the id permanently vacant so
> the deletion stayed visible. Two deletions, two opposite conventions, and
> nothing on disk says which is right — see
> [`COVERAGE.md`](COVERAGE.md) → follow-up 26. In the meantime: **an id
> cited in an older document may not name the case that document meant.**
>
> **The openapi pass supplies a THIRD convention, and it is the only one that
> costs nothing.** Case **1689** was authored, found red for a harness reason
> (its `config:` block is inert outside `@variant_case_ids`), and **withdrawn
> before it was ever committed** — so `1689` never appears in git history, the
> band is a clean contiguous **1650–1688**, and 1689 is simply the next free id.
> The behavior is not lost: `openapi.yaml` carries it as an entry with
> `cases: []` that spells the case out verbatim for restoration. **Three passes,
> three conventions — reuse (1623), permanent vacancy (11406), never-consumed
> (1689) — and follow-up 26 now has a third data point that arguably settles it:
> the cheapest place to withdraw a case is before it has an id on disk.**
>
> **The internal gap at 11406 is a different kind of hole from every other gap on
> this page and must not be closed up.** Representations' 1328–1329 gap is
> sub-feature spacing. **11406 marks a case that was written and then
> deleted**: it would have asserted PUT + `Prefer: return=minimal`
> (`UpsertSpec.hs#L543`), and it was dropped on discovering that representations
> case **1332** already mirrors that it-block with strictly stronger assertions
> (it also asserts the empty body). `spec/mutations.yaml`'s gaps record the
> deletion and re-aim the entry at what genuinely is uncovered — the
> **case-sensitive-identifier** flavor, upstream's quoted `/UnitTest` relation,
> which the fixture DB does not have.
>
> **The FIVE overflow bands now follow five placements and TWO declarations —
> and the fifth area (select, 2026-08-23) is the first to declare its range
> at the moment it opened it,** which is the outcome follow-up 19 asked for.
> `spec/filters.yaml` *declares* `[10600..10799]` as its area's closed
> overflow range (and has used none of it); `spec/select.yaml` declares
> **[11100..11199]** and has used 11100–11165 of it; `spec/operators.yaml`
> declares nothing — its band exists only as the ids on disk;
> `spec/mutations.yaml` likewise declares nothing and chose 11400+, which
> lands numerically *between* operators' and auth's ranges;
> `spec/content_negotiation.yaml` declares nothing either and chose 12400+,
> the highest so far. `rpc` still holds 1400–1443 with only 1444–1449 free
> before auth starts at 1450, while its audit left **five** open findings
> that need more than six cases — when it opens a band, follow the
> declare-at-open precedent (avoid [11100..11199] and 11400–11415/11800+/
> 12400+). See [`COVERAGE.md`](COVERAGE.md) → follow-up 19.
>
> **`config` is the first area to exhaust its primary band.** Case **1749**
> (2026-08-29) took the last free id: the band is now 1700–**1749** and
> `observability` starts at 1750, so config has **zero** headroom and the next
> config case must open an overflow band. Per the precedent above, declare its
> closed range in `spec/config.yaml` at the moment it is opened, and avoid every
> range already in use (10200–10236, [10600..10799], [11100..11199],
> 11400–11415, 11800–11818, 12400–12401).
>
> **2026-10-02 (v16.4 re-pin): config opened that band — the tree's SIXTH
> 5-digit band, and the second declared at the moment it opened.**
> `spec/config.yaml` declares **[11700..11799]** closed; 11700–11707 are in
> use (the deprecated jwt-role-claim-key syntax and jwt-cache-max-entries
> through the in-database source), 11708+ is free. It ends exactly where
> auth's overflow begins, and auth itself grew contiguously in the same pass
> to **11800–11821** (three deprecated-syntax role-claim cases), so the two
> bands now abut: 11799 | 11800. The same pass added openapi's **1690** and
> deliberately left **1689** unused — `spec/openapi.yaml` still spells out
> the withdrawn 1689 verbatim for restoration, and reusing its number for a
> different behavior would repeat the 1623 ambiguity.

## Area <-> id band <-> fixture fragment

Re-derived from `cases/*.yaml` on **2026-11-29** at the 860-case state,
after the v16.6 re-sync added **11145–11165** to select, **1585–1590** to
headers and **1535** to errors (the table had last been brought to 832,
through the v16.4 re-pin at 824 and issues #31/#32). Earlier: 2026-08-29 —
after case **1749**
(`db-aggregates-enabled` through the in-database source) closed the config
band at **1700–1749** (2026-08-24 saw the `--ready` CLI pass add
**1745–1748** to the same band; 2026-08-23 saw three derivations: before the
select passes, unchanged from 2026-08-22; after the spread/aggregates pass
added **11100–11121**; and after the m2m spread pass added
**11122–11138**): every count, id band and `schema:`-label
distribution below matches the files on disk at that date.
The *Fixture fragment* column names each area's historical fragment (now under
`fixtures/provenance/`, frozen, or `fixtures/inputs/` for the two live
generator inputs); at runtime all areas load from the single numbered chain
`fixtures/01_roles.sql` … `fixtures/07_analyze.sql`.

| Area | Cases | Id band | Fixture fragment | `schema:` labels used |
|------|------:|---------|------------------|-----------------------|
| url_grammar | 36 | 1000–1035 | `fixtures/provenance/url_grammar.sql` + `fixtures/provenance/url_grammar.delta.sql` (case 1029's `test.pgrst_reserved_chars` and case 1035's `test."Server Today"`, both folded) | `test` (18), `multi` (14), `unicode` (3), `ordering` (1) |
| operators | 87 | 1050–1099, 10200–10236 | `fixtures/provenance/operators.sql` + `fixtures/provenance/operators.delta.sql` (`test.items_with_different_col_types`, `test.tsearch_to_tsvector`, the `test.tsvector_not_null`/`tsvector_not_empty` domains and the `test.text_search_vector(test.tsearch_to_tsvector)` computed field, all folded) | `operators` (87) |
| **select** | **116** | **1100–1149, 11100–11165** | `fixtures/provenance/select.sql` + `fixtures/provenance/select.delta.sql` (**folded twice, both 2026-08-23**: the nine-table factories family — factories, process_categories, processes, process_costs, supervisors, process_supervisor, factory_buildings, budget_categories, budget_expenses — enabling the spread-to-many/aggregates-on-spreads cases 11100–11121; then the operators + process_operator m2m pair, enabling 11122–11138. The 2026-08-29 nested-empty-projection pair **11139–11140** needed **no** fixture change — it reuses the factories/processes/process_costs chain of the first fold, and so does the unresolvable-empty-embed quartet **11141–11144** (issue #31; `clients` is a base-fixture table), and so does the 2026-11-29 coverage batch **11145–11165** (issue #41): the ten remaining SpreadQueriesSpec shapes ride the same factories/operators families plus the base fixture's `country`/`capital` and `entities` chains, and the self-reference, hint-shape and computed-relationship embeds use `organizations`, `users`/`tasks`/`users_tasks`, `projects`/`clients` and `designers`/`videogames`, all already loaded) | `test` (116) |
| filters | 50 | 1150–1199 | `fixtures/provenance/filters.sql` | `test` (50) |
| ordering | 33 | 1200–1232 | `fixtures/provenance/ordering.sql` | `ordering` (30), `test` (2), `mutations` (1) |
| pagination | 39 | 1250–1288 | `fixtures/provenance/pagination.sql` (**no delta** — the v16.0 re-sync added eleven cases and zero fixture objects) | `pagination` (39) |
| representations | 32 | 1300–1327, 1330–1333 | `fixtures/provenance/representations.sql` (**no delta**) | `representations` (31), `rpc` (1 — case 1326, the RPC half of the "`return=` echoed only for mutations" rule) |
| **mutations** | **65** | **1350–1399, 11400–11405, 11407–11415** | `fixtures/provenance/mutations.sql` (**no delta** — the v16.0 re-sync added seventeen cases and zero fixture objects) | `mutations` (65) |
| **rpc** | **44** | **1400–1443** | `fixtures/inputs/rpc.sql` + `fixtures/provenance/rpc.delta.sql` (`test."true"()`, folded — the v16.0 re-sync's three later cases 1441–1443 needed **no** new objects, and `fixtures.sql` was not modified at all) | `rpc` (40), `test` (4) |
| **auth** | **72** | **1450–1499 + 11800–11821** | `fixtures/provenance/auth.sql` (**no delta** — the v16.4 re-pin's three deprecated role-claim-key cases 11819–11821 reuse `/authors_only`) | `auth` (72) |
| **errors** | **36** | **1500–1535** | `fixtures/provenance/errors.sql` + `fixtures/provenance/errors.delta.sql` (cases 1523/1524's `test.infinite_inserts` + `test.infinite_recursion`, folded — the PGRST200 hint cases 1527–1530 and the embedded-42703 alias cases 1531–1534 needed **no** new object, nor did the v16.6 escaped-exception envelope case 1535, which targets `/items`) | `test` (36) |
| **headers** | **41** | **1550–1590** | `fixtures/inputs/headers.sql` + `fixtures/provenance/headers.delta.sql` (`test.get_vary_header_override()`, folded — the v16.5 strict-preference ordering cases 1585–1590 needed **no** new object: three of them target a relation or function that must NOT exist) | `headers` (40), `test` (1) |
| **content_negotiation** | **52** | **1600–1649, 12400–12401** | `fixtures/provenance/content_negotiation.sql` + `fixtures/provenance/content_negotiation.delta.sql` (**folded twice** — the vendored media-type domains + handlers on 2026-08-08, then on **2026-08-09** the octet-stream **correction**: the new `public."application/octet-stream"` domain plus `test.unnamed_bytea_param` **re-declared in place** to return that domain instead of plain `bytea`, without which case 1622 is unreachable) | `test` (52) |
| **openapi** | **40** | **1650–1688, 1690** | `fixtures/provenance/openapi.sql` + `fixtures/provenance/openapi.delta.sql` (the mixed-case schema `"SCHEMA_v3"` for case 1690, folded 2026-10-02 at the v16.4 re-pin; the v16.0 re-sync before it had added six cases and touched **no** fixture object) | `test` (38), `openapi_no_comment` (1 — case 1654), `SCHEMA_v3` (1 — case 1690) |
| **config** | **58** | **1700–1749, 11700–11707** | `fixtures/provenance/config.sql` (**no delta** — cases 1749 and 11707 need no fixture object: their `db_config_authenticator` role is built by each case's own `preconditions_sql`) | `config` (58) |
| observability | 22 | 1750–1771 | `fixtures/provenance/observability.sql` (**no delta** — the v16.0 re-sync added two cases and zero fixture objects; its `.sql` change is a comment-only provenance re-pin) | `observability` (22) |
| **domain_representations** | **37** | **1800–1836** | `fixtures/provenance/domain_representations.sql` + `fixtures/provenance/domain_representations.delta.sql` (`test.evil_friends_with_column_default`, folded 2026-08-09 — the channel was opened, used and emptied inside a single pass, a first) | `domain_representations` (36), `test` (1 — case **1822**, and the label is load-bearing: see **Label caveats**) |

Total: **860 cases**, **17 areas**, **17 fixture fragments**
(plus **10** `*.delta.sql` write channels under `fixtures/provenance/`, all
currently **comment-only**: stripping comment and blank lines leaves zero
lines in every one. Each carries a `-- Folded into … on <date> …` provenance
line and no DDL. **Three** are dated 2026-08-08 (`headers`, `ordering`,
`rpc`); **five** are dated 2026-08-09 (`content_negotiation`, `url_grammar`,
`errors`, `operators`, and `domain_representations`) — those eight name the
bier-era fold target `../fixtures.sql`; the **ninth**, `select.delta.sql`
(folded **twice** on 2026-08-23 — the factories family, then the
operators/process_operator m2m pair), is the first folded in this
standalone repo and names the real target `../02_base.sql`. The
**tenth**, `openapi.delta.sql` (folded 2026-10-02 at the v16.4 re-pin — the
mixed-case schema `"SCHEMA_v3"` for case 1690), names the same target. **There is
still no `mutations.delta.sql` and no `representations.delta.sql`.** See
[`fixtures/README.md`](fixtures/README.md) for who may write which file).

**The domain_representations re-sync DID add a fixture object**, unlike the three
passes before it. `test.evil_friends_with_column_default`
(`id public.devil_int DEFAULT 420, name text`) lands in `fixtures.sql` section 4
beside its sibling `test.evil_friends`; no seeds, no GRANT, no name collision.
It exists to make one precedence rule observable — with `Prefer: missing=default`
the **COLUMN** default (420) beats the DOMAIN default (666), which case **1822**
asserts and case **1814** contrasts against `test.evil_friends`, whose column
carries no default of its own. **Read the `schema: test` label on 1822 before
moving it**: the loader view-mirrors this table into the area schemas like any
other `test` relation, and an auto-updatable view resolves the missing INSERT
column against the *view's* `devil_int` default first — so the mirror answers
**666** and the base table answers **420**. The mirror is not wrong, it is a
different question, and only the base table expresses upstream's.

**`content_negotiation.delta.sql` is the first channel to be folded TWICE, and
its second fold is the first in the tree to CHANGE an existing definition rather
than append a new object.** `test.unnamed_bytea_param(bytea)` was transcribed
into `fixtures.sql` as `RETURNS bytea`; upstream declares it
`returns "application/octet-stream"` — the mime-named **DOMAIN**
(`schema.sql#L2372`). The return type is the *only* thing that registers an
octet-stream handler (`SchemaCache.hs#L1016` ships json/csv/geo+json/`*/*` and
nothing else), so under the old transcription case **1622** could not reach its
200 at all: it would negotiate to 406/PGRST107. The fold adds
`public."application/octet-stream"` (section 3c) and re-declares the routine in
place (section 6). **Read the fold note in `fixtures.sql` before assuming this
made anything green** — it says so plainly: 1622 was *already* passing, because
`lib/bier/rpc.ex:288` offers octet-stream for any scalar RPC result regardless
of return type, which is precisely the over-permissive behavior the **new** case
1623 was written to catch. The fold is upstream-fidelity groundwork that keeps
1622 reachable once `lib/` narrows handler discovery; it is not a green-maker.
Deliberately **no** aggregate over the new domain and **no** GRANT, which is
what keeps 1623 (`test.add_them`, scalar) and 1624 (`test.get_lines`, SETOF —
excluded by the discovery query's `NOT proretset`) at 406.

**The mutations re-sync added no channel and no fixture object either**, and its
band is where that constraint bites hardest. `fixtures.sql` does not appear in
`git status`. All 17 new cases run against relations the consolidated fixture
already had — but **the `mutations` schema is a view mirror of `test` except for
ten relations** the loader replaces with independent real tables (`items`,
`articles`, `complex_items`, `tiobe_pls`, `simple_pk`, `no_pk`, `single_unique`,
`compound_unique`, `safe_update_items`, `safe_delete_items`;
`isolate_mutations/1`, `tools/regen_area_schemas.exs:541-544`, a
**hard-coded** list that no fixtures delta can extend). Ten of the seventeen new
cases target relations outside it — `menagerie` (11402), `json_table` (11403),
`car_models` (11408, 11409, 11414), `only_pk` (11410, 11411), `tasks`/`projects`
(11412), `students`/`students_info` (11413), `users` (11415) — so nine of them
write through auto-updatable views onto the shared `test.*` tables and are
contained only by the conformance server's `db_tx_end: :rollback`
(`test/support/conformance_server.ex:194`); 11409 expects a 405 and never reaches
the database. **Read that before adding a mutations case**: the dependency is
inherited silently, and the area's remaining gaps mostly need relations that must
be *real tables* under `mutations`, which is a loader change rather than a delta.
See [`COVERAGE.md`](COVERAGE.md) → *Known gaps → mutations*.

**The rpc re-sync added no channel and no fixture object.** `fixtures.sql` does
not appear in `git status`; `rpc.delta.sql` is unchanged from the `test."true"()`
fold. All three new cases run against routines the consolidated fixture already
had — `rpc.ret_void` (1441, shared with 1409) and `rpc.variadic_param` (1442,
shared with 1415/1416) — or, for 1443, against the deliberate *absence* of
`test.sayhell` beside the present `test.sayhello`. Its audit's three
fixture-blocked findings were left **open and recorded** rather than
approximated; see [`COVERAGE.md`](COVERAGE.md) → *Known gaps → rpc*.

> **Fixture provenance, changed since the last revision.**
> `fixtures/inputs/rpc.sql` was re-pinned from `blob/v14.12` to `blob/v16.0` (commit
> `6b25f05`, comment-only, after re-verifying all 23 vendored routines at v16.0).
> It is the **second** fragment re-pinned, after `observability.sql`. **Six**
> fragments still carry **43** `v14.12` provenance URLs — `ordering.sql` 27,
> `errors.sql` 5, `auth.sql` 4, `mutations.sql` 3, `config.sql` 2, `filters.sql`
> 2. See [`COVERAGE.md`](COVERAGE.md) → follow-ups 14 and 24.

Each area's `feature:` prefix matches its area name exactly, so the area is
recoverable directly from the case file:

```sh
grep -h '^feature:' cases/1800_format_single_domain_column.yaml
# feature: domain_representations/read/format_single_column
```

## Label caveats

- **RESOLVED this pass, and it was the openapi re-sync's largest single
  correction.** The three labels `openapi`, `openapi_no_schema_comment` and
  `openapi_variadic` named schemas that **do not exist on disk** —
  `mix bier.fixtures.load` creates none of them, and every object the openapi
  cases assert over lives in `test`. All 33 openapi cases that carried one have
  been relabelled: **31** `openapi` → `test`, **1** `openapi_variadic` → `test`,
  and case **1654** `openapi_no_schema_comment` → **`openapi_no_comment`**, which
  *does* exist (`fixtures.sql#L247`, granted at `#L2002`) and is the only schema
  its variant instance exposes. The band's label distribution is now
  `test` (38) + `openapi_no_comment` (1).

  > **Why this was not cosmetic.** The harness turns any label other than
  > `nil`/`public`/`test` into an `Accept-Profile: <label>` request header
  > (`test/support/http_case.ex#L60-71`), so those 33 cases shipped
  > `Accept-Profile: openapi`. PostgREST generates the root document **for the
  > requested profile** — upstream asserts exactly that, at
  > `IgnorePrivOpenApiSpec.hs#L49-58` (tables) and `#L81-89` (functions) — so
  > against a faithful implementation every path and definition assertion in the
  > area would have been read out of an **empty** document. They passed only
  > because Bier dispatches the root path before resolving the profile and builds
  > from `hd(db_schemas)`. **A spec must not depend on that.** `test` is also the
  > faithful label: upstream's `OpenApiSpec` runs under
  > `configDbSchemas = ["test"]` (`SpecHelper.hs#L151`) and issues a bare
  > `get "/"`, which is what the harness's suppression of the `test` label
  > reproduces on the wire.
  >
  > A prior machine verification listed `openapi -> openapi` among its unknown
  > label schemas, and the loader's own comment
  > (`lib/mix/tasks/bier.fixtures.load.ex:28-34`) confirms the absence is
  > **intentional**: "function-heavy areas (rpc, openapi, headers) are
  > intentionally NOT mirrored". The finding stayed open across four passes
  > because nothing failed. See [`COVERAGE.md`](COVERAGE.md) →
  > *Open verification findings* → item 2, which tracked the downstream symptom
  > (case **1652** able to return 406 for two different reasons) and is now
  > closable on the label half.
- **`multi`** is not a schema either — it stands for the `v1`/`v2` profile pair
  routed by `db_profile_default` / `db_profile_schemas`
  (`test/support/conformance_server.ex:184-185`). All the relations these cases
  target (`parents`, `children`, `get_parents_below`) exist in both `v1` and
  `v2`; case 1024 deliberately targets one that exists only in `v2`.

  > **Where the label is actually resolved matters, and it is not the harness.**
  > `multi` is neither a DB schema nor a `db_schema_aliases` key; it resolves
  > only because **implementation code** carries a hard-coded allowlist of
  > conformance labels — `@profile_aliases ~w(headers multi)` at
  > `lib/bier/plugs/action_controller.ex:479`, consumed at `:504`. Re-verified on
  > disk this pass.
  >
  > **Six cases, not four, actually send the label.** The harness injects
  > `Accept-Profile` with `Map.put_new`, so a case escapes the injection only by
  > spelling out **`Accept-Profile`** itself — spelling out `Content-Profile` is
  > not enough. Of the fourteen `multi` cases, **1005, 1006, 1007, 1008, 1011 and
  > 1012** receive `Accept-Profile: multi` (re-derived mechanically at the
  > 762-case state). Three of the six expect success (**1005**/**1008** → 200,
  > **1011** → 201) and so depend on the allowlist. Recorded in
  > [`COVERAGE.md`](COVERAGE.md) → *Open verification findings*: a genuine
  > finding, not a bookkeeping note, because 1008's own `notes:` claim "no
  > `Accept-Profile` header" while the harness always sends one.
- **`unicode`** aliases the schema `تست` via `db_schema_aliases`
  (`test/support/conformance_server.ex:181`); **`test`**, `public` and `null`
  suppress the `Accept-Profile` header entirely.
- **`headers` is never actually applied on case 1574.** The harness sets
  `Accept-Profile` with `Map.put_new` (`test/support/http_case.ex:69`), so a case
  that spells the header out itself wins over its label. 1574 sends
  `Accept-Profile: SPECIAL "@/\#~_-` explicitly, and relation `names` exists in
  that schema (confirmed by direct catalog query this pass). **Fifteen** cases
  override their label this way in total — re-derived mechanically: **1009, 1010,
  1011, 1012, 1013, 1014, 1017, 1018, 1023, 1024, 1558, 1559, 1560, 1574, 1583**
  — of which **twelve** spell out `Accept-Profile` (the suppressing header) and
  **three** only `Content-Profile` (**1011, 1012, 1559**), which does **not**
  suppress the injection.
- **`ordering` appears under `url_grammar`** (case 1028, the legacy embed
  target-name case, reuses the ordering fixture set), and **`test` appears under
  `rpc`** (four cases, re-derived on disk: **1433**, **1439** and **1443**, whose
  PGRST202 envelopes qualify the message with the requested schema, and **1440**,
  whose `test."true"()` routine was folded through `rpc.delta.sql` and so lives in
  `test`), **under `headers`** (case 1576) and **under `ordering`** (cases 1227–1228, the
  computed-relationship related orders — the `computed_designers` /
  `computed_videogames` functions live in `test` and the `ordering` view mirror
  does not carry them).
- **`mutations` appears under `ordering`** (case 1230, `order=` applied to a
  PATCH's returned representation). The `ordering` schema is a read-only view
  mirror of `test`, so the write goes to the loader-isolated `mutations.no_pk`
  real table; the case's `feature:` prefix (not its label) is what puts it in
  the ordering area.
- **`test` appears under `domain_representations`** — exactly once, case
  **1822**, and it is the tree's first label chosen to *avoid* the area's own
  mirror rather than to reach an object the mirror lacks. **Read this before
  "fixing" it to `domain_representations`.** The relation
  (`test.evil_friends_with_column_default`) exists in both places and both
  requests succeed; they simply answer differently. `id` is `public.devil_int`
  (`integer DEFAULT 666`) and the COLUMN adds `DEFAULT 420`. With
  `Prefer: missing=default` the column is left out of the INSERT target list, and:
  - against the **base table**, PostgreSQL applies the **column** default → **420**
    (upstream's assertion, and what the case expects);
  - against the **area mirror** (a pass-through view, as all *table* mirrors
    are: `CREATE VIEW … AS SELECT * FROM test.…`), the
    missing column is resolved against the *view's* column first, where the DOMAIN
    default is found and written as an explicit value → **666**.

  Verified both ways against a freshly loaded `bier_test`. The label is also the
  faithful one: upstream's `db-schemas` for this block is plain `test`. **A view
  mirror cannot express this behavior at all**, so if the area ever needs its own
  writable isolated relations, the loader would have to build them as REAL TABLES
  the way `isolate_representations` / `isolate_mutations` already do — a loader
  change, not a fixtures delta. Recorded in `domain_representations.yaml`'s
  `loader_exposure` gap entry.
- **The whole errors area carries `schema: test`**, including cases **1523**
  (`POST /infinite_inserts`) and **1524** (`GET /infinite_recursion`), whose
  objects were folded through `errors.delta.sql`. Both were created in `test`,
  and the loader's area-schema mirroring reproduces them as views in the seven
  mirrored schemas without error — a self-referential view definition is not
  re-planned at `CREATE VIEW` time.

### Fixture-name collision worth knowing: `menagerie` vs `menagerie_empty`

Four **pagination** cases — **1258, 1264, 1266 and 1268** — request
`/menagerie_empty`, a path that appears nowhere upstream. This is deliberate.
Upstream's `menagerie` in `RangeSpec.hs` is the pagination fixture's
single-column **empty** table, but `openapi.sql` contributes a 7-column
type-mapping table of the same name. The consolidated `fixtures.sql` keeps
openapi's as `test.menagerie` and renames the empty one to
`test.menagerie_empty` (`fixtures.sql:75-79`, `:719-722`). All four cases assert
behavior over an **empty** relation (`Content-Range '*/*'`, `*/0`, an offset past
the end), so they were retargeted during the v16.0 pagination re-sync; before
that they pointed at the 7-row type-mapping table and asserted the wrong thing.
Both relations exist in the loaded DB, and each of the four records the collision
in its own `notes:`.

## Cross-area ownership caveat

`Prefer:` coverage is split across areas by design — `headers` owns the header
semantics, `mutations` owns the table-flavored `max-affected` cases
(1390–1392), and `spec/rpc.yaml` delegates the *generic* RPC flavor of both
`handling` and `max-affected` to the headers area rather than duplicating it.

**Partly resolved by the rpc re-sync.** The one rule that is genuinely
RPC-specific rather than a flavor of a generic preference — `PGRST128`
("Function must return SETOF or TABLE when max-affected preference is used with
handling=strict"), decided in `callReadPlan` from the routine's return type —
is now modelled as `rpc.prefer.max_affected.returns_single` and asserted by case
**1441**, the tree's only PGRST128 assertion. What remains delegated and
therefore still **uncovered**: the RPC flavor of `Prefer: handling=strict`
(PGRST122 on `POST /rpc/overloaded_unnamed_param`, `HandlingSpec.hs#L35`) and
the *count* form of RPC `max-affected` (PGRST124 when a set-returning routine
affects more rows than requested, `MaxAffectedSpec.hs#L86`) — no case in any
band exercises either against `/rpc/*`.

The pagination re-sync made this a **three-way** split rather than resolving it:
new cases **1286** (`count=exact` echoed as `Preference-Applied` on a plain read)
and **1288** (`count=none, handling=strict` → 400 PGRST122) put `Prefer`
assertions in the *pagination* band too. They are correctly placed — the
preference they exercise is `count`, which pagination owns — but 1288 is now the
tree's second table-flavored `handling=strict` assertion, sitting outside the
area that models `handling`. Recorded in
[`COVERAGE.md`](COVERAGE.md) → *Known gaps → headers*; when closing the two
residual RPC gaps above, decide the owning band first so the delegation stops
being circular. (Case 1441 broke the circularity only for PGRST128, and only
because that rule has no table flavor to delegate: it lives in the rpc band on
purpose, which is why the rpc area now carries a `prefer` sub-feature.)

The same pattern applies to **`PGRST127`** (aggregates rejected inside a to-many
spread), which for a long time — unlike PGRST128 — was asserted by no case and
modelled by no area file. **That is no longer true as of 2026-08-23:** the
spread/aggregates pass closed it in `select`, where it belongs — case
**11119** (`cases/11119_agg_spread_to_many_pgrst127.yaml`) asserts the code and
`spec/select.yaml` models it as `select.agg_spread_to_many_unsupported`. The
snapshot below therefore records the *pre-11119* state; see
[`COVERAGE.md`](COVERAGE.md) → the `aggregate_functions` mapping row.

> Re-checked at the 762-case state on 2026-08-22, against this repo's layout:
> `grep -rl PGRST128 spec/ cases/` matches `spec/rpc.yaml` (entry
> `rpc.prefer.max_affected.returns_single`),
> `cases/1441_rpc_max_affected_returns_single.yaml`, and `spec/mutations.yaml`
> (whose `rpc_variant_owned_elsewhere:` comment records that the rule is owned
> by the rpc band) — plus this INDEX and `COVERAGE.md` at the repo root.
> `grep -rl PGRST127 spec/ cases/` matches **nothing**: only the two root
> documents recording the gap mention it; no case and no area model mentions
> **PGRST127**.
>
> **SUPERSEDED 2026-08-23.** That last sentence held only at the 762-case
> state. The same grep now matches
> `cases/11119_agg_spread_to_many_pgrst127.yaml` and `spec/select.yaml`
> (entry `select.agg_spread_to_many_unsupported`, `cases: [11119]`). The
> PGRST128 half of the snapshot is unchanged and still holds.

A third split needed the same care and is **now half-resolved, by example.** The
`in.( … )` **value grammar** is url_grammar's (its docs page owns the *Reserved
characters* section), the `in` operator's **SQL rendering** is claimed by
`operators.yaml`, and the `in.()` **empty set** was raised as a gap against
`filters`. It was closed by **operators** — cases **10200–10205** in the 10200+
band, together with the folded `test.items_with_different_col_types`.

That is the right resolution on the evidence: `operators.yaml` already modelled
the `[""] -> "= ANY('{}')"` branch that *produces* the behavior, and the pass
extended that model with the `lexeme` whitespace rule rather than duplicating it
in filters. It also avoided filters' full primary band. **The general lesson is
worth more than the outcome**: a gap in [`COVERAGE.md`](COVERAGE.md) is
filed under the area that *noticed* it, which is not reliably the area that can
close it. Check a gap against disk before costing it.

What remains unsettled: url_grammar's **escaped-char** `in.( … )` values
(`\"`, `\\`) and the general value grammar. Decide the band before authoring, and
note that `filters`' primary band 1150–1199 is full (overflow `[10600..10799]`),
`operators`' 1050–1099 is full (overflow 10237+ in use but undeclared),
**`content_negotiation`'s 1600–1649 is now full too (overflow 12402+ in use but
undeclared)**, and **`rpc`'s 1400–1443 is nearly full (only 1444–1449 free)**,
while url_grammar's 1036+, ordering's 1233+, errors' 1531+ and pagination's 1289+
are free.

### A fifth split, opened by the mutations pass — and it points both ways

The PGRST114 rule "limit/offset querystring parameters are not allowed for PUT"
is now asserted **four times across two areas, from the same two upstream
it-blocks**:

| Rule | url_grammar | mutations | Upstream |
|------|-------------|-----------|----------|
| `limit` on PUT | **1016** (`schema: test`) | **1383** (`schema: mutations`) | `UpsertSpec.hs#L295` |
| `offset` on PUT | **1030** (`schema: test`) | **1399** (`schema: mutations`) | `UpsertSpec.hs#L302`/`#L303` |

All four issue the *identical* request (`PUT
/tiobe_pls?name=eq.Javascript&{limit,offset}=1`) and expect the *identical*
four-key envelope. They differ only in the `schema:` label and in how much
mechanism their `notes:` explain — 1016/1030 cite `ApiRequest.hs#L178`,
`Error.hs#L111/#L158/#L185` and `QueryParams.hs#L152`'s `offset`→`limit` rewrite;
1383/1399 do not.

**The mutations pass did not create this, but it completed it** — 1383 already
twinned 1016 — and it did so in the same diff in which it **deleted** case
**11406** for duplicating representations case 1332. Two opposite calls, twenty
ids apart, with no rule on disk distinguishing them. Settle it once
([`COVERAGE.md`](COVERAGE.md) → follow-up 26): either one it-block means one
case owned by the area that models the rule, or per-label duplication is
deliberate fixture-set coverage and both models should say so.

### A fourth ownership question, opened by the rpc audit

Three of the rpc area's five open findings need fixture routines, and the
constraint on them is **ownership**, not absence. `fixtures/inputs/rpc.sql`
is a *human-owned live loader input* that no workflow agent may edit
(`spec/rpc.yaml` → `loader_exposure`, [`fixtures/README.md`](fixtures/README.md)),
so a spec pass can only reach `rpc.delta.sql` → `fixtures.sql` → schema `test`.
That is why case **1440** carries `schema: test` rather than `schema: rpc`, and
it worked — but 1440 was one zero-argument routine, and the open findings need
eight objects (`returns_record` and its three variants, an array-echoing
`varied_arguments`, `unnamed_text_param`, `unnamed_xml_param`,
`unnamed_int_param`). **Decide once whether the delta path is blessed for these
or whether they belong in `rpc.sql` via a reviewed human commit** —
[`COVERAGE.md`](COVERAGE.md) → follow-up 22.

## Per-area sub-feature breakdown

The `feature:` field is a slash-delimited path `<area>/<sub-feature>/...`. The
sub-features present per area (second segment, as on disk):

| Area | Id band | Sub-features |
|------|---------|--------------|
| url_grammar | 1000–1035 | method (incl. the OPTIONS `Allow` matrix on a table 1019, a VOLATILE routine 1031, a STABLE routine 1032 and the root path 1033), path (incl. OPTIONS on an unknown relation -> 404, 1034), percent-encoding (incl. `%20` in both a relation and a column name, 1035), profile, reserved-params (`limit` **and** `offset` forbidden on PUT, 1016/1030), reserved-characters |
| operators | 1050–1099, 10200–10236 | eq (incl. whole-range and whole-array equality), neq (incl. the null-propagating array form), lt/lte/gt/gte, in (incl. the **empty set** `in.()` / `not.in.()` / whitespace-only / blank-element-400 group), is, like/ilike, match/imatch, fts/plfts/wfts/phfts (incl. the `(language)` modifier on all four, the **automatic `to_tsvector()` coercion** against text/jsonb/domain/recursive-domain/computed-field targets, and the tsquery `&`/`\|`/`!` and websearch `and`/`or`/`-` operand grammars), cs/cd/ov, sl/sr/nxl/nxr/adj, isdistinct (incl. range and array operands, and its null-safe contrast with neq), not (incl. three more logic-tree shapes), quantifier (any/all, incl. `gte(all)`/`lte(all)`) |
| **select** | **1100–1149, 11100–11165** | columns, alias, cast, alias-and-cast, json-path, composite, array, computed-column, computed-relationship (incl. the one-to-many function 11165), embed (incl. one-to-one, the v16 alias/legacy-target-name rules and the `table!fk` hint; **self-references 11157–11160** — parents by column, children by hint on each of two self FKs, and the hint-less table target's PGRST201; and the remaining target/hint shapes 11155–11156, 11161–11164: FK name or aliased column beside its own column, the referenced column as target, a column hint from either end of the key, the junction-table hint), spread (incl. **the ten shapes 11145–11154**: a to-one spread inside a normal embed, a one-to-one spread, and non-spread to-one/to-many embeds and nested `*` inside one-to-many and many-to-many spreads; incl. the three contributes-nothing spellings: literally-empty parens 11138, a nested empty **spread** 11140 → 200, and a nested empty **embed** 11139 → 400 42703; and the **unresolvable** empty embed 11141–11144, which is a 400 PGRST200 whether nested in a spread, nested in an embed or at the root, because emptiness never skips relationship resolution), aggregate |
| filters | 1150–1199 | horizontal, logical, not, json, quoting, embed |
| ordering | 1200–1232 | direction, nulls (incl. alongside limits, 1229), json_path, computed_column, multi_column, composite, related (incl. computed relationships, 1227–1228), embed, mutation_representation (1230, `schema: mutations`), rpc (1231–1232), error |
| pagination | 1250–1288 | limit_offset (incl. HEAD 1277 and the POST-`/rpc/`-with-query-params flavor 1281), range_header (incl. past-the-last-item with count 1278, open-ended non-zero offset 1279, the GET-`/rpc/` flavor 1280, the **method scoping** pair 1284/1285 and the **intersection-not-override** case 1287), count (incl. `count=planned` on an RPC yielding no total 1283, `Preference-Applied` echoed 1286, and `count=none` rejected under `handling=strict` 1288), embedded (**limit only** — `.offset` has no case; see [`COVERAGE.md`](COVERAGE.md) → *Known gaps → pagination*), content_range (1282, the empty-window envelope on an RPC) |
| representations | 1300–1327, 1330–1333 | post (13, incl. the two headers-only Location suppressions — bulk insert 1315 and no-PK relation 1317 — plus the return=representation-never-carries-Location rule 1316), patch (5), delete (5), put (4), **prefer** (3 — duplicate-token-first-wins 1318, unknown-token-ignored 1319, fixed `Preference-Applied` order 1327), **read** (1 — 1325, `return=` not echoed on a GET), **rpc** (1 — 1326, the same on a `POST /rpc/`, the area's only `schema: rpc` case) |
| **mutations** | **1350–1399, 11400–11405, 11407–11415** | insert (incl. the `x-www-form-urlencoded` body 11402, insignificant whitespace 11403, the empty-body PGRST102 1398 and the unique-violation 409/`23505` 11401), update (incl. the multi-row 204 + `Content-Range` 11400 and the one-to-one / m2m **resource-embedding** representations 11413/11415), delete (incl. the to-one parent embed 11412), upsert (incl. the only-pk-table merge/ignore pair 11410/11411, composite-pk POST/PUT 11414/11408, the partial-composite-pk PGRST105 11409, `PUT` ignoring `Range` 11407, ignore-duplicates-with-nothing-created 11404 and the PUT-`offset` PGRST114 1399), columns-param (**POST and PATCH only** — the PUT claim was withdrawn as uncited), missing-default, safe-update, safe-delete, max-affected (incl. the UPDATE flavor 11405). **No new sub-feature was minted**: the four review-driven embedding cases live under `update` and `delete` rather than an `embed` sub-feature |
| **rpc** | **1400–1443** | return, setof, args (incl. the form-urlencoded variadic POST 1442), method, content-negotiation, count, shape, error (incl. the closest-proc PGRST202 hint 1443, the byte-length-pinned complement of the bare-404 probe 1432), overloaded, single-unnamed-param (**json flavor only** — text and xml have no case), name, **prefer** (**1441**, the RPC-only PGRST128 rule — the tree's only assertion of that code). **No sub-feature exists for untyped (`record` / `SETOF record`) returns, non-variadic array parameters, or resource embedding through a table-valued function**; see [`COVERAGE.md`](COVERAGE.md) → *Known gaps → rpc* |
| auth | 1450–1499, 11800–11821 | anonymous, claims, role, role-claim-key (incl. the v16.2 **deprecated** leading-dot syntax 11819–11821: dotted path, the restored `^==` filter, and the object-element 401), role-switching, jwt, audience, pre-request, guc, rpc |
| **errors** | **1500–1535** | sqlstate (incl. the two 5xx paths 1523/1524 and the embedded-42703 qualifier cases 1531–1534 — `<table>_<depth>` alias, unmoved by a preceding sibling, suffix tracking depth, bare table inside an m2m embed), pgrst_code (incl. **1535**, v16.6's JSON envelope for an exception that escapes the handler — PGRSTX00, where earlier releases answered Warp's plain-text 500; the PGRST205 fuzzy-hint pair 1520/1521 **and the four PGRST200 `noRelBetweenHint` cases 1527–1530** — the parent branch's positive/negative/candidate-set trio plus the child branch it contrasts with), raise, headers (incl. the `Proxy-Status` custom-code case 1519), verbosity (incl. the inline-416 case 1522), envelope (1525, byte-exact key emission order), proxy_status (1526, absent on the inline 416) |
| **headers** | **1550–1590** | prefer (incl. **1585–1590**, where v16.5 put the `handling=strict` guard: before relation/function lookup on reads, RPC and writes — 400 PGRST122 where v16.4 answered 404 — but after query-string parsing, and not at all on the root endpoint or OPTIONS), profile, location, content-location, guc, vary |
| **content_negotiation** | **1600–1649, 12400–12401** | json, csv, geojson, octet-stream (incl. the **negative** 1623 — a scalar RPC with no media-type domain is not negotiable as octet-stream — alongside the SETOF flavor 1624), singular, nulls-stripped (incl. the mutation-representation pair **12400**/**12401** and the explicit-`select=` singular 1649), plan, openapi, precedence, error (incl. the unparsable-media-type echo 1647), custom-media-handler, **case-insensitivity** (1648). The band is 1600–**1649**, not 1646: 1647/1648/1649 and the overflow pair 12400/12401 are on disk |
| **openapi** | **1650–1688, 1690** | root (11 — incl. the mixed-case schema name **1690**, fixed in v16.4 / PostgREST#5158, incl. the document's own `/` path item **1687** and the document-level `produces`/`consumes` list **1688**, both anchored at the generator because no upstream Feature it-block reads either), rpc (8 — incl. the all-OUT args schema that emits neither `properties` nor `required` **1683**, its INOUT-with-no-DEFAULT complement **1684**, and the IMMUTABLE half of the volatility switch **1685**), table (5 — incl. the shared `preferParams` definition and its **suppressed empty enum** **1686**), comments (5), types (4), mode (4), security (2), defaults (1). **No sub-feature exists for the `/rpc/*` per-operation `produces`/`responses` pair or for `$.parameters.on_conflict`**; see [`COVERAGE.md`](COVERAGE.md) → *Known gaps → openapi* |
| config | 1700–1749, 11700–11707 | dump-config (incl. the v16.2 **deprecated** jwt-role-claim-key syntax 11700–11706: acceptance, the startup WARNING, and its five string-comparison operators), ready, sources (incl. **1749**, `db-aggregates-enabled` driven through `ALTER ROLE … SET pgrst.*` — the first entry of `dbSettingsNames` — and **11707**, `jwt-cache-max-entries` through the same source, fixed in v16.4 / PostgREST#5269), aliases, validation, coercion, parsing, precedence, db-max-rows, db-tx-end, db-extra-search-path, app-settings, server-cors-allowed-origins, cli, client-error-verbosity, server-reuseport, url-use-legacy-target-names, admin-server-unix-socket |
| observability | 1750–1771 | server-timing (incl. **1770**, the exact five-metric render), trace-header, log-level, server (**1771**, the `Server: postgrest/…` version header — the tree's only `Server:` assertion) |
| **domain_representations** | **1800–1836** | **write** (18 — the area's largest sub-feature after this pass, and all but four are new: headers-only POST on a table **1823** and on the updatable view **1824**, POST-through-view formatting incl. the computed column **1825**/**1826**, `?columns=` on that view **1827**/**1836**, and the entire PATCH block **1828–1835** — single, bulk, `?columns=`, unknown column, and no-rows-matched), read (11), filter (6 — incl. **1821**, the `ilike`-on-a-datarep-column 404/`42883` that proves pattern operators are deliberately NOT wired to representations), default (2 — no-cast-uses-base-type **1814** and **column-default-beats-domain-default 1822**, the area's only `schema: test` case). **No sub-feature exists for data representations in the presence of COMPUTED RELATIONSHIPS** (upstream `ComputedRelsSpec.hs#L105`), which is blocked by `Prefer: tx=commit` *and* by the single-`request` case shape; see [`COVERAGE.md`](COVERAGE.md) → *Known gaps → domain_representations* |

### v16.0 additions worth knowing (per-area snapshot, as of each area's v16.0 re-sync)

> **Read the counts in this section as frozen re-sync narrative, not live
> totals.** Each bullet records what that area's v16.0 re-sync added, at the
> state it left the area in; later passes have moved several of them (select
> now holds 89 cases across its primary and overflow bands, config 49). The
> live per-area figures are the area table above and *Case file shapes*
> below, both machine-checked by `oracle validate`.

- **domain_representations** grew from **21 to 37** cases and is the tree's
  **seventeenth and final** audited area — ✅ *pass*, **0 citation defects**,
  **one** non-blocking missing-coverage finding, the smallest in the tree.
  **Sixteen cases added (1821–1836), three rewritten (1811–1813), one fixture
  object authored AND folded, one delta channel opened and emptied.** With this
  pass **every area carries a v16.0 verdict and every verdict reports 0 citation
  defects.** Four things about this pass are worth carrying forward:
  - **Its largest single output came from retiring a recorded gap that claimed
    the work was IMPOSSIBLE.** `domain_representations.mutation_isolation` held
    that the area's whole write half could not be modelled because the shared
    conformance instance cannot isolate mutations. It can:
    `test/support/conformance_server.ex` sets `db_tx_end: :rollback` and
    `Bier.Mutation.finish_tx/3` aborts every mutation transaction after the
    response is computed — the same isolation upstream gets from
    `configDbTxRollbackAll = True`. **The claim survived a full prior re-sync
    unchallenged.** Fourteen cases (1823–1836) came out of retiring it. If you
    read a gap entry that says a case *cannot* be written, check the harness
    before believing it.
  - **Case 1822's `schema:` label is load-bearing against its own area**, and it
    is the first case in the tree of which that is true. `schema: test`, not
    `domain_representations`, because the area's auto-updatable view mirror
    resolves a missing INSERT column against the *view's* domain default (666)
    before the base table's column default (420) can fire. Both halves were
    verified by inserting on a live database. See **Label caveats**.
  - **It is the first pass to open, use and empty a delta channel in one go.**
    `domain_representations.delta.sql` carried
    `test.evil_friends_with_column_default`, was folded into `fixtures.sql`, and
    is back to its provenance line — so the channel's *steady state* was restored
    within the pass rather than by a later one.
  - **Its `gaps:` key went 5 → 10, and three of the five new entries argue that a
    case should NOT be written** — a cross-reference handing an upstream block to
    the *ordering* area, a fixture-divergence hand-off with the exact DDL and
    blast radius a future fold needs, and a `loader_exposure` entry (a key with no
    precedent) recording the view-mirror default-resolution trap above.

- **openapi** grew from **33 to 39** cases and is the tree's **sixteenth**
  audited area — ⚠️ *revise*, **0 citation defects**, **two** missing-coverage
  findings. **Six cases added (1683–1688), 33 rewritten, one authored then
  WITHDRAWN, no fixture object, no delta channel.** Four things about this pass
  are worth carrying forward:
  - **Every one of the 33 rewritten cases changed its `schema:` label**, because
    31 of them named a schema that does not exist. That is the largest
    single-property correction any pass has made, and it is the first correction
    to a case field that is neither `source:` nor an assertion. See **Label
    caveats** above for the mechanism and why the cases passed anyway.
  - **It is the first pass to WITHDRAW a case rather than delete or reuse it.**
    Case **1689** (`openapi-server-proxy-uri` → `host`/`basePath`/`schemes`) was
    authored, found to be red for a harness reason rather than a behavior reason,
    and removed before commit — so **1689 was never on disk at HEAD and is free**.
    The behavior survives as a modelled entry with `cases: []`
    (`openapi/root/server-proxy-uri`) that spells out the case verbatim, so
    restoring it is a copy once the harness's `@variant_case_ids` list gains an
    id. **Three passes, three conventions for a dropped case**: mutations left
    11406 permanently vacant, content_negotiation reused 1623, openapi freed 1689
    without ever consuming it. See [`COVERAGE.md`](COVERAGE.md) →
    follow-up 26.
  - **It is the first pass to REMOVE non-empty `preconditions:`** — both of the
    area's two, both of which were wrong. See the `preconditions:` note below.
  - **It wrote the tree's second `fixture_notes:` key** (five entries), following
    content_negotiation's precedent without a fixture defect to prompt it. Its
    subject is declarations the cases read but never write: `test.jwt_test`'s
    missing volatility keyword (which is why case **1685** uses
    `test.three_defaults` and not upstream's routine), `test.root()`'s plain
    `json` return, `test.variadic_param`'s `DEFAULT '{}'`, the argument modes of
    `many_out_params` / `single_inout_param`, and `openapi_no_comment` having no
    comment.

- **content_negotiation** grew from **47 to 52** cases and is the tree's
  **fifteenth** audited area — ⚠️ *revise*, **0 citation defects**, **seven**
  missing-coverage findings. **Six cases added (1647, 1648, 1649, the re-issued
  1623, and the overflow pair 12400/12401), one deleted, one id REUSED, three
  rewritten (1600, 1622, 1637), and one fixture object corrected.** Five things
  about this pass are worth carrying forward:
  - **It is the first pass to reuse an id.** The old **1623**
    (`octet-stream/no-charset`, a 200) was deleted and 1623 re-issued to a
    **406** negative (`octet-stream/not-registered-406`, `GET /rpc/add_them`
    under `Accept: application/octet-stream`). The deleted assertion was folded
    into case **1622** rather than dropped. See the id-reuse warning at the top
    of this page, and contrast the mutations pass's 11406, whose id was left
    vacant on purpose.
  - **It corrected a FIXTURE, which is a species this tree had not recorded.**
    Every earlier fold added objects; this one re-declared an existing routine.
    `test.unnamed_bytea_param(bytea)` returned plain `bytea` where upstream
    returns the mime-named DOMAIN, and that single transcription slip made case
    1622's assertion **unreachable** — the case could only ever have answered
    406/PGRST107 against a faithful implementation. Nothing mechanical in this
    tree could see it: the case validated, its pin was correct, its citation was
    real, and it *passed* — against a `lib/` that is over-permissive in exactly
    the way case 1623 now pins.
  - **A modelled rule was corrected at its root: handler discovery keys on the
    RETURN TYPE, never on an aggregate's `stype`.** The model had described a
    custom media handler as "an AGGREGATE whose stype is that domain". The
    discovery query joins `proc.prorettype = <domain oid>` and
    `pg_aggregate.aggfnoid = proc.oid` (`SchemaCache.hs#L1062-L1071`), with a
    second branch for plain non-set-returning **functions** returning such a
    domain (`#L1080-L1086`). stype merely *coincides* with the return type when
    the aggregate has no finalfunc — true of every fixture here, which is why
    the wrong rule survived. Case **1637**'s notes were rewritten with it.
  - **Two claims were weakened to what their citations actually support.**
    "negotiateContent's body is **byte-identical** to v14.12's" became
    identical **modulo whitespace** (v16.0 re-aligned the `case` alternatives);
    and "**NEW in v16.0**: the JSON plan includes a Query Identifier field"
    became "upstream **added a test** at v16.0", since the field is emitted by
    PostgreSQL's `EXPLAIN (VERBOSE, FORMAT JSON)` when `compute_query_id` is on
    — PostgREST introduced nothing, and the old wording contradicted this
    model's own `version_delta.behavior_changes: []`.
  - **Case 1600's `source:` moved OFF implementation code** (`MediaType.hs#L69`
    → `RawOutputTypesSpec.hs#L15`), joining 1189/1016/1767 in that direction.
    The tree's implementation-anchored total is **unchanged at 53** only by
    coincidence: 1600 and the deleted 1623 left, the re-issued 1623 and 1648
    arrived. **Read the composition, not the total.**
  - **The model is still silent.** `content_negotiation.yaml` gained a new
    top-level `fixture_notes:` key — three entries recording exactly which
    fixture properties its cases depend on, which has no precedent in the tree
    and is worth copying — but it still carries **no `gaps:` key under any
    name**, so all seven audit findings live only in
    [`COVERAGE.md`](COVERAGE.md) → *Known gaps → content_negotiation*.
- **representations** grew from **24 to 32** cases, filling **1315–1319** and
  **1325–1327** inside its existing band (no new band, no fixture object, no
  `representations.delta.sql`). **Eight cases added, one rewritten (1309), none
  deleted**, and the model gained its **first `gaps:` key** — five entries. Three
  things about this pass are worth carrying forward:
  - **It is the tree's third ✅ *pass* verdict** (after `errors` and `operators`)
    and the **first pass verdict on an area that had no gap list at all**, which
    retires the last clean instance of "silence = never examined". Its audit
    produced **0 citation defects** and its findings were closed inside the pass.
  - **It broke the implementation-anchored plateau, and by the largest single-pass
    jump in the tree's history.** Seven of the eight new cases anchor at
    `src/library/PostgREST/…` rather than an upstream `it`-block — **1315**/**1317**
    at `Query/Statements.hs#L48`/`#L49` (the two Location suppressions), **1318** at
    `ApiRequest/Preferences.hs#L100`, **1319** at `Plan.hs#L207`, **1325**/**1326**
    at `Response.hs#L283`/`#L281`, **1327** at `Preferences.hs#L179`. Only **1316**
    cites a Feature spec (`InsertSpec.hs#L228`). The count went **46 → 53** after
    three flat passes and the share **6.3 % → 7.2 %**. That is not a defect — every
    one of the seven pins a rule upstream never asserts black-box — but it is the
    single biggest movement in that metric and each case says so in its `notes:`.
  - **One `source:` anchor was corrected in a fourth direction: away from a real
    it-block that proved a *weaker* claim.** The model had cited
    `InsertSpec.hs#L745` for "a POST without `return=headers-only` carries no
    Location". That block lives under `describe "Inserting into VIEWs"` and posts
    to `/compound_pk_view`, so it proved the rule for a **view** only; the model
    now cites `#L157` (no-Prefer, on the `projects` TABLE) and `#L99`
    (`return=representation`). Case **1309** was rewritten for the same reason.
    The old anchor was real, fetchable and correctly pinned — the defect was
    *scope*, which no mechanical check in this tree can see.
- **mutations** grew from **48 to 65** cases, opening the tree's **third** 5-digit
  band at **11400–11415** after 1398/1399 filled the primary 1350–1399. **One
  case was rewritten (1352), seventeen added, one authored and deleted (11406),
  and no fixture object created.** Three things about this pass are worth
  carrying forward:
  - **Its audit was partly closed inside the pass.** Four cases —
    **11412** (`DELETE /tasks?id=eq.8&select=id,name,project:projects(id)` → the
    to-one parent, `DeleteSpec.hs#L71`), **11413** (`PATCH
    /students?id=eq.1&select=name,students_info(address)` → one-to-one,
    `UpdateSpec.hs#L579`) and **11415** (`PATCH
    /users?id=eq.1&select=name,tasks(name,project:projects(name))` →
    many-to-many with a nested parent, `UpdateSpec.hs#L539`), plus the pre-existing
    representations case 1300 for POST — exist because the review asked for the
    **mutation flavor of resource embedding**, which no case covered. They
    transcribe upstream's exact seed values with no derivation.
  - **A modelled rule was WITHDRAWN, not corrected.** `mutations.yaml` had claimed
    `?columns=` applies to **PUT**. Nothing at v16.0 asserts it — every
    `columns=` in `UpsertSpec.hs` is a POST, and the PUT docs say the opposite
    ("All the columns must be specified in the request body, including the primary
    key columns", `tables_views.rst#L689`). `applies_to` now reads
    `[POST, PATCH]`. **Note the failure mode**: this was not a stale-version
    claim, so no pin sweep could have found it — an unexercised model entry is
    unverified by construction.
  - **One `source:` anchor moved sideways**: case **1352** from
    `InsertSpec.hs#L218` (the *single-object* no-pk it-block) to **`#L268`**
    (`context "with bulk insert"` / `it "returns 201 but no location header"`),
    because 1352 is a bulk insert and had been citing an assertion about a
    different request shape. The old anchor was real, fetchable and correctly
    pinned — which is why nothing mechanical had caught it.
  - Its **gap list nearly doubled, 6 → 11**, and the new entries are
    relation-blocked rather than un-researched: `foo` (GENERATED ALWAYS, the
    area's one genuine v14.12→v16.0 behavior change), `UnitTest` (case-sensitive
    identifier), `employees`, `web_content`, `artists`/`albums`, the three
    `surr_*_upsert` tables, and a dozen more. Several must be **real tables**
    under `mutations`, which the loader's hard-coded `isolate_mutations/1` list
    controls — so a fixtures delta alone cannot close them.
- **rpc** grew from **41 to 44** cases, extending its band to **1400–1443**
  without a fixture object — `rpc.delta.sql` stays a comment-only placeholder
  after `test."true"()` (case 1440) was folded, and `fixtures.sql` was not
  touched. **Six existing cases were rewritten** (1402, 1422, 1432, 1433, 1439,
  1440) and **zero `source:` anchors moved**, which is worth noting because
  rewriting a case is historically where anchors move.
  - **1441** opens a new sub-feature for the area, **prefer**: `POST /rpc/ret_void`
    with `Prefer: handling=strict, max-affected=20` → **400 PGRST128**. This is
    the *only* PGRST128 assertion in the tree; the code is RPC-specific
    (`failMaxAffectedRpcReturnsSingle` in `Plan.hs`, decided in `callReadPlan`
    before the routine runs) and is distinct from the table-flavored **PGRST124**
    that mutations/headers own via 1390–1392 and 1555–1556. It substitutes the
    already-loaded `ret_void` for upstream's `delete_items_returns_void`, and the
    substitution is argued in the case's own `notes:` — the check reads only the
    return type and the `Prefer` header, never the arguments.
  - **1442** pins the form-urlencoded variadic POST (`v=hi&v=there` →
    `["hi","there"]`), the third binding path for one param alongside 1415
    (JSON array body) and 1416 (repeated query params).
  - **1443** closes the half of `rpc.notfound.unknown_proc` that had no case: the
    closest-proc **PGRST202** hint for `GET /rpc/sayhell`, asserted as the full
    four-key envelope *and* upstream's own `Content-Length: 291`. It carries
    `schema: test` (like 1433) because PGRST202 qualifies its text with the
    requested schema; case **1432** stays a bare-404 probe, which is the
    deliberate contrast upstream draws with the 0.75 fuzzy threshold.
  - **Its audit verdict is ⚠️ revise with five findings and 0 citation defects —
    the most any single area audit has produced.** Two of the docs page's own H2
    sections (*Untyped functions*; *Functions with array parameters*) have no
    case, no model entry and no gap note; the `text/plain` and `text/xml` flavors
    of the single unnamed parameter are absent while only the bytea flavor is
    covered (and from `content_negotiation` — **case 1622 alone** now that 1623
    has been re-issued as an unrelated 406 negative); resource embedding
    through a table-valued function is exercised only incidentally by case 1023
    in the `url_grammar` band; and `?columns=` on an RPC POST has no case
    anywhere. **A freshly re-synced area is not a covered area.** See
    [`COVERAGE.md`](COVERAGE.md) → *Known gaps → rpc*.
- **operators** grew from **50 to 87** cases — the largest single-area delta of
  any re-sync. **37 ids are new (10200–10236, a second 5-digit band) and zero
  existing cases were rewritten.** Its audit verdict is **✅ pass** — the tree's
  second, after errors — with **0 citation defects**. What it found was not a
  wrong rule but two *silences*:
  - **The `IN`/`NOT IN` empty set — a gap this tree had filed under *filters*,
    closed from the operators side.** Cases **10200–10202**
    (`?int_data=in.()`, `?text_data=in.()`, `?bool_data=in.()` → `[]`),
    **10203** (`?int_data=not.in.()` → **all** rows, NULLs included — `= ANY` over
    a zero-element array is an empty OR, i.e. FALSE whatever the left operand, so
    its negation needs no `IS NOT NULL` guard), **10204**
    (`in.(    )`, whitespace consumed by `lexeme`) and **10205**
    (`in.( ,3,4)` → **400** / `22P02`: a blank element alongside real ones is
    *not* collapsed). This is the first time a re-sync closed a gap recorded
    against a different area — see *Cross-area ownership caveat* above.
  - **The automatic `to_tsvector()` coercion — an entire upstream `context` block
    that existed at BOTH pins with zero coverage.** An fts/plfts/phfts/wfts filter
    does **not** require a tsvector column: when the target field's *base* type is
    anything else, `Plan.hs` tags it `ToTsVector lang` and `pgFmtField` emits
    `to_tsvector(<lang>, <field>)` so `@@` type-checks. The exemption that clears
    the tag when the base type is already `tsvector` is what keeps the
    pre-existing cases (1067–1071, 1090) emitting a bare `@@` — without it they
    would compile to `to_tsvector(<tsvector col>)`, which does not type-check at
    all. Cases **10220–10227** cover text and jsonb targets and the four
    operators; **10228** a tsvector-returning **computed field**; **10229** a
    tsvector **domain**; **10230** a *recursive* domain (a domain over a domain),
    which works because introspection resolves `base_type` transitively. New
    model entry: `grammar.fts_auto_tsvector`.
  - **10231–10236** pin that the fts operand is passed to
    `to_tsquery`/`websearch_to_tsquery` **verbatim** — PostgREST parses no tsquery
    syntax of its own — via the tsquery lexeme booleans (`&`, `|`, `!`) and the
    websearch booleans (`and`, `or`, `-`).
  - **10206–10219** fill in per-operator corners: `isdistinct` on range and array
    operands and its null-safe contrast with `neq` (10206/10207/10213), whole-range
    and whole-array `eq` (10211/10212), the `gte(all)`/`lte(all)` quantifiers
    (10209/10210), and four more `not`-prefixed shapes including three inside logic
    trees (10208, 10214–10216), plus the `(language)` modifier on `plfts`/`wfts`/
    `phfts` (10217–10219), which only `fts` had (1071).
  - It was the first re-sync in three to add fixture objects, through
    **`operators.delta.sql`** — see the fixture table above. Every one of the 37
    new cases anchors at an upstream `it`-block (29 `QuerySpec.hs`, 8
    `AndOrParamsSpec.hs`), so the tree's implementation-anchored count did **not**
    move.
  - **Residual, recorded because nothing on disk says it otherwise**: upstream's
    `describe "IN and NOT IN empty set"` sweeps **eight** column types and only
    three are cased. `bytea`, `char`, `date`, `real` and `time` have no case even
    though the folded table declares all eight columns. See
    [`COVERAGE.md`](COVERAGE.md) → *Known gaps → operators*.
- **observability** holds its band at **1750–1771** (**22** cases, up from 20).
  Two ids are new, **six existing cases were rewritten**, and like the
  pagination pass before it this one **retracted a modelled rule** rather than
  only adding coverage:
  - **1757 / 1768 / 1769 lost their `headers_absent_in_value` assertion.** They
    previously claimed `OPTIONS` responses omit the `plan` and `transaction`
    Server-Timing metrics. PostgREST has no such behavior at v16.0 **and had none
    at v14.12**: `withTiming` branches only on `configServerTimingEnabled`
    (`App.hs#L272`), never on the action, so all five metrics are emitted.
    `Plan.actionPlan` returns `NoDb …` and `MainTx.mainTx` returns `NoDbTx`, but
    both stages are still wrapped and still produce a duration. The three cases
    now assert only what upstream asserts — presence of `jwt`/`parse`/`response`,
    `ServerTimingSpec.hs#L87-L111`, whose matcher is presence-only — and their
    `source:` anchors moved from `ServerTimingSpec.hs#L87/#L96/#L104` onto
    `App.hs#L225` / `Plan.hs#L174` / `Plan.hs#L177`, because a claim about control
    flow cannot be refuted at a spec line that never made it.
    **`lib/bier/plugs/observability.ex:159` still implements the retracted
    behavior** and must be fixed by the conformance pass — see
    [`COVERAGE.md`](COVERAGE.md) → *Known gaps → observability*.
  - **1770** (`server-timing/render-format`) pins the **exact wire render** that
    1750 leaves loose: `\A`/`\z`-anchored, `", "` separators, exactly one
    fractional digit per metric (`showFFloat (Just 1)`), all five metrics in the
    fixed order jwt, parse, plan, transaction, response. Its ground truth is the
    `Response/Performance.hs#L29` module **doctest** — the only place upstream
    pins the rendering at all, since `matchServerTimingHasTiming`
    (`SpecHelper.hs#L79`) accepts any separator and any number of decimals.
  - **1771** (`server/version-header`) is a **new sub-feature** and the tree's
    first `Server:` header assertion: `HEAD /` → `headers_present: [Server]` plus
    `headers_match: {Server: "^postgrest/.+"}`. Only the prefix is asserted,
    mirroring upstream, which *derives* the version from the header rather than
    hard-coding it (`test_io.py:1065`). It carries **no `config:` block** — the
    header is unconditional in `App.hs#L143` (`setServerName`), gated by no key.
    It is also the tree's **13th HEAD case, and the 13th to expect a 2xx**.
  - **1765/1766/1767** were rewritten to state in their own `notes:` that their
    `config: {log-level: …}` blocks are **inert** — `@variant_case_ids` carries
    only 1758/1763/1764 from this band, so all three run at the shared instance's
    `log_level: :error` and assert only a log-level-independent status. 1767's
    `source:` also moved *off* implementation code (`Logger.hs#L63`) onto
    `test_io.py#L523`, joining 1765/1766 on the parametrized upstream test.
  - The pass added **no fixture object**. Its change to
    `fixtures/provenance/observability.sql` is **comment-only**: the header provenance URLs
    were re-pinned from `blob/v14.12` to `raw/v16.0` (all seven anchored line
    numbers verified unchanged) and two missing lines were added for objects the
    file already created. It is the first fixture fragment in the tree re-pinned
    to v16.0.
- **pagination** holds its band at **1250–1288** (**39** cases, up from 28 in the
  pass before). Eleven ids were new, **eight existing cases were rewritten**, and
  the pass **corrected a modelled rule** rather than only adding coverage:
  - **1287** (`range_header/intersects_limit`) is the pass's headline. The model
    previously claimed "Range headers override limit/offset query params",
    citing the upstream it-block titled *"headers override get parameters"*
    (`RangeSpec.hs#L194`, case 1261). `getRanges` does **not** override — it
    computes `headerAndLimitRange = rangeIntersection headerRange limitRange`
    (`ApiRequest.hs#L185`). Upstream's shape (`?limit=3` + `Range: 0-1`) is the
    one case where intersection and override agree, so no existing case could
    catch the error. 1287 (`?limit=2` + `Range: 0-5` → 2 rows, not 6) is the
    discriminating shape, and **1261's `notes:` were rewritten** to say so — its
    filename still reads `..._overrides_params.yaml`.
  - **1284**/**1285** (`range_header/get_only_head`, `get_only_rpc_post`) pin the
    header's **method scoping**: `headerRange = if method == "GET" then
    rangeRequested hdrs else allRange` (`ApiRequest.hs#L183`, under a comment
    citing RFC 9110), with `method` the raw request method, so HEAD is *not*
    folded into GET. limit/offset query params are not method-scoped and still
    apply (1277, 1281) — the contrast is the point.
  - **1280–1283**, **1285** carry pagination onto `/rpc/` paths for the first
    time (`pagination_count.rst#L61`, "This also works on views and table
    functions"): the Range header on a GET `/rpc/` (1280), limit/offset on a
    **POST** `/rpc/` whose args are in the JSON body (1281), the `*/*`
    empty-window envelope with `Content-Length: 2` (1282, a new `content_range`
    sub-feature) and `count=planned` on an RPC producing **no total at all**
    (1283, the PAG-024 degradation).
  - **1286**/**1288** are `Prefer` assertions: `count=exact` echoed as
    `Preference-Applied` on a plain **read** (upstream only asserts it on
    mutations), and `count=none` — which is *not* a `PreferCount` constructor —
    rejected with 400 PGRST122 under `handling=strict`. Cases **1267** and
    **1268** gained `headers_absent: ["Preference-Applied"]` for the same reason.
  - **1278**/**1279** finish the Range-header edge set: the 416 route on a
    *non-empty* collection (`Range: 100-199` + `count=exact` → `*/15`) and the
    open-ended non-zero offset `Range: 10-`, whose `source:` is
    `pagination_count.rst#L52` — **the tree's only case anchored at the
    documentation** rather than at the test suite or the source.
  - **1258, 1264, 1266, 1268** were retargeted from `/menagerie` to
    `/menagerie_empty` (see *Fixture-name collision* above), and **1268**/**1269**
    had their `source:` anchors moved from the enclosing `context` line onto the
    actual assertion (`RangeSpec.hs#L160`→`#L163`, `#L152`→`#L153`).
  - **1275**'s `notes:` were substantially expanded to record that Bier's
    conformance server sets no `db-max-rows`, so `count=estimated` reports
    `max(exactTotal, plannerEstimate)` rather than the exact total; the case is
    safe only because the planner estimate happens to equal the exact count.
  - The pass added **no fixture object** and no `pagination.delta.sql`.
- **errors** holds its band at **1500–1526** (27 cases) with two sub-features
  added in the previous pass — **envelope** (1525, byte-exact key emission order,
  the only errors case citing the `test/io` tree) and **proxy_status** (1526,
  absent on the inline 416) — plus **1519** (`Proxy-Status` on a
  `RAISE 'PGRST'` custom code), **1520–1521** (the PGRST205 fuzzy-hint threshold
  pair), **1522** (`client-error-verbosity: minimal` on the inline 416) and
  **1523–1524** (the 54001 and 42P17 5xx SQLSTATE paths, the two cases that
  needed `errors.delta.sql`).
- **url_grammar** holds its band at **1000–1035** (36 cases): **1031–1033**
  complete the OPTIONS `Allow` matrix, **1034** pins OPTIONS on an unknown
  relation → 404, **1035** pins `%20` decoding in a relation *and* a column name
  (via `test."Server Today"`, folded 2026-08-09), **1030** is 1016's `offset`
  twin, **1016** was re-anchored onto `UpsertSpec.hs#L295`, and **1029**'s
  "byte-identical parser" note was corrected.
- **select** holds **1100–1149** (50 cases), introducing
  **1142** (`select/embed/hint-table-bang-fk`); **1143–1144** and **1145–1146**
  (composite- and array-column `->`/`->>`); **1147–1149** (aggregate casts and
  group-by across an embed). 1143 and 1145 go through `to_jsonb(col)`, so the
  terminal-`->` rule on an actual *json/jsonb* column is still uncased — see
  [`COVERAGE.md`](COVERAGE.md) → *Known gaps → select*.
- **headers** holds **1550–1590** (41 cases; **1585–1590** are the v16.5
  strict-preference ordering sextet, see `spec/headers.yaml`
  `headers.prefer.handling.strict.*`): **1582**/**1583** (the `Vary`
  funnel and its absence on errors) and **1584** (the two-token
  `Preference-Applied` echo that 1553 cannot pin). **headers/vary**
  (1575–1576, 1582–1583) covers the new `references/api/vary_header` docs page;
  the CORS-*preflight* leg is **not** pinned and is an open gap against the
  preflight cases 1702/1703/1742 in the config band.
- **config** holds **1700–1744 (45 cases)**: `client-error-verbosity`
  (1731–1732), `server-reuseport` (1735), `url-use-legacy-target-names` (1736),
  `admin-server-unix-socket` (1737–1738), `db-schemas` rejecting `pg_catalog` /
  `information_schema` (1733–1734), **1739** (`parsing/unknown-key-ignored`),
  **1740–1741** (`coerceBool`), **1742–1743** (the CORS default-preflight and the
  hard-coded `Access-Control-Expose-Headers` list — both **HTTP**, not CLI), and
  **1744** (`db-config = false`).
- **filters** holds **1150–1199** (50 cases) and its primary band is **fully
  allocated** — `spec/filters.yaml` declares `[10600..10799]` as the area's
  closed overflow range. All nine of its newest ids are `filters/embed/*` and
  none needed a fixture delta.
- **ordering** holds **1200–1232** (33 cases); its six newest ids — 1227–1228,
  1229, 1230, 1231–1232 — are **not** v16.0 behavior changes; every one predates
  the pin and had simply never been modelled. They added **no** fixture delta.
- **select/filters/ordering/url_grammar** gained the embed **alias vs. legacy
  target name** rules (1028, 1138–1141, 1188–1190, 1224).
- **auth** grew from 45 to 69 cases; the 19 that did not fit the full 1450–1499
  band went to the 11800–11818 overflow band.

## Case file shapes

Most cases are HTTP request/response (**773**). The **config** area additionally
uses a **CLI** shape (`request.kind: cli`) asserting on `expect.exit_code`,
`expect.dump_contains`, `expect.dump_reparse_stable`, and
`expect.stderr_contains` rather than an HTTP status — **51** cases, ids
**1705–1741 plus 1744–1749 plus 11700–11707** (the last eight in config's
overflow band, opened at the v16.4 re-pin). Note the CLI ids are *not* one contiguous run:
**1742 and 1743 are HTTP** CORS cases sitting inside the config band, so
`1705–1749` is the band, not the CLI set. `request.flag` carries three flag
values — `"--dump-config"` (**45** cases), `"--ready"` (**4**: 1745–1748, added
2026-08-24) and `"--example"` (**1**: 1727) — plus case **1719**, whose `flag`
is a positional config path (`does_not_exist.conf`) rather than a flag at all.
**Only the `--dump-config` set is startup behavior**: `--ready` health-checks
an already-running server over HTTP and never reaches the database.

The **auth** area uses `request.jwt` to have the runner mint a signed token —
**32** cases do (1460–1464, 1468–1474, 1496–1499, 11800–11808, 11810–11812,
11815–11818); case 11809 is the exception, carrying a literal `Authorization`
header because it needs a token signed with a secret the harness deliberately
does not know.

Any case may carry a `config:` block — **127** do (123 non-empty; 1705, 1719,
1727 and 1743 carry an empty `config: {}`), spread over **seven** areas:
config 50, auth 33, observability 21, select 15, openapi 4, errors 3,
**headers 1** (that breakdown counts the key's *presence*, so it sums to
127). **The count moved on 2026-08-23 for the first time in six passes** —
not by a re-sync but by the **headers citation-audit fix pass** (issue #4):
case **1573** gained `config: {server-trace-header: ""}`, making headers the
seventh config-carrying area and 116 → 117. **It has moved twice more since**,
both times by case authoring rather than re-sync: the 2026-08-23
spread/aggregates pass added **11115–11119** (five `db-aggregates-enabled`
cases, select 10 → 15, 117 → 122), and the 2026-08-24 `--ready` pass added
**1745–1748** (config 45 → 49, 122 → 126). **A fourth move, 2026-08-29:**
case **1749** carries `config.env` + `config.file` + `config.preconditions_sql`
(config 49 → 50, 126 → **127**). Before all three, the count had held
still through six consecutive passes: none of the operators re-sync's 37 new
cases, the rpc re-sync's 3, the mutations re-sync's 17, the representations
re-sync's 8, the content_negotiation re-sync's 6, the openapi re-sync's 6 or the
domain_representations re-sync's 16
declares a `config:` block, because none of those areas is
config-gated — a useful contrast with `select`, whose fifteen config-carrying
cases all need `db-aggregates-enabled` or `url-use-legacy-target-names` and none
of which the harness honours.

> **The content_negotiation pass is the sharpest illustration that a missing
> `config:` block can itself be the gap.** Its area model states, twice, that the
> plan media types resolve only when `db-plan-enabled` is true
> (`Plan/Negotiate.hs#L74`) — yet cases **1625, 1626, 1627, 1628** and **1643**
> record that requirement in a **`preconditions:` string**, a key the harness
> **never executes**, and no case anywhere pins the **406** that the default
> `db-plan-enabled = false` produces. Upstream asserts it at
> `PlanSpec.hs#L544`. So five cases declare a dependency the harness ignores
> while the behavior that dependency implies is untested. See
> [`COVERAGE.md`](COVERAGE.md) → *Known gaps → content_negotiation*.

The harness boots a dedicated instance only for the
ids listed in `@variant_case_ids`
(`test/support/conformance_server.ex:58-59`, **18** ids: 1467–1473, 1491, 1493,
1654, 1677, 1678, 1680, 1682, 1703, 1758, 1763, 1764) plus every `kind: cli`
case. On any other HTTP case the `config:` block is **inert** — it documents the
upstream configuration the assertion depends on, but the case still runs against
a shared instance. Mechanically, **69** HTTP cases carry a non-empty `config:`
outside `@variant_case_ids` (66 re-derived on disk at the 812-case state against
the harness's then-live 18-id list, plus the v16.4 re-pin's auth cases
11819–11821), now out of **809** HTTP cases (860 − 51 CLI); most simply
restate what the shared instance already provides. The five most recent are
**11115–11119**, and none of them restates: each needs
`db-aggregates-enabled: true`, and the shared instance leaves aggregates
disabled — which is precisely what **11120**/**11121** pin, expecting the
PGRST123 400 for the same requests without the block. Before them the 61st
was **1573** (added 2026-08-23 by the headers citation-audit fix pass),
likewise not a restater: its `server-trace-header: ""` must *clear* the
shared headers instance's `X-Request-Id` for `headers_no_blank` to hold, so
it belongs on the diverging list below. This repo's oracle runner honours it via
dynamic config overlay (`tools/oracle/internal/route/route.go` → `Route`,
which spins a variant instance for any unsatisfied `config:` entry regardless
of the id list), and `HARNESS.md` §2.3's variant table plus route.go's
`harnessVariantIDs` mirror both carry the 1573 row (33 → 34 ids); only
bier's `@variant_case_ids` (18 ids) predates it and still needs a 1573
row — recorded in [`COVERAGE.md`](COVERAGE.md) → *Review status*.

> **The openapi pass turned that inertness into a WITHDRAWN case, which is the
> clearest demonstration of the gate this document has.** A case pinning
> `openapi-server-proxy-uri` needs `config: {openapi-server-proxy-uri:
> "https://postgrest.com"}` to be honoured; **1689** is not in the 18-id list, so
> it would have fallen through `url_for/1` to the shared auth instance, read
> `$.host == "127.0.0.1:<port>"` and failed for a reason unrelated to the
> behavior. The pass authored it, saw the red, and **withdrew it rather than ship
> a broken case or weaken the assertion** — recording in `openapi.yaml`'s `gaps:`
> exactly what the harness owner must add and what to restore afterwards. **This
> is the one deliverable of that pass a `spec/`-only edit could not complete**,
> and it is the model for how a harness gate should be handed over. **The mutations band adds a dependency of a
different kind**: it declares no `config:` at all, yet ten of its seventeen new
cases rely on the shared instance's `db_tx_end: :rollback` to contain writes
through un-isolated view mirrors — an *undeclared* dependency, which is worse
than an ignored one because nothing mechanical can surface it.

> **The domain_representations band inherits that same undeclared dependency for
> FOURTEEN cases, and it is the first pass to write the dependency down.** Cases
> **1823–1836** POST and PATCH against `datarep_todos` and the auto-updatable
> `datarep_todos_computed`, neither of which the loader isolates as a real table;
> they are contained solely by `db_tx_end: :rollback`
> (`test/support/conformance_server.ex`) plus `Bier.Mutation.finish_tx/3`. What
> is new is that `domain_representations.yaml`'s retired `mutation_isolation`
> gap now **states the mechanism explicitly**, naming both files and the upstream
> equivalent (`configDbTxRollbackAll = True`, `SpecHelper.hs#L176`). That is the
> nearest thing in the tree to the write-containment declaration
> [`COVERAGE.md`](COVERAGE.md) → follow-up 27 asks for — recorded in a gap
> entry rather than in the case shape, which is where it belongs long-term.
The instances where the declared config *diverges* from the shared instance, and
the assertion therefore depends on it, are case **1742**, the ten select cases
**1129–1133, 1139, 1140, 1147–1149**, the three errors cases **1517, 1518, 1522**
(which `spec/errors.yaml`'s own `harness_gate:` key names explicitly), the
three observability cases **1765, 1766, 1767** (which declare `log-level:
warn|info|crit` against a shared instance pinned to `log_level: :error`; their
assertions are log-level-independent statuses, so they still hold — see
`spec/observability.yaml` → gaps), and — since 2026-08-23 — the headers case
**1573** (`server-trace-header: ""` against a shared instance that sets
`X-Request-Id`; unlike the observability trio, its `headers_no_blank`
assertion **fails** without the variant, because PostgREST echoes a blank
`X-Request-Id: ` when the request omits the header). See
[`COVERAGE.md`](COVERAGE.md) → *Known gaps → config*.

`preconditions:` is parsed but **never executed** by the harness — treat it as
declarative documentation, never as setup a case may depend on. It is present on
**761** of the 762 cases (case **1330** is still the only omission, which the
schema allows), and **42** of those carry a *non-empty* list — **25 of the 42 in
the mutations area alone**, which makes it by far the heaviest user of a key that
does nothing. Full non-empty distribution, re-derived at the 762-case state and
**unchanged**:
mutations **25**, content_negotiation **11**, pagination **4**,
url_grammar **1**, representations **1**. All sixteen new domain_representations
cases correctly carry `preconditions: []`, as all six openapi, all six
content_negotiation, all 17
mutations and all 8 representations cases did before them — a convention five
consecutive passes have now followed and nobody has written down.

> **The openapi pass is the first to REMOVE non-empty preconditions, and it
> removed the only two that were demonstrably wrong.** The area carried 2; it now
> carries **0**, which is the whole of the tree-wide 44 → 42. Both were also
> incorrect had they ever run: case **1654**'s `COMMENT ON SCHEMA test IS NULL`
> would have broken case **1656** (which asserts that very comment as the
> document title), and case **1672**'s `CREATE FUNCTION` omitted the
> `DEFAULT '{}'` that 1672's own `required: false` assertion depends on. **Two
> inert-but-wrong statements survived an entire prior re-sync of this area
> unnoticed** — which is the sharpest available argument that an unexecuted key
> is worse than no key. Recorded in `openapi.yaml`'s `gaps:` as an
> `operator_action:` entry and in [`COVERAGE.md`](COVERAGE.md) →
> follow-up 25.

**Two areas show the cost, and they show it differently.** In *pagination*,
cases **1272, 1274 and 1275** declare `preconditions: ["ANALYZE …"]` for
planner-estimate expectations and pass only because `mix bier.fixtures.load`
happens to run a database-wide `ANALYZE` afterwards; `spec/pagination.yaml`
records this for the harness owner rather than working around it. In
*content_negotiation*, **eleven** cases carry non-empty lists and five of them
(**1625–1628**, **1643**) use the key to state the `db-plan-enabled = true`
requirement — where pagination's inert preconditions happen to be satisfied,
these five leave a documented gate with **no case pinning the ungated 406**.
An inert declaration is not coverage.

> **Task 5 (2026-08-19) retired the `preconditions:` key entirely**, acting on
> exactly the case made above: it never ran, so it could only ever be
> documentation, and it is now documentation in the one place a case format has
> for that — `notes:`. All **42** non-empty values were folded into their
> case's `notes:` as an appended `Assumes: …` sentence (verbatim SQL/prose,
> space-joined for multi-item lists) and the `preconditions: []` boilerplate was
> dropped from the remaining 719 of 761 (case **1330** already had neither).
> `case.schema.json` no longer defines the property. Every count and case id in
> this section is a historical snapshot of the tree as it stood before that
> pass — accurate to what existed, not to the current case shape. State
> assumptions now live in `notes:` and are satisfied the same way they always
> silently were: by the fixture chain (`fixtures/`) or by the documented server
> config (`HARNESS.md`, Task 6).

**3** cases assert `expect.status_text` (**1508, 1510, 1511**) and are tagged
`:pending` / excluded by `test/conformance/conformance_test.exs`, because `Req`
does not expose the HTTP reason phrase. That is the harness's only remaining
deferral; `case.schema.json` itself has no `pending` field. (Earlier revisions of
this file claimed 6 such cases, listing 1509, 1513 and 1514 as well — those three
only *mention* `status_text` in `notes:` or in an expected `hint:` string and
carry no `expect.status_text` key, so they run normally. Re-verified at the
**812**-case state: still exactly three.)

**13** cases use the HTTP `HEAD` method (1020, 1272, 1274, 1275, 1277, 1284,
1425, 1681, 1756, 1760, 1761, 1762, 1771) and **every one expects a 2xx** —
re-derived mechanically at the 812-case state. No case in the tree issues a HEAD
request that errors, which is the tree's only *request-shape* blind spot; see
[`COVERAGE.md`](COVERAGE.md) → *Known gaps → errors*. **The count has now
not moved in eleven re-syncs while the tree grew by 129 cases.** The last three
passes each have a structural excuse: fourteen of the mutations pass's sixteen
new cases are mutations, and a HEAD on a mutation is not a shape upstream
asserts anywhere; every one of the spread/aggregates pass's thirty-nine
transcribes a `get` it-block, so there was no HEAD in reach to transcribe; and
all four of the 2026-08-24 `--ready` cases are `kind: cli`, which issues no HTTP
request at all — as is the 2026-08-29 `db-aggregates-enabled` case **1749**.
Full method
distribution at **812**: GET **556**, POST **114**, CLI **43**, PATCH **35**,
DELETE **21**, PUT **18**, HEAD **13**, OPTIONS **12** (sums to 812). **GET
511 → 550 is the largest single-pass growth any method has had; the previous
holder was PATCH's 27 → 35.**

## Looking up a case

```sh
# all cases in an area
grep -l '^feature: domain_representations/' cases/*.yaml

# the source citation for a case
grep '^source:' cases/1200_order_by_column_asc.yaml

# list ids in numeric order — REQUIRED: the four 5-digit bands sort wrong
# otherwise (operators 10200-10236 lands next to 1020*, mutations
# 11400-11415 next to 1140*, auth 11800-11818 next to 1180*, and
# content_negotiation 12400-12401 next to 1240* — an empty slice, so it
# interleaves with nothing and is the easiest of the four to overlook)
ls cases/ | sort -n

# every case in an overflow band, by area
ls cases/ | sort -n | grep -E '^(102|114|118|124)[0-9]{2}_'
```
