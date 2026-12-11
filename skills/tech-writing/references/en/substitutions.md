# English substitutions

Plain replacements for words and phrases that make English technical text longer or less clear. A replacement must keep the meaning of the sentence. If a word-for-word replacement changes the meaning, change the structure of the sentence instead. This list is skill guidance. It is not the ASD-STE100 dictionary.

## Contents

- [Wordy phrases](#wordy-phrases)
- [Weak verb with a noun](#weak-verb-with-a-noun)
- [Modals and hedges](#modals-and-hedges)
- [Meaning traps](#meaning-traps)
- [AI filler](#ai-filler)

## Wordy phrases

| Avoid | Use |
| --- | --- |
| in order to, so as to | to |
| due to the fact that, owing to | because |
| in the event that | if |
| prior to | before |
| subsequent to, following (as a preposition) | after |
| at this point in time | now |
| a number of, a variety of | the number when the source gives it, or "more than one" |
| is able to, has the ability to | can |
| it is necessary that you, you are required to | you must, or the imperative |
| with regard to, in relation to, in terms of | about, for |
| for the purpose of | to, for |
| in the process of | remove the phrase, use the verb |
| utilize, leverage, make use of | use |
| commence, initiate | start |
| terminate | stop, end |
| facilitate | help, let, make possible (check which one) |
| ensure, verify (when you mean confirm) | make sure that |
| approximately (in a procedure) | the value with its tolerance ("5 ±0.5 s") when the source gives the tolerance. If not, keep the word. |
| via | through, with, by |
| obtain | get |
| additional | more, other |
| sufficient | enough |
| numerous, multiple, several | the number when the source gives it, or "more than one" |
| prerequisite (as an adjective) | necessary |
| simply, easy, quickly, please (in a procedure) | remove |
| e.g., i.e., etc., and/or, file(s) | for example, that is, name the items or remove, or, files |

## Weak verb with a noun

| Avoid | Use |
| --- | --- |
| perform an installation of | install |
| carry out a check of, do a verification of | examine, test, make sure that (check which one) |
| make a decision | decide |
| provide a description of | describe |
| give an indication of | show |
| have a dependency on | depend on |
| conduct an analysis of | analyze |
| perform a restart | restart |

## Modals and hedges

| Avoid | Use |
| --- | --- |
| may, might, could (possibility) | can, or state the condition |
| should, shall, ought to (obligation) | must, or the imperative |
| should (expectation: "the page should load") | state the result: "the page loads", or the condition |
| would | simple present, or can |
| will be able to | can |
| could potentially, might possibly | can |
| perhaps, possibly, probably | state the fact or the condition |

## Meaning traps

These pairs look close and change the meaning. Do not replace the left word with the right word.

| Source word | Wrong replacement | Why |
| --- | --- | --- |
| lose, delete, corrupt (data) | decrease | A decrease is a change in quantity. A loss is a disappearance. |
| fail, break | stop | A stop can be intentional. A failure is not. |
| monitor, detect | find | Finding is one event. Monitoring is continuous. |
| migrate, convert, update | change | The source names a specific operation. |
| test, validate | make sure that | Use "make sure that" only for a confirmation, not for a formal test. |
| let, enable | help | "Help" means partial assistance. "Let" means capability. |
| whether | that | After a negative verb, "that" asserts the content. |
| scale (the platform) | increase | "Increase" needs an object. Write what increases. |
| in case (as a precaution) | if | "Back up the data in case the migration fails" is a precaution. "If" makes it a condition. |

## AI filler

English punctuation, words, and phrases for the patterns in [Human pass](../general.md#human-pass). Remove every match during the final scan, then state the fact directly.

| Avoid | Action |
| --- | --- |
| em dash (`—`), en dash (`–`), or ` -- ` in prose | Replace with a period, a comma, a colon, or parentheses. Keep dashes only inside code, commands, paths, and URLs. |
| readiness (abstract noun outside operational readiness or health probes) | Name the concrete state or behavior (availability, loading, rendering, health check, or "ready"). |
| ..., ensuring X / ..., enabling Y / ..., allowing Z / ..., fostering W (trailing `-ing` tails) | Cut the empty tail or write a direct second sentence with a finite verb. |
| Certainly!, Of course!, Great question! | Remove. Start with the answer. |
| I hope this helps, Let me know if, Feel free to | Remove. |
| It is important to note that, It is worth mentioning that, Note that (in prose) | Remove the phrase. Keep the fact. |
| Let's dive in, Let's explore, Here's what you need to know | Remove. Start with the first fact. |
| In summary, In conclusion, Overall (as a closer) | Remove the closer. End on the last fact or step. |
| crucial, pivotal, seamless, robust (figurative), delve, showcase, landscape (abstract), backbone, pillar | Use the plain word or the measurable fact. |
| streamline, empower, enhance, unlock, comprehensive, holistic, key (vague adjective), at scale (without numbers), efficiently (vague), end-to-end (vague), under the hood, out of the box, tailored | Apply the empty-claim test: cut it, or state the concrete scope, mechanism, or measurable effect. |
| mitigate (outside formal risk management), address (vague verb), encompasses, aligns with | reduce or prevent; fix or handle; includes or covers; matches. |
| The following steps explain, Below is an example of, This command runs (when obvious) | Remove the filler lead-in or obvious narration. |
| serves as, stands as, boasts, features (as "has") | is, has |
| the real question is, at its core, what really matters, X becomes a trap | Replace with the concrete claim. |
| This isn't mainly about, To be clear, A tempting approach would be, You might think... but | Cut the strawman. State the real point. |
| associated with, linked to, connected to (when hiding the mechanism) | Name the exact relationship. |
| experts recommend, industry best practices (with no source) | Name the source or state the technical reason. |
| based on available information, not widely documented, likely uses | State what the source does not give, or cut the sentence. |
