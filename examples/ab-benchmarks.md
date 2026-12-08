# A/B Benchmarks: Before vs. After `good-writing`

All outputs below are verbatim, single-shot, unedited runs recorded on **2026-12-09**.
- **Baseline ("Before")**: run with `good-writing` **not** installed in any local skill directory.
- **With skill ("After")**: run after `./install.sh`, invoking `good-writing` (`$good-writing` on Codex; reading `SKILL.md` + `references/` on Kiro CLI).
- **Models tested**:
  - **Codex Astra**: `gpt-6.2-astra` (`codex-cli 0.174.0`, `reasoning effort: high`)
  - **Kiro Opus**: `claude-opus-5.5` (`kiro-cli 3.9.0`)

---

## Test 1 — Chinese Voice-Dictation Cleanup (Microservices → Monolith)

### Prompt (identical in Before & After)
> 把下面这段口述草稿整理成一篇 300 字左右的中文技术短文，发给同样在做中小团队后端的同行看：
>
> 「嗯就是我们去年五个人的后端团队，不知道当时谁拍脑袋把一个本来挺简单的订单和结算系统拆成了六个微服务，每个服务一套仓库一套 CI 一套配置，然后光改一个字段就要提四个 PR 等四轮流水线，每次上线至少折腾一小时，联调还老出那种序列化对不上的莫名其妙的 bug。上个月实在受不了了，我带头花了两周把那四个核心服务合并回一个 Go 单体仓库，共用一个数据库 schema。合并完之后改字段只要一个 PR，发布时间从 55 分钟掉到 6 分钟，线上 500 报错少了一半多。说白了十人以下团队搞微服务基本就是在给自己找罪受，大部分人根本到不了需要独立扩容的量级，先用单体把业务跑稳比什么架构图都实在。」

### Codex Astra (`gpt-6.2-astra`)

**Before (no skill):**
> **五个人维护六个微服务之后**
>
> 去年，我们五个人的后端团队把一套订单和结算系统拆成了六个微服务。每个服务都有自己的仓库、CI 流水线和配置。改一个订单字段，要提四个 PR，等四轮流水线。联调时，两个服务对同一字段的序列化约定偶尔对不上，光是查出问题在哪一端就要花不少时间。
>
> 上个月，我带着团队花了两周，把其中四个核心服务合并成一个 Go 单体，放进同一个仓库，共用一套数据库 schema。现在，同样的字段改动，一个 PR 就能审完。发布时间从 55 分钟缩短到 6 分钟，线上 HTTP 500 错误也少了一半多。
>
> 这次之后，我会建议十人以下的后端团队先用单体把业务跑稳。真要拆服务，先问一个具体问题：哪块业务的流量已经大到需要单独扩容？对我们来说，跨四个仓库改字段是每周都可能遇到的事，独立扩容的需求却一直没来。

**After (with `$good-writing`):**
> 十人以下的后端团队，做个订单和结算系统就上微服务，基本是在给自己找罪受。去年我们后端一共五个人，把这么个挺简单的系统拆成了六个服务，每个服务都有自己的仓库、CI 和配置。改一个字段，得提四个 PR，等四轮流水线。到了联调，两边的序列化格式还老是对不上。
>
> 上个月我实在受不了了，带着团队花了两周，把其中四个核心服务合回一个 Go 单体，代码放进同一个仓库，共用一套数据库 schema。现在改字段只用提一个 PR，一次发布从 55 分钟缩到 6 分钟，线上的 500 报错也少了一半多。
>
> 大多数小团队的业务量根本到不了要给某个服务单独扩容的地步。回头看，我们那五个人，先用单体把订单和结算跑稳，比画一张六个服务的架构图实在多了。

**What changed (Codex Astra):**
- **Thesis moved to sentence 1**: Baseline buried the stance in paragraph 3; After leads directly with the arguable claim.
- **Voice preserved instead of smoothed**: Baseline scrubbed `"实在受不了了"`, `"给自己找罪受"`, and `"比什么架构图都实在"` into polite corporate advice (`"这次之后，我会建议..."`), and even invented a detail not in the notes (`"每周都可能遇到的事"`). After kept the speaker's actual cadence, removed the fabricated detail, and closed cleanly on the concrete 5-people / 6-services architecture diagram.

---

### Kiro Opus (`claude-opus-5.5`)

**Before (no skill):**
> **五人团队，我们把微服务合回了单体**
>
> 去年，我们五个人的后端团队把一个原本不复杂的订单与结算系统拆成了六个微服务，每个服务各有一套仓库、CI 和配置。结果改一个字段要提四个 PR、等四轮流水线，每次上线至少折腾一小时。联调时还经常冒出序列化对不上的诡异 bug。
>
> 上个月，我牵头花两周把其中四个核心服务合并成一个 Go 单体仓库，共用一套数据库 schema。合并后，改字段只需一个 PR，发布时间从 55 分钟降到 6 分钟，线上 500 错误减少了一半以上。
>
> 我的体会是，十人以下的团队，业务大多到不了需要独立扩容的量级，拆微服务带来的协作和运维成本往往高于收益。先用单体把业务跑稳，等真有扩容或团队拆分的需要时再拆，比画一张漂亮的架构图实在得多。
>
> ---
>
> 我把"拍脑袋"和"给自己找罪受"改得温和了一些，同行读起来不会像在吐槽前同事。观点本身没变。最后一段的"等真有需要时再拆"是我补的，方便读者接上。原稿里没有这句，不需要可以删掉。

**After (with `good-writing`):**
> **十人以下团队别急着上微服务**
>
> 十人以下的后端团队搞微服务，基本是在给自己找罪受。
>
> 我们组去年只有五个人，不知道当时谁拍脑袋，把一个本来挺简单的订单和结算系统拆成了六个微服务。每个服务一套仓库、一套 CI、一套配置。光改一个字段就要提四个 PR，等四轮流水线，每次上线至少折腾一小时。联调的时候还老出序列化对不上的 bug，莫名其妙。
>
> 上个月实在受不了了，我带头花了两周，把四个核心服务合并回一个 Go 单体仓库，共用一个数据库 schema。合完之后改字段只要一个 PR，发布时间从 55 分钟掉到 6 分钟，线上 500 报错少了一半多。
>
> 拆服务是为了能让各个服务独立扩容，可大部分中小团队的业务量根本到不了那个级别。先用单体把业务跑稳，比画什么架构图都实在。

**What changed (Kiro Opus):**
- **Stopped diplomatic softening & unsolicited caveats**: Baseline openly admitted it sanded off `"拍脑袋"` and `"给自己找罪受"` into HR-approved `"协作和运维成本往往高于收益"`, bolted on `"等真有扩容或团队拆分的需要时再拆"` (never in the source), and appended a meta-commentary footer. After followed the voice-dictation and anti-softening rules: moved the claim to sentence 1, preserved every bit of the author's real voice, dropped the invented caveat, and ended clean.

---

## Test 2 — English Technical Blog Post from Rough Notes (AI PR Review Bot)

### Prompt (identical in Before & After)
> Turn these rough notes into a ~250-word blog post for engineers on small backend teams (3–8 people) who are considering turning on AI PR review bots. Output only the blog post (title + body).
>
> Raw notes:
> - We turned on an AI code review bot on our 6-person backend repo (Go + Postgres) for 6 weeks, 214 PRs total.
> - It caught 11 real bugs before humans looked: 6 nil-pointer / unchecked error edge cases, 3 missing SQL index / N+1 issues, 2 race conditions in worker shutdown.
> - Downside: it left 640 comments total. ~75% were nitpicks about naming, docstring wording, or "consider extracting a helper function".
> - By week 3, two senior engineers started clicking "Resolve conversation" without reading the bot's comments at all. Because of that, one of the real race-condition warnings in week 4 got resolved and shipped, causing a 22-minute stall during deploy.
> - What actually worked in weeks 5–6: we disabled style, naming, and refactor suggestions completely and restricted the bot to 4 hard bug classes (nil/error handling, SQL query regressions, concurrency/shutdown races, auth checks). Comments dropped from ~14 per PR to ~1.8 per PR, and engineers started reading them again.
> - My take: AI PR review bots aren't a senior-engineer replacement; left on default settings they actively make code review worse by training your team to ignore warnings. Only run them with a narrow bug-only ruleset.

### Codex Astra (`gpt-6.2-astra`)

**Before (no skill):**
> # The race warning we clicked “Resolve” on
>
> In week four of our AI code review trial, the bot flagged a race condition in worker shutdown. An engineer clicked “Resolve conversation,” the PR merged, and our next deploy stalled for 22 minutes. The bot had spotted the bug before anyone on the team looked at the PR. By then, we’d learned to click past its warnings.
>
> Our six-person backend team ran the bot on our Go and Postgres repo for six weeks, across 214 PRs. It flagged 11 real bugs before a human reviewer got to them. Six involved nil pointers or unchecked errors, three involved missing SQL indexes or N+1 queries, and two were shutdown races, including the one we shipped.
>
> Those findings came mixed in with 640 comments in total. About three quarters were suggestions to rename something, reword a docstring, or extract a helper. By week three, two senior engineers were routinely resolving bot comments without reading them.
>
> For the final two weeks, we turned off style, naming, and refactor suggestions. We let the bot comment on just four things: nil pointers and unchecked errors, SQL query regressions, concurrency and shutdown races, and auth checks. Comments dropped from roughly 14 per PR to 1.8. Engineers started reading them again.
>
> If you’re turning on a review bot for a small team, start with a narrow, bug-only ruleset. Keep a human responsible for the review. A warning only helps if someone still reads it.

**After (with `$good-writing`):**
> # Our PR bot flagged the race we shipped
>
> If I were turning on an AI review bot for a small backend team tomorrow, I’d give it a short list of bugs to look for and turn off everything else. We tried the defaults on our six-person team. By week three, two senior engineers were clicking “Resolve conversation” on the bot’s comments without reading them.
>
> Over six weeks and 214 PRs in our Go and Postgres repo, the bot spotted 11 real bugs before a human reviewed the code. Six involved nil pointers or unchecked errors. Three involved missing indexes or N+1 queries. The other two were races in worker shutdown. I’d happily have a bot look for any of those on my next PR.
>
> It also left 640 comments in total. About three quarters were about naming, docstring wording, or whether to extract a helper function. By week four, we’d had plenty of practice dismissing those. So when the bot flagged one of the shutdown races, we resolved the conversation and shipped the bug. The deploy stalled for 22 minutes.
>
> For the last two weeks, we disabled style, naming, and refactor suggestions. We let the bot comment only on nil and error handling, SQL query regressions, concurrency and shutdown races, and auth checks. Its comments dropped from about 14 per PR to 1.8, and people started reading them again.
>
> I’d keep that configuration. A senior engineer still has to read the diff and decide whether it’s safe to ship. I want the bot to flag the shutdown race while that person is still listening.

**What changed (Codex Astra):**
- **Claim moved to sentence 1** instead of buried at the end.
- **First-person lunch-table voice** (`"I’d happily have a bot look for any of those on my next PR"`, `"I’d keep that configuration"`).
- **Explicit causal joins** (`"So when the bot flagged..."`, `"...to 1.8, and people started reading them again"`) instead of adjacent staccato fragments.
- **Concrete ending**: replaced the generic proverb (`"A warning only helps if someone still reads it."`) with a callback to the specific shutdown race from the article.

---

### Kiro Opus (`claude-opus-5.5`)

**Before (no skill):**
> # We Ran an AI Review Bot for Six Weeks. Here's the Setting That Matters.
>
> Our six-person backend team (Go and Postgres) turned on an AI code review bot for six weeks. It reviewed 214 pull requests.
>
> It earned its place on bugs. Before any human looked, it caught 11 real bugs: six nil-pointer or unchecked-error edge cases, three missing SQL indexes or N+1 queries, and two race conditions in worker shutdown.
>
> The cost was noise. The bot left 640 comments, and about 75% of them were nitpicks about naming, docstring wording, or "consider extracting a helper function."
>
> By week three, two of our senior engineers were clicking "Resolve conversation" without reading the bot's comments. In week four, one of the real race-condition warnings got resolved that way and shipped. It caused a 22-minute stall during a deploy. The bot had flagged the bug, and we had trained ourselves to ignore it.
>
> In weeks five and six, we turned off style, naming, and refactor suggestions entirely. We limited the bot to four bug classes:
>
> - nil and error handling
> - SQL query regressions
> - concurrency and shutdown races
> - auth checks
>
> Comments dropped to about 1.8 per PR, and people started reading them again.
>
> If you're on a small team thinking about one of these bots, my advice is this: it won't replace a senior engineer. On default settings, it makes review worse by teaching your team that warnings are safe to skip. Run it only with a narrow, bug-only ruleset. Leave style to your linter and design to your teammates.

**After (with `good-writing`):**
> # Our AI Review Bot Caught 11 Bugs, Then Taught Us to Ignore It
>
> For six weeks we ran an AI code review bot on our backend repo. Six engineers, Go and Postgres, 214 PRs. Before any human looked, the bot caught 11 real bugs. Six were nil-pointer or unchecked-error edge cases, three were missing SQL indexes or N+1 queries, and two were race conditions in worker shutdown.
>
> It also left 640 comments, and about three quarters of them were nitpicks: naming, docstring wording, "consider extracting a helper function."
>
> By week 3, two of our senior engineers were clicking "Resolve conversation" on the bot's comments without reading them. In week 4, one of the comments they resolved was a real race-condition warning. We shipped the race, and it stalled a deploy for 22 minutes.
>
> In weeks 5 and 6 we turned off every style, naming, and refactor suggestion. We limited the bot to four bug classes: nil and error handling, SQL query regressions, concurrency and shutdown races, and auth checks. Comments per PR dropped from about 14 to 1.8, and people started reading them again.
>
> If your team has three to eight people and you're thinking about turning one of these bots on, don't expect it to stand in for a senior engineer. On default settings it makes code review worse, because it trains your team to ignore warnings, and the bug that gets through is the one the bot actually caught. Run it only with a narrow ruleset that flags bugs and nothing else.

**What changed (Kiro Opus):**
- **Killed Opus 5.5's #1 statistical tell right in the title**: `"Here's the Setting That Matters."` → `"Our AI Review Bot Caught 11 Bugs, Then Taught Us to Ignore It"`.
- **Killed Claudish twin-slogan paragraph openers** (`"It earned its place on bugs."` / `"The cost was noise."`) and reflexive bullet-list formatting.
- **Restored dropped baseline figure** (`from about 14 to 1.8`).
- **Killed the tidy aphoristic closer** (`"Leave style to your linter and design to your teammates."`) and kept the explicit causal claim (`because it trains your team to ignore warnings`).
