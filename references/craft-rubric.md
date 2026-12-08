# Craft Rubric & Workflows

Detailed checks for long-form essays, technical posts, voice transcripts, and editorial reviews, adapted from Addy Osmani's *Good writing, with or without an agent*, William Zinsser's *On Writing Well*, Strunk & White, and George Orwell.

---

## 1. Pre-Draft Extraction (When Raw Material Is Thin)

Never write a 1,000-word article from a 5-word prompt and pretend it has a voice. Pull out four specifics first:

1. **One reader**: Who is sitting across from you? (e.g., *"a 3-year backend engineer debugging flaky CI"*, not *"developers"*.)
2. **The gap**: What do they already assume or get wrong, and what single thing do they need to know instead?
3. **One arguable claim**: Write it in one sentence someone could reasonably push back against.
   - Topic (weak): *"How we use AI agents for code review."*
   - Claim (strong): *"AI code review catches 30% of nil-pointer bugs before humans look, but wastes time whenever you let it comment on style."*
4. **Author-only proof**: At least one number you measured, bug you caused, decision you reversed, or concrete scene you witnessed.

If the user has none of #4 and still wants a skeleton now, write the structure tightly and drop explicit `[INSERT YOUR NUMBER / INCIDENT]` markers instead of hallucinating anecdotes.

---

## 2. Voice Dictation Cleanup Workflow

Talking through an idea aloud preserves cadence and real phrasing better than prompting a cold draft. When cleaning a user's spoken transcript:

- **Keep**: their actual word choices, idioms, contractions, blunt judgments, and rhythm.
- **Cut**: verbal fillers (*um, like, you know, 那个, 就是说*), false starts, and repeated loops where they circled back to re-say the same sentence.
- **Reorganize**: if they found the real point in minute 4 of the recording, move that point to the opening paragraph.
- **Do NOT**: translate their casual voice into formal essay prose, swap plain verbs for corporate nouns, or add a tidy intro/conclusion they never said.

---

## 3. Diagnostic Tests for Editing & Review

Run these five tests in order when editing or critiquing a draft:

### Test A — The Copy-Paste Fluff Test
Read each paragraph and ask: *"Could this paragraph be pasted unchanged into someone else's post on the same topic?"*
- **Pass**: contains a concrete claim, measured figure, trade-off, named example, or genuine change of mind.
- **Fail**: generic context, textbook definitions, universal platitudes. Action: **delete** or replace with the author's concrete evidence.
- If the whole draft fails, tell the user plainly: *"This is a content gap, not a prose problem—here are the 3 specifics needed to make it worth publishing."*

### Test B — The Logic-Connector Test
Spot consecutive short declarative sentences (especially common in GPT/Codex drafts and punchy Claude drafts):
- Draft: *"The benchmark is saturated. The model still fails in production."*
- Wedge `because`, `although`, or `so` between them.
- If **none** fits without inventing a relationship, the two sentences are masquerading as an argument.
- Fixed: *"Although the benchmark is saturated, the model still fails in production—so the score no longer tracks what ships."*

### Test C — Paragraph-to-Paragraph Pull
Cover the next paragraph and check if the current paragraph makes you expect what comes next (either answering the question just raised or setting up the next move).
- Remove all H2/H3 headings temporarily. If the text collapses into disconnected bullets, you have a list disguised as an essay. Rewrite transitions or honestly format it as a short reference list.

### Test D — Rewriting vs. Smoothing
Good rewriting is structural surgery:
- Move paragraph 3 to paragraph 1 if paragraph 1–2 were just warm-up.
- Cut the cleverest paragraph if it does not serve the single claim.
- Find the real sentence buried inside a wordy paragraph and delete the scaffolding around it.

Bad rewriting ("smoothing") sands down every rough, funny, or vivid line until the piece is grammatically spotless and dead. After cutting fluff, verify that at least one concrete picture, sharp phrasing, or lived detail survived.

### Test E — Opening & Ending Audit
- **Good openings**: startling fact, concrete scene, exact number, provocative claim, direct question.
- **Bad openings (cut)**: topic definition (*"Caching is a technique for..."*), intent statement (*"In this post I will explore..."*), era framing (*"In 2026, AI is changing everything..."*).
- **Good endings**: return to one concrete detail from the piece, note what still holds, and stop—even if it feels slightly abrupt.
- **Bad endings (cut)**: laundry list of *"things to watch out for"*, forced quotable aphorism, vague optimism (*"The future belongs to..."*), assistant follow-up offers.

---

## 4. Using AI Detectors (e.g., Pangram) Properly

Treat detectors like Pangram as a **diagnostic signal, not a score-gaming target**:
- Do not swap synonyms or inject fake typos to trick a classifier.
- When a paragraph flags as AI-written, check *why*: usually it has drifted into generic summary, predictable transitions, or balanced filler with no specific perspective.
- Fix the cause by replacing the flagged stretch with concrete details, real numbers, or your actual judgment—or rewrite that stretch in your own words from scratch (often faster than de-AI-ing a generated draft).

---

## 5. Review Mode Output Format

When the user asks for a critique/review rather than a rewrite, keep the report crisp and actionable:
1. **Verdict (2 sentences)**: Does it have one clear claim and a real human perspective, or is it mostly fluff?
2. **Model tells detected**: Exact quoted lines + which pattern they trigger.
3. **Copy-paste fluff list**: Paragraph numbers that can be cut or need author-only proof.
4. **Top 3 structural moves**: Concrete edits (e.g., *"Cut paragraphs 1–2; open on paragraph 3's latency number"*).
