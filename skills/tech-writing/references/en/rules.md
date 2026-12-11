# English rules

Rules for technical text in English. They adapt ASD-STE100 Issue 9 to software work. This file holds only what is specific to English. The shared rules are in [`../general.md`](../general.md). Word replacements are in [`substitutions.md`](substitutions.md).

## Contents

- [Strict mode](#strict-mode)
- [Verbs](#verbs)
- [Sentences and articles](#sentences-and-articles)
- [Words](#words)
- [Punctuation](#punctuation)
- [Checklist](#checklist)

## Strict mode

In strict mode, every word must be a declared technical noun or verb, or an approved word of the official dictionary (Part 2). An approved word must have its approved part of speech and meaning. Check words against `dictionary`, the user's copy of the standard. If no copy is available, say this in the deliverable: the check used known rulings only, and full compliance needs the official dictionary. Do not reproduce the dictionary.

## Verbs

- Use only these forms: infinitive, imperative, simple present, simple past, simple future (`will`), and past participle as an adjective ("the installed package").
- Do not use continuous or perfect tenses. Write "The server processes the request", not "The server is processing the request". Write "The job failed", not "The job has failed".
- The two modal verbs are `can` (possibility or ability) and `must` (obligation). The replacements for other modals are in [Modals and hedges](substitutions.md#modals-and-hedges).
- Use an `-ing` form only as a technical noun or inside one ("the logging level", "the opening"). Do not use it as a verb: write "When you start the service, the log shows the port", not "Starting the service, the log shows the port".
- The passive form is "be" + past participle ("The file is deleted by the job"). Use it only as [Verbs](../general.md#verbs) allows.
- Replace a phrasal verb with a single verb when one exists: "find out" becomes "find", "carry out" becomes "do", "look into" becomes "examine". Keep a phrasal verb that is the established technical term ("log in", "set up" in a product name).

## Sentences and articles

- Keep the articles (`the`, `a`, `an`) and demonstratives (`this`, `these`) before nouns. Exception: a noun with an identifier ("open port 8080").
- Use correct articles, not only present ones. An uncountable noun takes no `a` or `an`: "high CPU use", not "a high CPU use". A generic class takes no `the`: "Application errors increase", not "The errors of the application increase".
- Choose one grammar for mass nouns such as `data` ("this data is" or "these data are") and use it in the whole text.
- Match contractions to the mode and document type (inferred from the text or prompt). In strict mode and in formal documents (specifications, safety manuals, compliance docs, formal reports), do not use contractions: write "do not", "it is", "cannot". In pragmatic mode for conversational technical documents (READMEs, developer guides, pull request descriptions, review comments), allow natural contractions ("don't", "it's", "can't") and use them consistently across the text.
- After a negative verb of showing, `that` asserts the content: "The metrics do not show that the app works" says the app works. Restructure: "The metrics do not show the state of the app."
- Do not turn legal noun groups of two or three words ("database query time") into `of` chains ("the time of the queries of the database"). Use a preposition only for a group of four or more nouns: "the shock absorber assembly of the main landing gear".
- Place "only" and "not" directly next to the word they modify, and pair "this" with a noun ("this error") instead of pointing at a whole clause.

## Words

- Use American English spelling (Merriam-Webster) unless the project uses another standard: color, center, organize, license (verb and noun).
- Use one part of speech for each word. Do not turn a noun into a verb ("torque the bolt", "action the ticket"). Do not turn a technical verb into a noun when the verb works ("do the install" becomes "install").
- A past participle used as an adjective follows its base verb. If you replace the base verb, replace the participle too: "the required parts" becomes "the necessary parts" when `require` is not allowed.
- Use the plain word from [`substitutions.md`](substitutions.md) when one exists, and check that the meaning is the same.

## Punctuation

- Use hyphens to join words that act as one modifier before a noun ("a read-only file"). Drop the hyphen after the noun ("the file is read only").

## Checklist

- [ ] Only the allowed verb forms. No continuous or perfect tenses.
- [ ] No `-ing` form used as a verb.
- [ ] Articles present and correct. One grammar for mass nouns.
- [ ] Contractions match the mode and document type.
- [ ] No noun used as a verb.
- [ ] American English spelling, unless the project says otherwise.
- [ ] Each replaced word keeps the source meaning ([traps](substitutions.md#meaning-traps)).
- [ ] Strict mode only: each word checked against the official dictionary, or the disclaimer is in the deliverable.
