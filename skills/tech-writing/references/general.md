# General rules

Rules for all technical text, in every language. The language folder adds rules for grammar, word choice, and spelling. When a language rule and a general rule conflict, the language rule wins for that language. Sources: ASD-STE100 Issue 9 (Part 1) and the Portuguese adaptation PTS.

## Contents

- [Modes](#modes)
- [Meaning first](#meaning-first)
- [Text types](#text-types)
- [Sentences](#sentences)
- [Labels](#labels)
- [Paragraphs](#paragraphs)
- [Verbs](#verbs)
- [Words and terms](#words-and-terms)
- [Punctuation and word count](#punctuation-and-word-count)
- [Safety notices](#safety-notices)
- [Human pass](#human-pass)
- [Checklist](#checklist)

## Modes

- Pragmatic mode is the default. It accepts the common technical terms of the field (commit, branch, deploy, endpoint, payload, token, cache, cluster, pipeline) and applies all the grammar and structure rules.
- Strict mode applies only when the user asks for compliance with ASD-STE100 or with a controlled vocabulary. The language folder says what strict mode adds for that language.

## Meaning first

A rewrite changes the form, never the content.

- Keep every fact, condition, number, and qualifier. A deleted `can` or `must` changes the claim: a possible result becomes a certain result.
- Keep the object of every transitive verb. "This lets the platform scale" must not become "This helps the platform to increase". Increase what?
- Do not invent an agent, a number, a cause, or an obligation. "Backups should be made often" must not become "The teams must make backups often", because the source names no team. Use the imperative instead: "Make backups often."
- Meet a word limit by splitting the sentence. Ask which proposition needs its own sentence, not which words can go.
- Before you replace a word, compare the meaning of the source word in context with the meaning of the new word. If the meanings differ, do not replace. A decrease is not a loss. A stop is not a failure. A find is not a monitor.

When no simple word carries the meaning, use these moves in this order:

1. Change the structure of the sentence.
2. Use a short verb phrase ("make sure that", "get access to", "find the cause of").
3. Use the technical term from the project glossary, and use it everywhere.
4. Keep the accurate word and put it on the flag list with the reason.

When a style rule makes a sentence worse, fix the sentence another way or keep the clearer sentence and put it on the flag list with the reason.

## Text types

| | Procedure | Description |
| --- | --- | --- |
| Purpose | Tells the reader what to do | Says what a thing is, does, or why |
| Maximum sentence length | 20 words | 25 words |
| Unit | One instruction in each sentence | One topic in each paragraph |

Keep the two types in separate passages. A passage that needs an invented agent in every sentence is a procedure in disguise: write it in the imperative.

## Sentences

- Write short, clear sentences. Count the words with the rules in [Punctuation and word count](#punctuation-and-word-count).
- Write one instruction in each sentence. Two actions can share a sentence only when they occur at the same time: "Hold the key and turn the knob."
- Write one topic in each sentence.
- When the reader must know a condition first, put the condition first and add a comma: "If the build fails, read the log." When a passage covers a common path and edge cases, state the common case first.
- Keep all the words: subject, verb, articles, and conjunctions. Do not write in telegraph style ("Config updated, restart needed").
- Use connecting words to show how sentences relate ("then", "but", "as a result", "because").
- If a pronoun can refer to more than one noun, write the noun again. Never use a standalone demonstrative or relative pronoun ("this", "which", "isso", "o que") to point at a whole clause. Pair it with a noun ("this error", "essa falha") or restate the subject.
- Use a vertical list for complex text: numbered lists only for required sequences, bullets for everything else. Introduce a list with a complete sentence and keep parallel grammatical form across list items. In a list of commands with "do not", write "do not" in each item.
- Keep restricting words ("only", "not", "somente", "apenas", "não") right next to the word they modify ("reads only the cache", not "only reads the cache").
- Make the scope of "and" or "or" ("e" or "ou") clear, and repeat the article in a series when it prevents a misread.
- Write link text that says where the link goes. Do not write "click here", "clique aqui", or "this link".

## Labels

A label is a heading, a table cell, or a list item of three words or fewer that is not a sentence ("Requirements", "Default value", "Yes"). The sentence rules do not apply to a label. The word rules and the spelling rules apply.

## Paragraphs

- Give information gradually. Each sentence adds one new item to what the reader already has.
- Write one topic in each paragraph. Put the topic sentence first.
- Write a maximum of six sentences in each paragraph.
- Repeat a key word from the previous sentence when the link between sentences would otherwise be unclear. Avoid mechanical echo chains where the same noun repeats across three or more sentences in a row.

## Verbs

- Use the active voice. In a procedure, use the imperative. In a description, use the passive voice only when the agent is unknown. The language folder names the passive forms of the language.
- Use a verb for an action, not a noun with a weak verb. Write "configure the proxy", not "perform the configuration of the proxy".
- Use simple tenses: present, past, and future. Do not use continuous or compound tenses.
- Use one modal verb for possibility and one for obligation. The language folder names them. For a language without a folder, choose the two most common modal verbs for possibility and obligation, and use only those two.
- Do not use verbs that guess or hedge without a reason ("might possibly", "could perhaps"). State the condition: "If the cache is empty, the request takes 2 s."

## Words and terms

- Use each word with one meaning in the whole text.
- Use one name for one item throughout the text. "Service", "app", and "system" for the same item confuse the reader.
- Use the technical names from the project, the code, and its UI, and keep the exact spelling and case of identifiers. Write the real symbol, file, flag, or command name ("--dry-run") instead of a descriptive synonym ("the preview flag"), and define an unfamiliar named term or pattern on first use.
- Do not turn a technical noun into a verb.
- Do not join more than three nouns in a noun group. Three is a ceiling, not a target: keep clear groups of two or three words.
- Do not use vague quantifiers ("many", "several", "some", "various"). If the source gives the number, write the number. If the count changes by design, write "more than one". If the source gives no number, keep the word and put it on the flag list.
- Do not use words that need a judgment ("appropriate", "relevant", "normal", "regular", "important"). If the source gives a measurable condition, write it: "every 24 h", "if the value is more than 500 ms". If the source gives no condition, keep the word and put it on the flag list.
- Do not tell the reader to judge ("use your judgment", "it depends"). Give the decision rule: "If X, do Y."
- Do not use slang, jargon, idioms, or metaphors as technical terms.
- Do not use condescending words or politeness filler in procedures ("simply", "easy", "quickly", "please", or in Portuguese "simplesmente", "facilmente", "rapidamente", "basta", "por favor").

## Punctuation and word count

- Do not use the semicolon. Write two sentences.
- Do not use em dashes (`—`), en dashes (`–`), or spaced double hyphens (` -- `) in prose. Use a period, a comma, a colon, or parentheses instead. Keep dashes only inside code, commands, paths, and URLs.
- Do not use ambiguous slashes ("and/or", "e/ou"), optional-plural suffixes ("file(s)", "arquivo(s)"), "etc.", or Latin abbreviations ("e.g.", "i.e.", "vs.") in prose. Write explicit forms instead ("or", plain plural, "for example", "that is", "por exemplo", "isto é").
- You can use parentheses for references, item numbers, abbreviations, and short explanations.
- Count each of these items as one word:
  - a number, or a number with its unit
  - an abbreviation or an identifier
  - quoted text or inline code
  - a heading or a UI label
- A hyphenated word counts as one word.
- Text in parentheses counts as one word in its sentence.
- In a vertical list, a colon ends a sentence for the count. Each list item is a new sentence.

## Safety notices

The language folder gives the notice words of the language.

- WARNING: a risk of injury or death to persons.
- CAUTION: a risk of damage to objects, for example machines, tools, or equipment.
- NOTE: information only. A note does not give an instruction.
- If both risks occur together, use WARNING.
- Start a warning or caution with a clear command or condition. Then give the risk: "CAUTION: Do not turn off the server during the firmware update. The interruption can damage the board."
- A warning or caution follows the sentence limit of a procedure (20 words). A note follows the sentence limit of a description (25 words).
- If the project follows a signal-word standard (for example, ANSI Z535), use the words of that standard.
- If a legal or compliance team controls the notice text, flag your change. Do not change that text silently.

## Human pass

Controlled text turns robotic when every sentence has the same shape or keeps AI writing habits. Consistency applies to the names of things, not to the rhythm of sentences. Read the text aloud as one document and fix these patterns. The language folder lists words and phrases for each pattern in its language.

Rhythm and clarity:

- The same sentence frame, subject, or clause shape repeats across three or more sentences in a row, or a key noun echoes mechanically from sentence to sentence. Keep a pronoun when only one noun can be its referent, start with a condition or action, or merge two short related sentences in a description within the 25-word limit.
- Every sentence in a description has the same length. Vary the length where the meaning allows it, and do not force a uniform staccato pattern.
- Patching flagged words one by one leaves the original AI sentence skeleton intact. If a sentence still sounds artificial after word replacements, rewrite the paragraph around its main point.

Staging instead of stating:

- "Not X but Y" contrasts where nobody claimed X, including split forms ("This does not mean X. It means Y.") and clipped tails ("..., no guessing"). State Y directly. Keep a contrast only when the negative half corrects a real misconception or carries real information.
- One-line closers that repeat the paragraph, dramatic fragments ("No lock-in. No boilerplate."), sentences that restate what an example just showed, and trailing participle/gerund tails on sentences or list items ("..., ensuring safety", "..., enabling scale", "..., garantindo consistência", "..., permitindo escalar"). Cut them unless they add a new fact or consequence, and when they do, state it in a direct sentence with a finite verb.
- Sayings that sound deep ("the real question is", "at its core", "what really matters", "X becomes a trap"). Replace with the concrete claim.
- Staged openers and throat-clearing before the point. State the point.
- Arguing with no one ("This isn't mainly about...", "To be clear", "A tempting approach would be...", "You might think... but..."). Cut the strawman; keep an objection only when the source attributes it or a reader would actually weigh it.
- A heading repeated in a throwaway first sentence (`## Performance` followed by `Speed matters.`). Remove the repeated sentence.

Inflation and borrowed authority:

- Forced groups of three. Keep three items only when the meaning has three distinct parts.
- Inflated words, literal calques, and empty claims, including generic praise openers in READMEs or pull requests ("improves quality and maintainability") and abstract nouns translated literally from English into another language (such as `prontidão` for "readiness", `endereçar` for "address", `alavancar` for "leverage"). Empty-claim test: if removing an adjective or adverb ("seamless", "comprehensive", "efficiently") leaves the technical claim unchanged, cut it; if it hides a measurable fact, state the fact.
- Vague connections ("associated with", "linked to", "connected to") that hide how two things relate. Name the real relationship, or keep the vague wording if the source does not state it.
- Borrowed authority ("experts recommend", "industry best practices") with no named source. Name the source or state the technical reason.
- Long substitutes for "is" and "has". Write "is" or "has".

Formatting by rule:

- Bold labels on every list item, emojis, decorative headings, Title Case on every heading, and horizontal rules (`---`) between every section. Use sentence case for headings, remove decorative formatting, and turn a bold-labeled list into prose when the labels add no information (keep vertical lists for steps or complex items).
- Em dashes (`—`), en dashes (`–`), and spaced double hyphens (` -- `) used anywhere in prose. Always replace them with a period, a comma, a colon, or parentheses. Dashes stay only inside code, commands, paths, and URLs.

Leftovers and wrong reader:

- Chat residue: greetings, praise, offers, and closings. Remove them.
- Knowledge-limit disclaimers and plausible guesses ("based on available information", "not widely documented", "likely uses"). State what the source does not give, or cut the sentence.
- Text about the document ("This section describes", "was added to replace"), empty lead-ins before code, tables, or lists ("The following example shows:", "Below are the steps:"), and obvious narration right after a self-explanatory command or code snippet. Write about the subject and let headings and blocks speak for themselves.
- Re-explaining background the reader already has. In replies, pull request descriptions, and status updates where context is shared, lead with the decision or answer and keep only the facts needed to act. Keep a pull request description short enough to read in under a minute: link logs, SHA lists, and long metric tables instead of pasting them.

After the pass, run a literal scan over the full draft for the tells that survive a rewrite most often: prose dashes (`—`, `–`, ` -- `), AI-filler words and calques (`prontidão` / abstract `readiness`, `robusto` / `robust`, `crucial`, `orquestrar`, `alavancar` / `leverage`), trailing gerund/`-ing` tails (`..., garantindo X`, `..., ensuring X`), `Not X but Y` contrasts, one-line closers, forced triads, and decorative bold labels.

## Checklist

Meaning:

- [ ] Every qualifier and every verb object is kept.
- [ ] No number or condition that the source does not give.
- [ ] Each word kept against a rule is on the flag list with the reason.

Structure:

- [ ] Each passage has one text type.
- [ ] Procedure sentences have 20 words or fewer. Description sentences have 25 words or fewer.
- [ ] Each procedure sentence has one instruction, in the imperative.
- [ ] Conditions come before commands.
- [ ] Each paragraph has one topic, the topic sentence first, and six sentences or fewer.
- [ ] Complex text is a vertical list.
- [ ] The text has no semicolons.
- [ ] The prose has no em dashes (`—`), en dashes (`–`), or ` -- `.
- [ ] Numbered lists are used only for sequences, link text names its target, and prose has no slashes ("and/or"), "(s)", "etc.", or Latin abbreviations.

Words and verbs:

- [ ] Active voice. Passive only in a description, when the agent is unknown.
- [ ] Only the two modal verbs of the language.
- [ ] One name for each item, the same in the whole text.
- [ ] No technical noun used as a verb.
- [ ] No noun group has more than three nouns.
- [ ] No vague quantifier, judgment word, or judgment instruction remains.
- [ ] Verbs carry the actions. No weak verb with a noun.
- [ ] Each ambiguous pronoun is replaced with its noun.
- [ ] Procedures have no condescending or politeness filler ("simply", "easy", "please", "basta"), and restricting words ("only", "not") sit next to what they modify.

Human pass:

- [ ] Literal scan found zero em dashes (`—`), en dashes (`–`), or ` -- ` outside code, commands, paths, and URLs.
- [ ] No word or phrase from the language AI-filler table (`Vícios de IA` / `AI filler`) or literal calque (such as `prontidão` / abstract `readiness`) remains.
- [ ] No `Not X but Y` contrast, trailing gerund/`-ing` tail (`..., garantindo X` / `..., ensuring X`), one-line closer, or forced triad remains.
- [ ] No decorative bold list labels, emojis, empty lead-ins, or throat-clearing openers remain.
