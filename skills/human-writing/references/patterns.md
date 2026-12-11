# Patterns

Reference for [`SKILL.md`](../SKILL.md).

## What makes prose human

- **Specificity and grounding.** Concrete numbers, real names, mechanisms, time, and place beat abstract claims. Show what happened instead of telling the reader what to think.
- **Portability test.** If a sentence could move unchanged to another person, company, or product, cut it or ground it in a fact specific to this subject.
- **Human subjects and active voice.** Name who acts or address the reader (`you` or `você`). Avoid false agency where inanimate nouns perform human verbs ("the decision emerges", "the complaint becomes a fix").
- **Natural rhythm and connective syntax.** Mix short and long sentences, vary paragraph endings, and connect related thoughts with causation, contrast, or subordinate clauses instead of stacking short blunt declarations (parataxis).
- **Honest voice and restraint.** Keep genuine opinions, uncertainty, friction, humor, and asides. Never invent anecdotes, stats, or quotes (honest vagueness beats fake specificity), and pick a side when evidence is solid instead of hedging back and forth.

## Context calibration

Match grammatical person, tone, and structure to the reader and medium instead of forcing one house style everywhere.

| Context | Grammatical person | Tone and structure |
| --- | --- | --- |
| Chat, DM, or comment | `I` / `you` (`eu` / `você`) | Direct, brief, informal; keep contractions, fragments, and natural emphasis. |
| Email or status update | `I` / `we` / `you` (`eu` / `nós` / `você`) | Lead with the point or ask; keep shared background short; plain punctuation. |
| Blog, essay, or social post | `I` / `you` (`eu` / `você`) | Keep personal voice, opinions, and varied pacing; drop empty intros and mic-drop closers. |
| Web, landing, or UX copy | `you` / `we` (`você` / `nós`) | Concrete benefits and clear actions; replace hype adjectives with what the product actually does. |
| Formal report or analysis | `we` or named subject | Plain, direct, and active where possible; skip contractions in legal or compliance text; keep real caveats. |

## Structural tells to cut

### Always remove (hard guardrails)

Act on a single sighting unless [When not to act](#when-not-to-act) applies.

1. **Binary contrasts.** `not X, but Y`, `not just X, but Y`, `the question isn't X, it's Y`, contrasts split across two sentences, or clipped negative tails (`..., no guessing`). State Y directly unless the negative half corrects a real misconception the reader holds. Example: `The question isn't the model. It's the eval.` becomes `The eval matters more than the model.`
2. **Negative listing.** `Not a X. Not a Y. A Z.` or `It wasn't X. It wasn't Y. It was Z.` State Z directly.
3. **One-line closers, fake-profound kickers, and dramatic fragments.** Standalone summary lines (`Let that sink in`, `That's the real win`, `Read that again`), stacked fragments (`No aesthetic prior. No nostalgia.`), or cute aphorisms at the end of a piece. Delete fake-profound kickers instead of rewriting them into prettier metaphors, and end on the last concrete fact or takeaway.
4. **Deep-sounding sayings.** `at its core`, `the real question is`, `X is the Y of Z`, `X becomes a trap`. Replace the aphorism with the concrete claim.
5. **Staged run-ups and faux-insight setups.** `Let's dive in`, `Here's the thing`, `What most people get wrong`, `The part everyone misses`, `the hard part is`. Cut the stage-setting and state the point.
6. **Colon reveals.** A noun phrase, a colon, then a dramatic lowercase reveal (`The best part: it learns`). Rewrite as a plain sentence; keep colons for lists, labels, and quotes.
7. **Arguing with no one.** `This isn't about...`, `A tempting approach would be...`, `Don't get me wrong`. Cut the strawman and state the real point.
8. **Interpretive metadiscourse and meta-commentary.** `That last part matters more than it sounds`, `As you can see`, `In this section we'll...`, `Plot twist:`. Cut lines that tell the reader how to feel or narrate the document's structure.
9. **Chatbot residue and knowledge-limit disclaimers.** `Certainly!`, `I hope this helps`, `based on available information`, `likely grew up`. Remove wrappers and state clearly what the source does not cover.
10. **Heading repeated in first sentence and writing about the document.** A one-line restatement right under a heading, or `the table below compares` / `generated from`. Cut the meta-line and start with the substance.
11. **Hollow trailing `-ing` / gerund phrases.** `..., highlighting`, `..., underscoring`, `..., reflecting`, `..., ensuring` bolted onto a fact without adding real information. Cut the tail or write a concrete clause showing the real mechanism. Example: `The launch adds file search, highlighting the team's commitment to better workflows.` becomes `The launch adds file search so users can find old drafts inside the editor.`
12. **Default prose dashes.** Prose em dashes (`—`), en dashes (`–`), and spaced double hyphens (` -- `) let the writer skip choosing how clauses relate. Keep zero in prose unless `voice` uses them; replace with a period, comma, colon, or parentheses. Leave dashes inside code, commands, paths, and URLs unchanged.

### Use judgment in context

Act when these appear in clusters, create robotic rhythm, or replace concrete meaning.

1. **Parataxis and metronomic rhythm.** Three or more same-length sentences in a row, stacked short declarations, identical paragraph templates, or repeated sentence openings. Merge or subordinate clauses to vary pace.
2. **Forced triads.** Grouping everything in threes (`innovation, inspiration, and insights` or three parallel examples). Use one, two, or four items unless the subject genuinely has three distinct items.
3. **False agency and passive voice.** Inanimate nouns doing human verbs (`a complaint becomes a fix`, `the market rewards`) or hidden actors (`mistakes were made`). Name the person or team who acted when the actor matters.
4. **Narrator-from-a-distance.** Disembodied lecture voice (`Nobody designed this`, `People tend to...`). Put the reader in the scene or name the specific actor.
5. **Stacked qualifiers and hedging seesaws.** `could potentially possibly`, `might arguably`, or equal-weight back-and-forth hedging. Keep only uncertainty supported by the source.
6. **Inflated significance and summary-recap endings.** `marks a pivotal moment`, `stands as a testament`, stock `Challenges and Future Outlook` sections, or `In conclusion` / `Overall` paragraphs that restate the piece. State the fact and end on the last concrete point.
7. **Sales and promotional language.** `nestled`, `breathtaking`, `rich heritage`, `game-changing`, `seamless`. State what the thing is and does.
8. **Vague declaratives, lazy extremes, and vague association.** `The reasons are structural`, sweeping `always`/`every`/`nobody`, or `associated with` / `linked to` hiding the actual relationship. Name the exact mechanism or cause.
9. **Borrowed authority and source over-attribution.** `experts argue`, `industry reports suggest`, prestige outlet lists, or `records identify X as...`. Name the real source and what it claimed, or cut the unsupported line.
10. **Fake-strong verbs, synonym cycling, and abstract metaphor nouns.** Replace `serves as`/`boasts`/`features` with `is`/`has` when simpler, repeat the clear noun instead of rotating synonyms (`the agent... the assistant... the tool`), and prefer concrete words over abstract metaphor nouns (`substrate`, `wedge`, `vector`, `nexus`, `flywheel`, `north star`, `scaffolding`, `paradigm`, `landscape`, `tapestry`).
11. **Formatting by rule.** Bold sprinkled mid-sentence, bold-label lists that restate the line (`**Performance:** Performance improved...`), Title Case headings, emoji bullets, markdown syntax in plain-text emails/DMs, and curly quotes where straight quotes belong.
12. **Wrong reader.** Re-explaining shared context in a reply and burying the decision at the end. Lead with the decision and keep only the fact the reader lacks.

## When not to act

- **Literal and natural uses.** Never bend a sentence into an awkward phrasing just to avoid a flagged word when it carries its literal meaning.
- **Protected text.** Leave watched phrases alone inside quotations, titles, proper names, or passages discussing the phrase itself.
- **Informal human register.** Leave lowercase, abbreviations, fragments, and strong emotion in chats, comments, or rants alone unless two or more unrelated tells or chatbot residue appear.
- **Sample override.** When `voice` intentionally uses a pattern (such as dashes or repeated openings), match the sample's rate.
- **Human voice markers.** Keep odd specific details, mixed feelings, dated or subculture references, real parenthetical asides, self-corrections, and honest first-person choices.
