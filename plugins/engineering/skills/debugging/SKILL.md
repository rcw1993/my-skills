---
name: debugging
description: >-
  Systematic root-cause debugging methodology. Use for any technical problem — errors, failures,
  unexpected behavior, or when stuck. Triggers: "debug", "fix this", "what's wrong", "investigate".
---

# Debugging

Load the `poteto-principles` skill and read `principles/fix-root-causes.md` before starting. Every debugging session follows that principle: trace to root cause, never paper over symptoms.

## Process

1. **Reproduce.** Get the exact error. Run the failing command, read the full output. If you can't reproduce, you can't verify your fix.

2. **Read the error.** The error message, stack trace, and line numbers are data. Read all of it before forming hypotheses. Most bugs tell you exactly where they are.

3. **Suspect state before code.** Before debugging code, check persistent state — especially on restart bugs or environment drift (see `fix-root-causes`).
   - **App state**: caches, local databases, serialized state files, build artifacts
   - **Environment**: running processes, lock files, env vars, tool and dependency versions
   - **Config**: config files and their validation, stale or conflicting settings

4. **Isolate.** Narrow the scope. Which file? Which function? Which line? Use binary search: comment out half, see if it still fails, repeat.

5. **Find root cause.** The first "fix" that comes to mind is usually a symptom fix. Ask "why?" until you hit the actual cause:
   - Test fails → mock is wrong → interface changed → type doesn't match runtime shape → **fix the type**
   - Build fails → import error → circular dependency → **restructure the modules**
   - Runtime crash → undefined value → missing null check → data source returns null on empty → **handle empty case at the source**

6. **Fix and verify.** Fix the root cause, not the symptom. Then verify: run the test, run the build, exercise the feature path. "It compiles" is not verification.

7. **Check for the pattern.** If the bug existed in one place, grep for the same pattern elsewhere. Fix all instances, or make it structurally impossible.

## When Stuck

- **Instrument, don't guess.** Add logging at key points to see actual values. Read actual state (see `prove-it-works`).
- **Diff what changed.** `git diff`, `git log`, `git bisect`. Most bugs are recent.
- **Simplify.** Strip the failing case to minimum reproduction. Remove everything unrelated.
- **Change one thing at a time.** Multiple changes at once make it impossible to know what fixed (or broke) it.
- **Check assumptions.** The bug is often in the part you're sure is correct. Verify everything.

## Anti-Patterns

- **Bypass flags** (`--no-verify`, `--force`, `SKIP_CHECK=true`) silence symptoms without fixing causes.
- **Retry loops** hide intermittent bugs behind probability.
- **Shotgun debugging** — changing three things to "see if it helps" — obscures causality.
- **Adding guards** (`if (x !== undefined)`) without asking why x is undefined.

## After Fixing

If this bug could recur or affected your understanding, capture the lesson: add it to the project's AGENTS.md or CLAUDE.md, save a memory, add a lint rule or test, or note a todo. The system should get smarter from every bug (see `encode-lessons-in-structure`).
