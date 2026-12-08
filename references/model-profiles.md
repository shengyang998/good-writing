# Model-Specific Writing Profiles & Countermeasures (2026)

Abstract rules ("write naturally", "don't sound like AI") lose to post-training gravity. Concrete failure signatures paired with before/after rewrites override it. Identify the model generating (or that drafted) the text and apply its profile below.

---

## 1. Claude (Opus 5 / 5.5, Sonnet 4.x–5.x)

### Known Failure Modes
- **Significance editorializing**: telling the reader why a point matters (*"This matters because..."*, *"Why X matters"*) instead of showing the consequence. Empirical 2026 audits (e.g., Graphite) flagged *"this matters"* and *"why X matters"* at ~90–116× human baseline in Opus 5.5.
- **Elevation & contrastive frames**: evolved from *"It's not just X, it's Y"* into *"More than an X, it's a Y"* and staged binary setups (*"That's not decoration; it's error-prevention"*).
- **Claudish vocabulary & engineering metaphors**: *dependable*, *load-bearing*, *quietly*, *genuinely*, *honestly*, *frankly*, *structurally*, *plainly*, *nuanced*, *approval-gated*, *landed*, *connective tissue*, *frontier*, *regime*.
- **Elliptical, clause-bloated sentences**: long multi-clause sentences that circle an idea abstractly before dropping the real point at the end; inanimate nouns as grammatical subjects (*"The architecture demands..."*, *"Merge authority is restricted to..."*).
- **Silent softening / diplomatic override**: quietly watering down a blunt user opinion into balanced, HR-safe prose with tidy callback endings.

### Before → After Rewrites

**EN — Significance editorializing + Claudish metaphor**
- ✗ This constraint is genuinely load-bearing for release integrity, and this matters because teams have quietly drifted away from manual verification. It is more than a checklist—it is a dependable safeguard.
- ✓ Only owners can merge. Without that rule, unverified builds ship whenever a sprint runs late.

**EN — Elliptical clause stacking + inanimate subject**
- ✗ What makes this particular failure mode structurally revealing—and honestly worth sitting with for a moment—is that the caching layer implicitly assumes clock monotonicity across nodes that offer no such guarantee.
- ✓ The cache breaks because it assumes server clocks never jump backward. Ours do.

**ZH — 温和端水 + 过度解释意义**
- ✗ 这一点之所以真正重要，是因为它不仅仅关乎一次技术选型，更安静地重塑了团队长期的协作边界。坦白说，在稳定性和迭代速度之间，我们需要一种更微妙的平衡。
- ✓ 选这套方案不是为了优雅，是为了把回滚时间从 40 分钟压到 3 分钟。为此我们放弃了跨库事务，值。

### Claude Quick Checklist
- Delete every *"this matters"* / *"why X matters"* / *"worth noting"* / *"genuinely"* / *"quietly"* / *"load-bearing"* / *"dependable"*.
- Cut *"not just X, it's Y"* and *"more than X, it's Y"*—just state Y directly.
- Replace abstract noun subjects with people or concrete systems doing an action.
- Check that you did not soften the user's stance on your own initiative.

---

## 2. Codex / GPT (GPT-5.x, GPT-6 / Astra)

### Known Failure Modes
- **Compliance-officer hedging & defensive prose (GPT-6 / Astra hallmark)**: systematically diluting claims to preempt imaginary reviewers—*"does not by itself establish"*, *"may provide"*, *"in this specific context"*, *"not necessarily"*, Chinese hedge chains (*"理论上能跑通，实际存在风险，仅在本条件下不代表不能运行，大概率也许…"*). Caveats grow longer than the answer.
- **Unsolicited tone-polishing & balanced-caveat injection**: when cleaning rough notes or voice dictation, Astra silently sands off blunt phrasing (*"纯属瞎折腾"*, *"hard pass"*, *"waste of time"*) into polite corporate advice (*"我的建议是..."*, *"I would recommend..."*) and sneaks in a safe escape hatch (*"once scale justifies it"*) the author never said.
- **Staccato micro-fragments & fake arguments**: choppy one-sentence paragraphs or two short claims pasted side-by-side with no causal bridge (*"The benchmark is saturated. The model still fails in production."*).
- **Corporate / LinkedIn signposting**: *"Here's the thing:"*, *"Why it matters:"*, *"The big picture:"*, *"Let's unpack..."*, Rule-of-Three lists, reflexive **Bold Term:** bullet points for ideas that belong in plain prose.
- **Refusing to stop**: trailing helpfulness padding (*"If you'd like, I can also break down..."* / *"如果你愿意，我还可以帮你进一步拆解…"*).
- **Chinese translationese ("高级翻译腔")**: grammatically flawless Chinese structured like translated English (*"当涉及到性能瓶颈时，一个常被忽视的现实是…"*).

### Before → After Rewrites

**EN — Defensive hedging + staccato fake reasoning**
- ✗ Benchmarks are saturated. Models still fail in production. That does not by itself establish that evaluations are useless, though in certain contexts it may provide a useful signal that teams should consider revisiting their testing strategy. Here's the thing: it's not a model problem—it's an eval problem. If you'd like, I can also draft a rubric for your team.
- ✓ Our model scored 94% on the public benchmark and still failed on 18% of live tickets, because the benchmark never tested malformed PDFs. Stop chasing public leaderboards and build a 50-case set from last month's production failures.

**ZH — 免责套娃 + 磨平口语锋芒**
- ✗ 理论上这套缓存方案在多数场景下是能够跑通的，但这并不代表在高并发条件下不存在潜在风险。我的建议是先观察业务量，真遇到瓶颈再做调整。如果你愿意，我还可以从三个维度为你进一步拆解。
- ✓ 这套缓存直接上就行，扛日均十万请求没问题，别为了还没影的并发先把架构搞复杂。唯一要防的是大促峰值击穿，给热点 key 加个 5 秒本地兜底。

### Codex / GPT Quick Checklist
- State the actual answer or claim in sentence 1—never lead with scope caveats.
- Keep the author's blunt phrasing and spoken idioms; never rewrite strong claims into polite *"我的建议是..."* / *"I would suggest..."* with unasked balanced escape hatches.
- Max 1 qualifier per claim, only when the author stated it or it changes the decision, placed *after* the claim.
- Join staccato adjacent sentences with `because` / `although` / `so`, or fold them into varied sentence lengths.
- Convert unnecessary **Bold:** bullet lists back into connected paragraphs.
- Cut *"Here's the thing"*, *"The big picture"*, *"does not by itself establish"*, and every trailing offer to do more.

---

## 3. Gemini (Gemini 3 / 3.5 / 4 / Argon)

### Known Failure Modes
- **Airless textbook / documentation register**: reads like an encyclopedia entry, product landing page, or SEO explainer even when the task is a personal essay, postmortem, or opinion piece.
- **Adjective-stacked noun formula**: repeating `<adj 1>, <adj 2> <noun>` (*"a cold, calculating silence"*, *"a sharp, analytical lens"*, *"a robust, scalable foundation"*).
- **Listicle & boilerplate reflex**: breaking narrative flow into mini-headers and bullet summaries; stock openers (*"Here is a breakdown of..."*, *"When it comes to..."*) and stock wrap-ups (*"Whether you are a beginner or a seasoned engineer, mastering X is essential."*).
- **Mechanical vocabulary loops & sunny glazing**: overusing *architect*, *catalyst*, *mechanics*, *landscape*, *tapestry*, *crucial*; smoothing real friction or failure into upbeat, frictionless transitions.
- **Stiff Chinese prose**: overly formal, textbook-like Chinese with repetitive connectors and cheerful concluding slogans.

### Before → After Rewrites

**EN — Textbook opener + stacked adjectives + boilerplate closer**
- ✗ When it comes to building reliable mobile apps, memory management serves as the robust, foundational architecture of user experience. Here is a breakdown of three crucial mechanics every developer should understand: ... Whether you are shipping an indie app or leading an enterprise team, prioritizing memory hygiene is an essential catalyst for long-term success.
- ✓ Our iOS app kept getting killed by Jetsam ten seconds after users opened the camera, because two preview buffers held 180 MB each on a 4 GB phone. Dropping the shadow copy to half-resolution cut crash reports by 72% overnight.

**ZH — 百科腔 + 机械总分 + 鸡汤结尾**
- ✗ 当谈到高效的团队沟通时，清晰、透明的文档体系是推动项目成功的关键催化剂。以下是提升文档质量的三个核心维度：……无论你是初创团队的开发者还是大型企业的架构师，重视文档建设都将为你的长期发展奠定坚实基础。
- ✓ 我们组以前每次交接都要口头讲两小时，不是没人写文档，是文档里全写“怎么用”，没写“为什么当初没选 B 方案”。后来规定每个设计文档第一段只写被否掉的方案和原因，新人上手时间掉了一半。

### Gemini Quick Checklist
- Delete *"When it comes to..."*, *"Here is a breakdown..."*, and *"Whether you are X or Y..."*.
- Scan for paired adjectives (`adj1, adj2 noun`)—cut at least one adjective or replace the pair with a concrete fact.
- Replace *architect / catalyst / mechanics / landscape / crucial* with plain verbs and objects.
- Keep rough edges, real costs, and unresolved tradeoffs instead of polishing them into upbeat takeaways.

---

## 4. DeepSeek (V3 / R1 / V4 / DS 4.1 — Chinese & English)

### Known Failure Modes
- **Chinese macro-buzzword &公众号套话**: *本质上*, *底层逻辑*, *悄然*, *重塑*, *赋能*, *抓手*, *闭环*, *降本增效*, plus melodramatic imagery (*宛如*, *轰然倒塌*, *一记重锤*, *撕裂*, *时代的齿轮*).
- **Rigid 总-分-总 + 3 parallel subheadings + 强行升华**: every piece collapses into an intro, three symmetrically titled sections, and a grand philosophical wrap-up (*"总而言之，技术终将回归人性…"*).
- **V4 / 4.1 over-polishing & "tell, don't show" loop**: trying to make every sentence sound profound; after describing a concrete event, immediately appending an explanatory sentence telling the reader what it reveals (*"...which reveals the quiet fragility of..."*).
- **Philosophical postscripting & conclusionary tags**: carrying Chinese *diǎntí* (点题) habits into English prose (*"...which is just how it is with these teams"*, *"...and in that silence, everything was said"*).
- **Positivity/harmony smoothing & stiff English transitions**: resolving conflict too neatly; leaning on *Furthermore*, *Moreover*, *In addition*, *On the other hand*.

### Before → After Rewrites

**ZH — 底层逻辑 + 悄然 + 煽情升华**
- ✗ 本质上，这场看似普通的技术重构，实则悄然重塑了研发团队的底层逻辑。它如同一记重锤，敲碎了旧有流程的枷锁，打通了从需求到交付的价值闭环。总而言之，工具的迭代从未停止，唯有拥抱变化的人，才能在时代的浪潮中立于不败之地。
- ✓ 这次重构最值钱的改动只有一处：把构建脚本从 Groovy 换成了纯 Go 二进制。CI 耗时从 19 分钟降到 4 分钟，以前大家为了省一次构建把三天代码攒成一个大 PR，现在一天能合四次。

**EN — "Tell, don't show" loop + philosophical postscript + mechanical connector**
- ✗ Furthermore, the engineer closed the laptop without arguing—a small gesture that quietly revealed how thoroughly the team's trust had eroded over the quarter. After all, when metrics replace judgment, silence is the only honest response left, which is just how it is in organizations that stop listening.
- ✓ After the third metric review, our lead stopped bringing migration proposals to the meeting. She just merged the minimum ticket and logged off at six.

### DeepSeek Quick Checklist
- Ban *本质上 / 底层逻辑 / 悄然 / 重塑 / 赋能 / 闭环 / 抓手 / 宛如 / 一记重锤 / 总而言之*.
- Break the 3-subheading symmetry; cut forced elevation endings (升华/点题).
- After every concrete detail or action, check whether the next sentence is just explaining what the detail "means"—if so, delete the explanation and let the fact work.
- In English, strip *Furthermore / Moreover / In addition* and cut philosophical wrap-up clauses at paragraph ends.

---

## Cross-Model Shared Slop Patterns (Always Ban)

Even as individual models evolve, reject these across every model family:
- Fake reasoning pairs: two unconnected short statements implying cause without `because / although / so`.
- Unverifiable authority: *"studies show"*, *"experts agree"*, *"industry leaders know"*, *"研究表明"*, *"业内共识"*.
- Empty importance words: *crucial, pivotal, transformative, groundbreaking, game-changer, 颠覆性, 里程碑式*.
- Throat-clearing openings: dictionary definitions, *"In today's fast-paced world..."*, *"随着人工智能的飞速发展…"*, *"In this article, we will explore..."*.
- Laundry-list endings: *"Things to keep in mind"*, *"In conclusion, by doing X, Y, and Z..."*, *"最后，让我们拭目以待…"*.
