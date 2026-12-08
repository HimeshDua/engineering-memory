# How to write a plan

Read this before you write a plan, a design doc or a card body for work an agent will build. It applies to every repo, and to Claude and Codex alike. It wins over a planning skill's default template, such as writing-plans with its numbered steps. A repo's own card format still decides where the plan is saved.

## Why this shape

A plan that lists steps ("edit file A, add function B, then run C") makes the builder's choices in advance. It often makes them wrong, before anyone has read the code closely. The builder follows the steps instead of thinking, and the code gets worse. A plan with no checks fails the other way: the builder stops early.

So a plan holds what the builder cannot work out alone: the goal, the reason, the facts, the decisions, the rules that must hold, and how we will know it worked. The builder decides how to build it and in what order.

## The sections

1. **Goal.** One or two sentences. The outcome for the user, not the work.
2. **Why.** The reason, and why now. Give evidence: a complaint, a number, a failure.
3. **Context.** How it works today, with file paths and line numbers to read first. Define each term in one line.
4. **Problems.** Numbered. Each one has its evidence, either measured (say how) or read in code (give the path).
5. **Proposed idea.** The target design. Name the units, the data shape and the invariants. A short illustrative YAML or type sketch is fine. Function bodies are not.
6. **Flow.** One concrete example moving through the target design, from the user's action to the result. Include one failure case.
7. **Decisions and rejected options.** What we chose, what we turned down, and why. This stops the builder from reopening settled choices.
8. **Must hold, and out of scope.** Rules and earlier decisions that must not break. What this work does not include.
9. **Done means.** Observable checks that prove the work: tests that pin behavior, eval numbers, a check on the live system. Not steps.
10. **Open questions.** Only the ones the owner must answer. Give each one your recommended answer.

## Rules

- No step lists, no file-by-file edit lists, no order of work, and no code bodies. Data shapes and examples are fine.
- Every claim has evidence or a label: measured, read in code, or guess.
- Before you write, test the premise when a quick check can settle it, such as running an eval or reading the code path. Problem 1 is often a premise that turned out false.
- Keep it to about two pages. If it grows longer, it is probably two plans.
- Use plain words and short sentences (ASD-STE100 style).
- Example: the Marzigo "Skills and rules" plan of 2026-12-08, saved in that repo at `.tmp/plans/`.
