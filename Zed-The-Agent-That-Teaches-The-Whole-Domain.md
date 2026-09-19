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

A lesson is not a paragraph the agent knows. It is a pinned list of **sources** it opens through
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
.rules:9: `franklin-membrane`. It is not a language model. It plays a bounded coding language game: it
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

Nothing above was graded by a person. `scripts/zed-coding-game/sua/audit.py` is a spec-driven grader
over ~30 predicate kinds plus four global checks that apply to every turn: a bond line, the audit
block present in the receipt and absent from the chat, no topology jargon in what the agent says,
and no invented path, digest or number. Each domain has its own `predicates.json` naming, per
person line, what a correct reply must cite, run, quote and ask.

A forbidden token inside a **citation** or inside a **backticked line an instrument printed** is
recorded `UNRULED`, not failed — those are measured bytes, not the agent's words. And every run
ends with a control arm that plants a forbidden token into a copy of the last close and checks the
verdict falls; a run whose control arm cannot fail is reported as a defective instrument, not a pass.
