# Visual & Content Handoff — Regional Interior Watchdog Trigger Coverage

Date: 2026-12-12

## Scope

Correct the regional-interior validation watchdog trigger and shell behavior on a dedicated QA branch stacked on the existing watchdog branch. No game content, renderer, assets, story, saves, or gameplay rules are changed.

## Findings

The watchdog workflow's `pull_request.branches` filter was set to the Redwater feature branch. GitHub evaluates this filter against the PR base branch, not the source/head branch. Stacked QA PRs targeting the watchdog branch could therefore miss the workflow.

The prior watchdog file also contained `set -euo pipefail`, which is not portable to the POSIX `/bin/sh` used by the container entrypoint. The Godot version check is now a fixed-string check for `4.2.2`.

## Changes

- Removed the pull-request base-branch filter while retaining path filters for locations data, the regional regression script, and this workflow.
- Added PR-number-specific concurrency grouping and retained `cancel-in-progress: false`.
- Replaced `set -euo pipefail` with POSIX-compatible `set -eu`.
- Used a fixed-string Godot 4.2.2 check.
- Pinned actions/checkout to the immutable v4.2.2 commit.
- Kept workflow permissions read-only.

## Preservation and provenance

No art assets or external packs were imported. No asset licensing state changed. No game data or runtime code was modified.

## Branch and review

- Parent: `qa/regional-interior-validation-watchdog-2026-12-09`
- Branch: `qa/watchdog-pr-trigger-coverage-2026-12-12`
- Commit: `c15a1009eee4173d651a3e6dc32a3171316f98a1`
- Intended PR base: parent watchdog branch.

## Required verification

YAML lint must pass and the exact-head workflow must execute the Godot regression. A successful workflow run is still required before claiming regional interior engine validation. Godot editor screenshots, room entry/exit walkthroughs, compact-phone rendering, and physical Android QA remain outstanding.
