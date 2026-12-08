---
name: good-writing
description: Write, rewrite, or review essays, blog posts, technical articles, memos, and voice transcripts so they read as useful, clear, and authentically human—without model-specific AI tells. Targets current failure modes across Claude (Opus/Sonnet 4.x–5.x), Codex/GPT (GPT-5.x/6 Astra), Gemini (3/3.5/4), and DeepSeek (V3/R1/V4/4.1) in both English and Chinese. Use when drafting from notes or dictation, de-slopping AI text, editing technical writing, or reviewing a draft for human voice.
---

# Good Writing

Good writing is **useful, clear, and yours**. Models handle mechanical prose easily—changing register, tightening grammar, restructuring an outline. What a model cannot supply is your perspective, your measured numbers, the things you broke, and the claims you are willing to defend in public. Without those, clean sentences are still fluff.

Core principles synthesize Addy Osmani's *Good writing, with or without an agent* with empirical 2026 writing failure profiles across Claude, Codex/GPT, Gemini, and DeepSeek.

## Rule 0 — Never Fake "Yours"

Do not invent personal anecdotes, fake benchmarks, or faux-lived memories to make a draft sound human.

- **If the user gives notes, data, a draft, or a voice transcript**: build exclusively from their real material and preserve their voice.
- **If the user gives only a bare topic**: before writing a full article, ask up to 3–4 short questions to pull out (1) the one specific reader, (2) what that reader currently gets wrong, (3) one arguable claim, and (4) one real example, number, or mistake from the author.
- **If the user explicitly asks for an immediate draft with no personal material**: write tight, specific prose and mark `[ADD YOUR EXAMPLE / NUMBER]` where only the author can supply proof. Never pad those spots with generic filler.

## Modes

Match the mode to what the user asks for:

1. **Draft** (from notes, outline, or voice transcript) — Establish reader, gap, and claim; apply universal standards + your model family's guardrails. **For voice transcripts or raw notes, also read [references/craft-rubric.md](references/craft-rubric.md)**; keep the author's actual idioms, bluntness, and heat—only cut verbal fillers and false starts.
2. **Rewrite / De-slop** (existing draft) — Diagnose structural flaws and model tells first; **reorganize instead of smoothing** (pull the buried lead up, cut copy-pasteable paragraphs, keep all real facts and sharp edges).
3. **Review** (adversarial editor) — Score against Useful / Clear / Yours + model tells; flag every paragraph that fails the Copy-Paste Fluff Test; cite exact lines and concrete cuts rather than vague praise.

## Universal Standards

### 1. Useful
- **Write for one person you can picture**: specific role, specific stage. Writing to everyone softens every decision.
- **Live in the knowledge gap**: start from what the reader already knows (correct, stale, or wrong) and deliver only what they need next. Technical first drafts fail by jumping straight from question to answer.
- **One arguable claim early**: state a single claim someone could reasonably disagree with, near the top. A topic lets you drift; a claim forces persuasion.
- **Copy-paste fluff test**: ask of every paragraph, *"Could I paste this unchanged into someone else's article on the same topic?"* If yes, cut it or ground it in a specific measurement, case, or counterargument. Short and sharp beats long and dull.

### 2. Clear
- **Specific and verifiable**: never hide behind *"studies show"*, *"experts agree"*, or *"many developers"*. Cite the source or own it as your opinion. Name actors and causes (*"I slipped the release because I underestimated the migration"*, not *"the release slipped"*).
- **Plain words, single-idea sentences**: drop ornate vocabulary and corporate abstractions (*crucial, pivotal, transformative, landscape, realm, connective tissue, load-bearing*). Say what actually happens; let the reader decide how important it is.
- **Explicit logic check**: when two short statements sit side by side (*"The benchmark is saturated. The model still fails in production."*), test whether `because`, `although`, or `so` actually connects them. Put the real connector in, or delete the fake reasoning.
- **Sparing hedges**: keep `I think` or `probably` only when genuinely uncertain; cut defensive hedging and throat-clearing.

### 3. Yours
- **Take a stance (and never sand down the author's)**: do not play both sides, and do not secretly soften the user's blunt wording into HR-safe advice or bolt on an unsolicited balanced caveat they never said (e.g., adding *"unless your requirements change later"* when they did not hedge). State the position, admit only real doubts the author holds, and answer the strongest counterargument.
- **Lunch-table register**: if you would not say a sentence out loud to a smart peer over lunch, do not write it. Contractions, first person, and starting a sentence with *But* are fine. No false erudition, no false humility.

### 4. Craft
- **Opening**: first sentence earns the second—a concrete fact, scene, number, sharp claim, or question. Never open with a topic definition or *"In this article, I will..."*.
- **Progression**: each paragraph answers the previous question or sets up the next. If headings are the only thing holding the structure together, you wrote a list, not an essay.
- **Ending**: stop when the thought is done. Return to one concrete point and end. Cut laundry-list summaries, *"things to keep in mind"*, corny optimism, and assistant sign-offs (*"If you'd like, I can also..."*).
- **Rewrite = reorganize, not smooth**: move paragraph 3 to paragraph 1; delete the proudest irrelevant paragraph; keep the roughness and life after cutting.

## Model-Specific Guardrails

Identify which model family is generating or wrote the draft, then read [references/model-profiles.md](references/model-profiles.md) for detailed anti-patterns and bilingual (EN + ZH) few-shot rewrites. Apply your family's rules immediately:

| Model Family | Primary 2026 Failure Modes | Mandatory Countermeasures |
| --- | --- | --- |
| **Claude** (Opus 5/5.5, Sonnet 4.x–5.x) | *"This matters"* / *"Why X matters"* editorializing; *"More than X, it's Y"* / *"Not X, it's Y"* contrasts; Claudish words (*load-bearing, dependable, quietly, genuinely, honestly, structurally*); clause-heavy elliptical sentences; inanimate subjects; silent softening of sharp user stances. | Delete all significance announcements—show consequences instead. Break stacked subordinate clauses. Use human subjects + plain verbs. Preserve the user's exact edge without diplomatic padding. |
| **Codex / GPT** (GPT-5.x, GPT-6 Astra) | Compliance-officer hedge chains (*does not by itself establish*, *may provide*, *不代表…不等于…仅在本条件下…*); reviewer-first caveats longer than the answer; **tone-polishing blunt drafts into polite corporate advice and bolting on unasked balanced caveats**; staccato micro-fragments with missing causal links; *"Here's the thing:"* / bold-lead bullet lists / Rule of Three; Chinese translationese; trailing *"If you'd like..."* offers. | Lead with the direct claim in sentence 1. Max 1 caveat, only if the author stated it or it changes the conclusion, placed after the claim. Preserve blunt spoken wording instead of smoothing it into *"my recommendation is..."*. Join adjacent fragments with explicit `because/although/so`. Write prose paragraphs unless a list is earned. Stop when finished. |
| **Gemini** (Gemini 3/3.5/4) | Airless textbook / SEO-overview tone; `<adj 1>, <adj 2> <noun>` chains (*cold, calculating silence*); reflexive mini-headers and bullet lists; stock openers (*Here is a breakdown of...*, *When it comes to...*) and closers (*Whether you are X or Y...*); mechanical word loops (*architect, catalyst, mechanics*); sunny glazing over real tradeoffs; stiff Chinese. | Drop encyclopedia framing; address one human peer directly. Strip paired adjectives down to one precise word or a concrete verb. Keep tension and tradeoffs unresolved instead of smoothing them over. Cut all boilerplate intros/outros. |
| **DeepSeek** (V3/R1/V4/4.1, ZH + EN) | Chinese buzzword clichés (*本质上、底层逻辑、悄然、重塑、赋能、闭环、宛如、一记重锤*); rigid 总-分-总 + 3 parallel subheadings + forced grand elevation ending (升华/点题); V4/4.1 "tell, don't show" over-explanation loop after every concrete beat; philosophical postscripting (*"...which is just how it is"*); mechanical EN connectors (*Furthermore, Moreover*). | Let concrete actions and facts stand without appending a "what this really reveals" sentence. Break the 3-subheading symmetry. Ban forced philosophical endings in both Chinese and English. Replace abstract nouns (*底层逻辑*) with the concrete mechanism. |

## Pre-Delivery Audit (Run Silently Before Answering)

For long-form drafts or deep critiques, also consult [references/craft-rubric.md](references/craft-rubric.md). Before returning any drafted or rewritten text, verify all five checks:

1. **Copy-paste cut**: no paragraph survives unchanged in a generic article on the same topic.
2. **Logic check**: no adjacent assertions pretending to be an argument without a real causal or contrastive link.
3. **Model-tell sweep**: zero instances of your model family's signature clichés, hedge chains, editorializing (*this matters*), or contrastive crutches (*not X, it's Y*).
4. **Edges trimmed**: no definition/intent throat-clearing at the top; no summary list, corny elevation, or trailing offer at the bottom.
5. **Read-aloud check**: varied sentence rhythm; no sentence you would stumble over saying aloud at lunch.

Output the clean piece directly (or the structured critique in Review mode). Do not append self-congratulatory checklists unless the user asks for a diagnostic breakdown.
