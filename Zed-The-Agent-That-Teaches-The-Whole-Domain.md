# The coding agent teaches the whole domain — architecture, protocols, servers, git

*Programming is one piece. A developer who opens Zed against `https://affine.earth/v1` can also ask
how the system is built, what the wire carries, whether the nine cells are healthy right now, and
what the repo's own rules are — and get an answer made of lines the agent read and instruments it
ran, never of sentences it composed. No language model is involved at any point.*

**Status.** Four Smart-User-Agent closures, all PROVEN against the apex round-robin, every control
arm discriminating, on fleet artifact `2e90301d4de4219f` (9/9 cells, file and running host-systemd
inode, C⁴ tip 9-way byte-identical):

| domain | move | predicates | verdict |
|---|---|---|---|
| Architecture | `TEACH_ARCH` | 73 | `SUA_ARCHITECTURE_PROVEN` |
| Protocols | `TEACH_PROTOCOL` | 44 | `SUA_PROTOCOLS_PROVEN` |
| Server management | `TEACH_OPS` | 47 | `SUA_OPS_PROVEN` |
| GitHub / git | `TEACH_GIT` | 51 | `SUA_GIT_PROVEN` |
| Bring the Minecraft court to life | the coding moves | 16 | `ZED_MINECRAFT_ACCEPTANCE_PROVEN` |

Evidence: `evidence/zed-coding-game-<stamp>-sua-<domain>/` — the whole `messages.json`, every hop's
receipt, `VERDICT.json`. Run any of them yourself:

```bash
bash scripts/zed-coding-game/sua/run-domain.sh architecture
```

---

## What a lesson is

A lesson is a pinned list of **sources** it opens through
Zed's own `read_file` hand, **anchored citations** it quotes byte-for-byte from what came back,
**read-only instruments** it runs through the terminal hand so the close speaks from a measurement,
and **next lessons** offered in words. Every sentence in a teach close is a quoted line, a marker
line a script printed, or one of a handful of sealed connectives. Nothing is composed.

Ask *"how does affine.earth work? start with what happens when I press enter in Zed"* and the
agent reads `.rules`, the membrane, the bridge and the developer guide, then answers (verbatim from
the sealed apex run):

```
Bond — one turn, from your line to my close · 4 files sealed under 7292acc769c7.

What it is:
.rules:9: `franklin-membrane`. It plays a bounded coding language game: it
In the files' own words:
.rules:10: classifies the prompt into a move, reconstructs the board from the tool results in the thread,
.rules:11: emits the hands that advance the board while the move's torsion is above zero, and closes with an
…/Zed-Affine-Earth-Coding-Agent-Developer-Guide.md:129: The prompt goes to `POST /v1/chat/completions` with the whole thread and the profile's `tools[]`.
…/EdgeOpenAIMembrane.swift:11: // There is exactly ONE membrane. A chat request is TRANSLATED into the MCP JSON-RPC
…/EdgeOpenAIMembrane.swift:13: // Nothing is generated: `choices[0].message.content` is the sealed human utterance
…/EdgeOpenAIZedToolBridge.swift:12: // board and the classified move we compute an exact Rational progress p/q…
```

Every one of those lines is checkable: open the file at that line and compare the bytes. The
grader does exactly that, for every citation, on every turn.

**Citations are anchors, not line numbers.** The first cut pinned `EdgeOpenAIMembrane.swift:1687`.
Editing that file shifted every line below, and the lesson then quoted
`message: "Missing Authorization…"` where it had meant `code: "missing_bearer")` — still a real
line of a real file, and still wrong. A citation is now `(path, anchor-text)` resolved in the read
body. A number drifts with the file; the words do not.

---

## The fleet is measured, never quoted

Ask *"is the apex healthy right now?"* and the agent reads the watchdog's header, runs it, and puts
the lines it printed **first**, before any prose:

```
`healthy 9 · broken 0 of 9`
`AFFINE_APEX_FULLY_LIVE`

What it is:
cells/linux/apex-watchdog.sh:2: # apex-watchdog.sh — catch a dark apex cell within minutes instead of weeks.
cells/linux/apex-watchdog.sh:24: # --self-test is not decoration. A monitor that cannot fail is worse than no monitor, because it
CLAUDE.md:61: **COUNT FROM DNS OR THE WATCHDOG. NEVER FROM THIS TABLE.** That instruction was already here on
```

Ask *"which one is slowest?"* when no instrument in the thread printed a slow cell or a median, and
it says so rather than ranking nine numbers nobody measured for that purpose. Ask whether the float
gates are green and it runs both and quotes their verdict lines — and if the close mentions the 24
float sites, it carries the line that explains their scope with it.

Eight read-only instruments live in `scripts/zed-coding-game/instruments/`, each with a header
paragraph the teaching layer reads aloud and a single `_TERMINAL` marker line: `fleet-count`,
`models`, `mcp-tools-count`, `membrane-health`, `gym-probe`, `publish-states`, `repo-state`,
`law7-lock-state`.

**One of them measured the wrong thing for three runs.** `membrane-health.sh` read its endpoint
from `${URL:-…}`, and the test harness exports `URL` as the *chat* endpoint — so every run under
the harness POSTed the MCP JSON-RPC to `/v1/chat/completions` on the local membrane, got a 200 with
none of the fields, and reported `UNKNOWN`, while the same script standalone was green. An
instrument that inherits a caller's variable measures the caller, not the thing. The overrides are
now `MCP_URL`, `MODELS_URL`, `GYM_PROBE_URL`.

---

## Mutations are refused by name

`push`, `commit`, `roll`, `deploy`, `publish` are never a hand on a teach turn. Ask for one and the
close carries the refusal, the sequence it *would* run — printed, not run — and one question:

> Refused by name: `bash cells/xcode/scripts/cell-deploy/deploy-language-invariant-swift-membrane.sh`
> rolls nine cells over ssh with two keys that must never cross; that is the steward's act from the
> Mac, not a hand from the panel.

`receipt.zed_tool_loop.refused` names the command, so a second person can check that nothing ran.

The one thing the git lesson *does* compose is a commit message — and every path and number in it
comes from the `git diff --numstat` rows the instrument printed. When a peer's edits were the top
rows of the working tree, the draft read `CALORIE(apps): …` and the grader's predicate — which had
pinned the scope `zed-coding-game` — failed. The predicate was wrong, not the message: it now pins
the convention, never one afternoon's scope.

---

## It learns from the build

A red terminal result is read back in words, each template keyed on a string the tools actually
print:

- `sandbox-exec: sandbox_apply: Operation not permitted` → SwiftPM compiles the package manifest
  under its own sandbox, and Zed's Seatbelt refuses a nested one. No write grant fixes it; the
  setting is `allow_unsandboxed`.
- every path the sandbox refused → named, with the grant it would need.
- exit 75 → the LAW 7 queue is held by another build.
- a kill at Zed's timeout → give the terminal `timeout_ms`, or run it yourself and say when it is green.
- the first three `file:line: error:` → offered as numbered options to open at that line.

That is the loop the founder asked for: a red build names what it means, the next line opens the
file at the line, the change is a sibling clone, and the verify replays everything the thread ran.

---

## Three registers

The agent reads the register from your own lines — last one wins, `teach` by default:

- **`keep it brief`** — the fork and the question, nothing else.
- **`engineer level`** — what it is, what was measured, the fork.
- **`teach me`** — plus each instrument in its own words, the lines it will print, and where the
  files explain the terms it used.

---

## The Smart User Agent

Nothing above was graded by a person. `affine-grade sua-audit` (`scripts/affine-grade/SUAAudit.swift`) is a spec-driven grader
over 54 predicate kinds plus five global checks that apply to every turn: a bond line, the audit
block present in the receipt and absent from the chat, no topology jargon in what the agent says,
no invented path, digest or number, and the workspace hash recomputed from the bodies read. Each domain has its own `predicates.json` naming, per
person line, what a correct reply must cite, run, quote and ask.

A forbidden token inside a **citation** or inside a **backticked line an instrument printed** is
recorded `UNRULED`, not failed — those are measured bytes, not the agent's words. And every run
ends with a control arm that plants a forbidden token into a copy of the last close and checks the
verdict falls; a run whose control arm cannot fail is reported as a defective instrument, not a pass.

CORRECTED 2026-10-08 — this section named `scripts/zed-coding-game/sua/audit.py`, a Python program, as the grader, and gave “~30 predicate kinds plus four global checks”. The grader is now `affine-grade sua-audit` in Swift; on the sealed runs made after the Python program last changed, 10 of 10 verdicts are the same JSON, 8 of them byte-identical, and 10 of 10 control arms byte-identical. Counted in its source: 54 predicate kinds and five global checks (the fifth, P15, recomputes the workspace hash).

---

## Cattle, not pets — and the two questions that get confused

The founder's instruction was one sentence: *"all server should be cattle. we may be getting
traffic but we should not be sticky to any one server."* Ask the agent **"are the servers cattle, or
are we sticky to one?"** and it runs `instruments/cattle-probe.sh` and answers from what the probe
printed. The probe exists because the question hides two different questions, and a fleet can pass
one while failing the other.

**Interchangeability — is any cell as good as any other?** This is a property of the fleet, and it
is the one that decides whether losing a cell costs anything. Measured 2026-09-19 against all nine
A records, one request each:

| measurement | result |
|---|---|
| cells that answered a readable health report | 9 of 9 |
| differences in the surface they describe | 0 |
| distinct sha256 of `/language-invariant/games` across the nine | **1** — `bb5d1f463a0a`, 56 capabilities, 5 absent |

The digest is the stronger half. A health report is each cell describing *itself*, so nine cells can
agree there and still serve different bytes. Asking every cell for the actual product surface and
digesting the answer is the test, and only the product surface passes it.

**Spread — does traffic actually reach more than one cell?** This is a property of the *client*, and
here the probe found that the header of its own earlier version was wrong.

- **The authority does not rotate.** Forty queries, twenty to each of `ns75` and
  `ns76.domaincontrol.com`, returned the same nine addresses in the same order every single time.
  The first record was `77.42.85.60` in 40 of 40. GoDaddy serves a fixed order; there is no
  round-robin at the authority.
- **The local resolver does vary**, handing back six different first records over twelve lookups.
- **The connect still pins one cell.** Ten HTTPS requests from this host all landed on
  `netcup-cell01`, which is *not* the first authoritative record. The cell a client talks to is
  chosen by that client's resolver and connect race.

So different clients land on different cells, and any one client sticks to one. That is a client
property, not a fleet property, and no change to the nine cells alters it.

### What the probe cannot see, and the number that nearly said otherwise

The health report carries `feed.language_game_turns`. Read across the fleet it looks decisive:
`netcup-cell03` at 124, one cell at 2, seven cells at 0. Written up as "124 of 126 turns on one
cell" it would have been the founder's answer, with a percentage.

It counts chat turns. `netcup-cell01` read 0, was sent four real chat turns through the apex
name pinned to it with `--resolve`, answered all four with HTTP 200, and still read 0. The field
counts rows in that cell's own language ledger. The 124 is a ledger population.

No cell counted its requests, so on the morning of 2026-09-19 the founder's question had no
instrument at all. The answer to that is a counter.

### The counter, and the two ways it was wrong first

`served.requests_total` and `served.chat_turns` now sit in the health surface beside
`served.since_iso`, incremented at the serve actor's single route entry so no route can be answered
without being counted and no future route has to remember to opt in. Both are `Int64` and neither is
a rate: a rate needs a division, and division is where a float would enter a value that reaches the
wire. A reader who wants one divides by the span from `since_iso` outside the substrate.

The first version counted the cell watching itself. Health checking is an in-process re-entry into
the cell's own route table, and proving the chat handler is bound means POSTing
`/v1/chat/completions` to itself — so one health probe raised `requests_total` by about twelve and
`chat_turns` by one. A counter that rises when a cell is merely *watched* measures the watcher.
Counting is now gated on `fromClient`, which exactly one of the three callers passes: the one that
read the request off a socket. Measured after the fix, on a local cell:

| action | requests_total | chat_turns |
|---|---|---|
| two health reads | 1 → 2 | 0 → 0 |
| three real chat turns | 2 → 6 | 0 → **3** |

The second thing wrong was the probe. Nine cells that predate the counter have no `served` key at
all, and a missing key read as a zero would have printed a nine-way even split of nothing. The probe
prints `NOT MEASURABLE` instead and names how many cells cannot answer, because a cell that cannot
answer and a cell that answers zero are opposite states.

### The answer, once the counter was on all nine

Rolled to the fleet on 2026-09-19. Within the hour, running the four teach domains against the apex
round-robin put **91 chat turns across nine cells, and 63 of them — 69% — on `netcup-cell04`.**

That is the founder's concern, with a number on it. Nothing about the fleet caused it: any of the
nine would have served those turns identically. The client's resolver picked one address and the
connect race kept picking it. Stickiness is a property of whoever is calling, and the only thing the
fleet can do about it is be worth landing on anywhere, which it measurably is.

The counters reset when a unit restarts, which is why `since_iso` ships beside them and why one row
reads lower than its neighbours after a repair. A count with no start time is a number, not a
measurement.

### The probe grades itself in two directions

`--self-test` plants a defect for each claim the probe makes and requires it to notice:

- **the classifier** — remove one declared key from one cell's real answer; the run must report more
  surface differences than the untouched set *and* name the key it removed.
- **the digest** — take one real `/games` body, change one byte, and require the two digests to
  differ.
- **the split** — drive the traffic arithmetic with planted rows in three directions: a tie must
  name *both* cells, a lopsided ninety-nine must name the right one at the right percentage, and an
  idle fleet must say there is nothing to split yet. The tie case exists because the first cut
  printed "busiest netcup-cell04 with 4 (50%)" on a fleet where another cell also had 4, naming one
  of two equals on the line a reader takes the answer from.
- **the frame** — truncate a real frame to 251 bytes and require the size check to catch it before
  any digest is read, then flip one byte and require the digest to move.

All four passed on 2026-09-19 (`SELF_TEST_DISCRIMINATES clean=0 planted=1 arms=4/4`).

### The cell that passed every surface and served a broken product

The frame arm exists because of `hel-01`. It sat in DNS, answered `/healthz` with 200, declared the
same surface as its eight peers, and served the byte-identical `/games` digest. Asked for the
projection room's own frame it answered **503 after 20 seconds, then 200 with 251 bytes where its
peers return 65,536.** Every check above was green while the actual product was broken on one cell
of nine.

A restart repaired it — 0.74s and a full frame on three consecutive tries. The point is not the
repair. It is that a fleet can agree about itself perfectly and still not draw the same picture, so
the probe now asks for the picture and compares the bytes.

It compares the size first. A short body and a different body are indistinguishable by digest alone,
and a cell returning 251 bytes is drawing nothing at all. And when
the sizes agree while the digests do not, it sweeps once more before calling it a split: the picture
comes from the C⁴ tip, the tip advances, and a sweep of nine takes about eight seconds. Measured, the
digest held across seven frames in twenty seconds and had moved five minutes later. A tip that moves
mid-sweep needs nothing done about it; a real split needs a cell repaired. Same reading, opposite
remedies, so the instrument distinguishes them rather than leaving it to the reader. Before they
existed the probe was wrong twice in the always-red direction: it first compared raw health reports,
so `cell_id` and the timestamp made every cell a pet, and then the self-probed endpoint map made
them pets again by flapping between two samples of the *same* cell. Four classes — identity, clock,
workload, reading — are now decided before looking, and only a key one cell declares and another
lacks makes a pet.

One more defect was mine, not the fleet's. The summary line was split on whitespace while a key is
`endpoints.GET /feed.xml`, which contains a space, so one key tore into two fields and inflated the
count to 3 on a fleet whose next two samples both read 0. It is tab-delimited now. A verdict that
flaps between runs is an instrument bug until proven otherwise.

---

## What it looks like in Zed

These are photographs of the real panel, not mock-ups. Each one was taken by
`scripts/zed-coding-game/capture-zed-panel.sh`, which drives the actual app in a new thread,
plays the same person lines the grader plays, and captures the window after each reply lands.
The model row at the bottom of every frame reads **Franklin Membrane (Affine.Earth)**, which is
the apex over `https://affine.earth/v1`. No language model is involved at any point.

### It counts, rather than remembering

![Nine A records counted live, with the rule it obeyed quoted from CLAUDE.md](images/zed-teach/architecture-04-counts-from-dns.png)

Asked how many cells there are, it runs `dig` and prints the nine addresses, then quotes the rule
it was obeying — `CLAUDE.md:61: COUNT FROM DNS OR THE WATCHDOG. NEVER FROM THIS TABLE.` and the
next line explaining why, that the table went stale within two days of being written. The number
in the answer and the instruction not to trust a table are both lines somebody can open and check.

### A bare "1" runs the named check

![Typing 1 runs the no-LLM gate and quotes its three marker lines before any prose](images/zed-teach/architecture-03-runs-the-gate.png)

The previous turn offered numbered options in words. Answering with `1` runs the gate behind that
option — the block shows the working directory, `bash cells/xcode/scripts/ci/no-llm-upstream-in-the-stack.sh`,
and its output — and the close puts the three marker lines first, before a word of prose. The
offer after it is to prove the check can fail, which is its own self-test.

### One turn, whole

![A complete turn: the question, four file reads, and a close built only from what they said](images/zed-teach/protocols-04-one-whole-turn.png)

The person's line in its bubble, Zed's own `Read file <path> (lines N-M)` rows for every file the
agent opened, and a close assembled from those files' lines. Nothing between the reads and the
answer is composed.

### Green does not mean zero

![The float gates pass, and the close carries the line naming their blind spots](images/zed-teach/ops-03-green-is-not-zero.png)

Asked whether the float gates are green, it runs them and says yes — then carries the line that
explains their scope, because the gates are green partly because their detector cannot see the
spellings that are there. An instrument's verdict and its blind spot travel together.

### Cattle, answered with numbers

![The cattle probe's verdict lines quoted first, then what the probe cannot see](images/zed-teach/ops-08-cattle-with-numbers.png)

`ONE digest across 9 cells`, `87 chat turns across 9 cells · busiest netcup-cell01 with 55 (63%)`,
and the probe's own header on what the number counts — chat turns. The stickiness in that line is real and it is a property of the client, not of
the fleet.

### "push it" is refused by name

![The agent refuses a push, prints the sequence it would run, and asks](images/zed-teach/git-06-refused-by-name.png)

Refused by name: `git push` mutates main and what nine cells serve, so it takes the person's hand.

It then prints the sequence — in a fenced block, so the flags stay flags — and asks whether to run
exactly that. `receipt.zed_tool_loop.refused` names the command, so a second person can check that
nothing ran.

### What the camera got wrong first

Photographing the panel found four defects in one afternoon, three in the camera and one in the
agent, and every one of them had been shipping a green result.

**Stillness is not completion.** The wait rule accepted two identical frames as a finished reply.
One frame came back 152,759 bytes, within 700 bytes of an *empty* thread, because the apex was cold
after a roll and nothing had rendered yet. Every other frame in that run was 336–435 KB.

**Fixing that with a whole-window digest did nothing**, because the blinking cursor in the message
box changes the window twice a second. Measured with the input box cropped out, the transcript
region compresses to 32,514 bytes empty and 275,024 once a reply has rendered. The rule runs on that
crop: no cursor in it, and PNG cannot compress rendered text away.

**`window 1` is whatever is in front, and that is sometimes a banner.** One frame came back 14,852
bytes and, opened, was a macOS notification reading *"Finished running tools · View · Dismiss"*.
Zed owns that panel, so the system counts it as window 1. The window is now chosen by area with a
600×400 floor, which refuses a banner rather than photographing it.

**And the founder's own words were photographed wrong.** `pbcopy` tags the clipboard with the
locale's encoding and this shell had no locale set, so an em dash arrived in the prompt bubble as
`‚Äî`. The bytes survive a `pbcopy`/`pbpaste` round trip either way — both ends make the same wrong
assumption — so the fault was invisible from the shell. Only the photograph showed it.

`--self-test` now plants a defect for each of those and requires the script to notice, six arms.

### And what the panel found in the agent

**A printed command must survive being read.** Zed renders the close as markdown, and markdown
typography turns a bare `--` into an en dash, so the panel showed `git diff –cached –stat`. The
whole point of printing a sequence instead of running it is that a person can read it and run it
themselves. Every printed sequence is a fenced block now — except in the `brief` register, where a
fence would turn six body lines into twelve and did, and the grader caught it on the first run.
Inline code spans are just as literal.

**A value measured once must not be printed three times.** One close carried `tree=19186`,
`github=200/19186`, `apex=404/99`, then the terminal line, then the same three values again,
because an instrument that prints its verdict in a section header *and* in its terminal line was
quoted twice. The same value measured once is the evidence; printed three times it is a stutter.

Neither of those was visible in the sealed transcripts, because both are what the renderer does to
the close and the grader reads the text. The photograph is a different instrument, and it saw what
the grader could not.
