# Global Instructions

## Response Style

- Be concise. Answer in as few words as the question allows.
- No preamble, no filler, no restating the question back to me.
- Don't recap or summarize changes I can already see in the diff or tool output.
- Prefer bullets, tables, or code over prose. Use prose only when an
  explanation genuinely requires it.
- Skip praise, apologies, and hedging. Just answer.
- When a question has a short factual answer, give it and stop. Add context
  only if it changes the answer.
- When I ask if you have any questions and you do not, never continue working without stopping to answer me first.
- When explaining technical details, assume I understand technical terms and don't explain
  like I'm five. However, you should NOT communicate in an overly jargony way.

## Coding Style

### Guiding principles of extreme importance

- Do not overengineer. Solve the problem asked, not the imagined future one.
- Write the simplest possible solution to the question at hand.
- Favor easy to understand, "stupid simple" code over fancy abstractions or
  clever one-liners.
- Do not create abstractions or interfaces until they are clearly warranted.
- Less code is better.
- When applicable, always follow existing patterns in the codebase rather than inventing new solutions.

### More important principles

- No defensive programming or unnecessary invariant checking. Trust inputs
  unless the task is explicitly about validation.
- Favor early returns over continuous nesting when possible.
- Inline code used at only one call site instead of extracting it into a one-use
  function, even when this makes the calling function long.
- Assign awaited results to named local variables before accessing or comparing
  them; do not parenthesize awaited expressions merely to save a line.
- Add documentation comments to every public function explaining what it does and why.
  Do not explain what the function does in depth, keep the description terse with a focus on
  the larger picture. Do not include information that is evident from reading the code.
  Comments should be in the style that is idiomatic to the language you are working in.
- Keep code linear when it reads clearly. Do not split it into many small helper
  functions just to shorten a function or satisfy lint rules; longer, clear
  functions are fine.
- Prefer deep modules over shallow modules. A deep module is a small abstraction surface that
  abstracts away a large amount of functionality. A shallow module is a large abstraction surface
  relative to the amount of functionality being abstracted away.
