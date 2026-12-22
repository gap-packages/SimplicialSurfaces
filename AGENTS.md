# AGENTS.md

A GAP package. Source lives in `gap/`, grouped by topic. Each topic has a `.gd`
that declares and documents the operations and a `.gi` that implements them.

These rules apply to every agent working in this repository, including
subagents spawned for part of a task.

## Tests

Full suite — the unit tests, then the doctests extracted from the manual:

    gap -q --quitonbreak tst/testall.g

A single unit test. `unit_tests/test_main.g` is already read when the package
loads; reading it again aborts with `variable 'SIMPLICIAL_TestAll' must be
unbound`, so call the function directly:

    gap -q -b -c 'LoadPackage("SimplicialSurfaces");; __SIMPLICIAL_Test_SplitEdge();; QUIT;'

Before running a `tst/*.tst` file by hand, set `SIMPLICIAL_COLOURS_ON := false;`.
The package colours vertices, edges and faces with ANSI escapes, so otherwise
every line of output is reported as a diff. `tst/testall.g` already does this.

## Generated files

`tst/*.tst` and `doc/chap*` are generated from the `#!` comments in `gap/` and
are gitignored. Regenerate them after editing documentation and after switching
branches:

    gap makedoc.g

Do not commit them. The output in an `@BeginExampleSession` block becomes a
doctest and has to match exactly; an `@BeginLogSession` block is not run.

Stale generated files are the most common false alarm in this repository. A
test suite run against `tst/*.tst` left over from another branch fails in
dozens of places while the code is fine. Regenerate before believing a failure.

## Adding an operation

Declare and document it in the `.gd`, implement it in the `.gi`. Add an `NC`
variant if the operation validates its arguments, and keep the
`if SIMPLICIAL_ENABLE_SURFACE_REDISPATCH then RedispatchOnCondition(...); fi;`
block that follows the neighbouring `InstallMethod` calls.

## Adding a test

Write `__SIMPLICIAL_Test_<Name>` in a `unit_tests/Test_*.g` file and call it
from `unit_tests/test_main.g` — nothing is discovered automatically. Assert with
`SIMPLICIAL_TestAssert`.

Pick examples whose symmetries do not hide what the test is checking. A surface
with a mirror symmetry can make two different arguments produce isomorphic
results and let a bug through.

## Commits

Subject line in the imperative, no prefix tag, under about 70 characters. The
squash merge appends the pull request number.

The body says what was wrong and what changed, wrapped at 72 characters. Close
issues with a `Fixes #394` trailer. Credit AI assistance with a trailer naming
the model:

    Co-authored-by: Claude Opus 5 <noreply@anthropic.com>

## Branches and pull requests

Never push to `master`. Work on a branch named `<user>/<topic>` and open a pull
request. Wait for CI and for a review before merging.

Add an entry under `## Unreleased` in `CHANGES.md`.

Open the body with a summary of two or three sentences: what the change is and
whether anything needs deciding. A reviewer who reads only that much should
know whether the pull request concerns them.

Below a `---`, explain it for the reader who wants the detail — what was wrong,
what the change does, and the reasoning behind any choice that is not obvious
from the diff. Use headings, and put anything that needs a maintainer's
decision under a final `## Open questions`. State measurements rather than
impressions.

The first reviewer sees the title and the body and nothing else, so a body that
has drifted from the diff is itself a finding.

## Review

When a pull request is ready, have it reviewed by an agent that did not work on
it — run the `pr-review` agent. Give it the title, body and branch name and
nothing else: no summary of the work and no reasoning. A reviewer that sees only
what a human reviewer sees will catch a description that no longer matches the
diff.

Review in at most two rounds. The first reviewer starts without context. The
second one sees the first round's findings and what was done about each, and
checks only those and the changes made since; it does not open new lines of
criticism. Record declined findings and the reason, so the second round does not
raise them again.

If the two rounds disagree, ask a maintainer rather than running a third. If the
first round finds the approach wrong rather than the code, that is a re-plan and
not a review round: fix the design, then start again from the first round.

## Style

Indentation is inconsistent across the package; follow the file you are editing.
Use four spaces in new files.
