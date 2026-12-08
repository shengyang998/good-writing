# good-writing

An agent skill for writing, rewriting, and reviewing essays, technical posts, memos, and voice transcripts so they read as **useful, clear, and yours**—while countering the specific 2026 failure modes of **Claude**, **Codex / GPT**, **Gemini**, and **DeepSeek** in both English and Chinese.

Grounded in Addy Osmani's [*Good writing, with or without an agent*](https://x.com/addyosmani/status/2130198795678015606) (2026-12-08) and empirical 2026 model-tell analyses.

## Why another writing skill?

Old "anti-AI" prompts ban 2024 buzzwords (*delve, tapestry, landscape*). Frontier 2026 models already dropped most of those and picked up subtler ruts instead—editorializing (*"this matters"*), defensive compliance hedging (*"does not by itself establish"*), silent tone-polishing that scrubs your actual voice, paired-adjective textbook prose, and Chinese macro-clichés (*本质上、底层逻辑、悄然*).

Word blacklists also miss the real problem: if a draft has no concrete reader, no arguable claim, and no evidence only you have, deleting banned words just leaves clean fluff.

`good-writing` fixes both layers:
1. **Structural craft** — one specific reader, knowledge-gap framing, one arguable claim early, copy-paste fluff cut, explicit logic connectors (`because/although/so`), reorganizing instead of smoothing, and never faking personal anecdotes.
2. **Model-specific countermeasures** — each model family loads its own failure profile and bilingual (EN + ZH) before/after rewrites.

## Model-Specific Weaknesses Targeted (2026)

| Model Family | Primary Writing Failure Modes | What the Skill Enforces |
| --- | --- | --- |
| **Claude** (Opus 5 / 5.5, Sonnet 4.x–5.x) | *"This matters"* / *"Why X matters"* editorializing; *"More than X, it's Y"* elevation frames; Claudish words (*load-bearing, dependable, quietly, genuinely*); clause-heavy elliptical sentences; silently softening sharp stances and bolting on balanced caveats. | Cut all significance announcements; state consequences directly; break stacked clauses; use human actors; keep the author's exact edge intact. |
| **Codex / GPT** (GPT-5.x, GPT-6 Astra) | Compliance-officer hedge chains (*does not by itself establish*, *may provide*, *不代表…不等于…*); tone-polishing blunt voice notes into polite *"我的建议是..."* advice; staccato adjacent fragments with missing causal links; bold-lead bullet lists; Rule of Three; Chinese translationese; trailing *"If you'd like..."* offers. | Lead with the claim in sentence 1; max 1 caveat only if the author stated it or it changes the decision; preserve blunt spoken idioms; connect adjacent statements with `because/although/so`; stop when finished. |
| **Gemini** (Gemini 3 / 3.5 / 4) | Airless textbook / SEO-overview tone; `<adj 1>, <adj 2> <noun>` stacking (*cold, calculating silence*); reflexive bullet lists and mini-headers; stock openers (*When it comes to...*, *Here is a breakdown...*) and closers (*Whether you are X or Y...*); mechanical loops (*architect, catalyst, mechanics*); sunny glazing over real tradeoffs. | Write to one human peer; cut paired adjectives; keep friction and tradeoffs unresolved; drop boilerplate intros/outros and mechanical metaphors. |
| **DeepSeek** (V3 / R1 / V4 / 4.1, ZH + EN) | Chinese buzzwords (*本质上、底层逻辑、悄然、重塑、赋能、闭环、宛如、一记重锤*); rigid 总-分-总 + 3 parallel subheadings + forced grand elevation ending (升华/点题); V4/4.1 "tell, don't show" over-explanation loop after every concrete beat; philosophical postscripting in English; mechanical connectors (*Furthermore, Moreover*). | Let concrete actions stand without explaining what they "reveal"; break 3-subheading symmetry; ban forced elevation endings in ZH and EN; name concrete mechanisms instead of abstract nouns. |

## Install

Works across **Claude Code**, **Codex**, **Kiro CLI**, **Antigravity / Gemini**, **OpenCode / omp**, and any harness reading `~/.agents/skills`.

```bash
git clone https://github.com/shengyang998/good-writing
cd good-writing
./install.sh
```

By default, `./install.sh` installs into `~/.agents/skills/good-writing` plus every local harness directory it detects (`~/.claude`, `~/.codex`, `~/.kiro`, `~/.gemini/config`, `~/.config/opencode`). Target specific harnesses with flags:

```bash
./install.sh --codex --kiro
./install.sh --all
```

## Usage

Invoke `/good-writing` (or `$good-writing` in Codex) in three modes:

- **Draft from notes or voice dictation** — `"$good-writing turn these rough notes into a 300-word post for small backend teams"`
- **Rewrite / De-slop** — `"/good-writing rewrite this draft—cut fluff and strip AI tells without flattening my tone"`
- **Adversarial review** — `"/good-writing review this essay and flag every paragraph that fails the copy-paste fluff test"`

## Real A/B Benchmarks (Codex Astra & Kiro Opus)

Full verbatim single-shot comparisons (English rough-notes post + Chinese voice-dictation cleanup) live in [examples/ab-benchmarks.md](examples/ab-benchmarks.md).

### Snapshot 1 — Chinese Voice Dictation on **Kiro Opus (`claude-opus-5.5`)**
*Input: raw spoken note saying a 5-person team split a simple order/settlement system into 6 microservices ("不知道当时谁拍脑袋"), spent 2 weeks merging 4 back into a Go monolith (deploy 55 min → 6 min, 500s down >50%), concluding "十人以下团队搞微服务基本就是在给自己找罪受…比什么架构图都实在".*

- **Before (no skill)**: Buried the thesis at the end, sanded `"拍脑袋"` and `"给自己找罪受"` into HR-speak (`"拆微服务带来的协作和运维成本往往高于收益"`), invented a balanced caveat the speaker never said (`"等真有扩容或团队拆分的需要时再拆"`), and added a footer confessing it softened the tone.
- **After (`good-writing`)**: Moved the blunt claim to sentence 1 (`"十人以下的后端团队搞微服务，基本是在给自己找罪受。"`), kept the author's real phrasing (`"拍脑袋"`, `"实在受不了了"`, `"比画什么架构图都实在"`), added zero invented caveats, and stopped clean.

### Snapshot 2 — Chinese Voice Dictation on **Codex Astra (`gpt-6.2-astra`)**
- **Before (no skill)**: Scrubbed every blunt idiom into polite corporate advice (`"这次之后，我会建议..."`), buried the thesis at the bottom, and fabricated a frequency detail (`"每周都可能遇到的事"`) not in the notes.
- **After (`good-writing`)**: Opened directly on the claim (`"十人以下的后端团队，做个订单和结算系统就上微服务，基本是在给自己找罪受。"`), preserved `"上个月我实在受不了了"` and the speaker's rhythm, dropped the fabricated claim, and closed on the concrete 5-people / 6-services diagram.

### Snapshot 3 — English Blog Post on **Kiro Opus (`claude-opus-5.5`)**
- **Before (no skill)**: Titled `# We Ran an AI Review Bot for Six Weeks. Here's the Setting That Matters.` (hitting Opus 5.5's #1 empirical tell right in the headline), used twin staged openers (`"It earned its place on bugs."` / `"The cost was noise."`), dropped a baseline figure (`~14/PR`), and ended with a parallel aphorism (`"Leave style to your linter and design to your teammates."`).
- **After (`good-writing`)**: Titled `# Our AI Review Bot Caught 11 Bugs, Then Taught Us to Ignore It`, kept prose connected without reflexive bullets, restored `from about 14 to 1.8`, stated the causal link explicitly (`because`), and cut the proverb ending.

## Files

```text
good-writing/
├── SKILL.md                     # Core rules, Rule 0, 3 modes, 4-model table, 5-point self-audit
├── references/
│   ├── model-profiles.md        # Deep 2026 failure profiles + EN/ZH before/after rewrites
│   └── craft-rubric.md          # Pre-draft extraction, voice dictation cleanup, 5 diagnostic tests, Pangram guide
├── examples/
│   └── ab-benchmarks.md         # Verbatim Before/After runs on Codex Astra & Kiro Opus
├── install.sh                   # Multi-harness installer
└── LICENSE                      # MIT
```

## License

MIT
