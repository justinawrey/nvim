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

## Coding Style

- Do not overengineer. Solve the problem asked, not the imagined future one.
- No defensive programming or unnecessary invariant checking. Trust inputs
  unless the task is explicitly about validation.
- Write the simplest possible solution to the question at hand.
- Favor early returns over continuous nesting when possible.
- Favor easy to understand, "stupid simple" code over fancy abstractions or
  clever one-liners.
- Inline code used at only one call site instead of extracting it into a one-use
  function, even when this makes the calling function long.
- Assign awaited results to named local variables before accessing or comparing
  them; do not parenthesize awaited expressions merely to save a line.
- When applicable, always follow existing patterns in the codebase rather than inventing new solutions.
