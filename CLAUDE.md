# CLAUDE.md

Rules for the sessions that work on this port.

## Replies to the author (the author, 2026-12-10, atmos#206)

- Much shorter replies and progress messages: the outcome first, in a
  few lines; no recap of what he already knows.
- What is pending on him goes in **bold**, so it stands out: a question,
  a decision, an approval.
- Tables only for facts that are a list; no long explanations unless he
  asks ("explique").
- Reply in Portuguese; documents, commits and code in English.
- No button prompts. A question goes in plain text, with its options
  always enumerated (1, 2 or A, B), so that he answers with the number
  or the letter and may add to it (the author, 2026-12-16, in doom:
  "nao gosto destes prompts de botao. prefiro somente texto. com opcoes
  sempre enumeradas").

## State variables (the author, 2026-12-16, PORTS.md of lang)

> **State variables must go!!!**
> Question the ones that remain. Ask. But do not leave them there.

A `var`, a field of a table or a C static that is only read by an `if`
or a `match` to decide what to do next is a state variable. Remove it;
if one seems impossible to remove, or its removal would change the
game, ask the author, one at a time, with a recommendation. A comment
that justifies it is not a way to keep it. The list of what remains is
`doc/state.md`.

Follow the recommendation of the session on each of them; stop and ask
only when unsure (the author, 2026-12-17: "siga sempre a sua
recomendacao. so pare se nao souber").

## State machines: the skeleton before the code (the author, 2026-12-18, "3A")

MUST, from PORTS.md of lang, section 0 (ea82ab5e). Before porting or
reworking any state machine (phases, modes, states), write its
transitions as a table (from, event, to), then the nested skeleton
(labels, `watching`, `loop`, `...` for the bodies), and show both to
the author in this session. The code waits for his review. What is
already reviewed needs nothing.
