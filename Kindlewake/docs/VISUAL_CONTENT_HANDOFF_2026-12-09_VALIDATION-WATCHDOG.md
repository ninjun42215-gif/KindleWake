# Regional interior validation watchdog — 2026-12-09

## Why this follow-up exists

The existing regional-interior workflow reached the Godot validation step but GitHub recorded the step as cancelled on runs 47490057369 and 47283051187. Cancellation is not a passing test and the available job metadata does not identify the actor or reason. This independent workflow gives the existing regression a bounded execution window and prevents concurrency cancellation within its own workflow/ref group.

## Scope

- Runs the existing `tests/regional_interior_content_test.gd` unchanged against the Redwater Seed Store branch and when a PR targets that branch.
- Uses the project's pinned Godot CI image, 4.2.2.
- Adds a 15-minute job timeout and 10-minute test-step timeout.
- Uses `cancel-in-progress: false` so a newer run in this workflow/ref group does not cancel an active validation.
- Supports manual dispatch for an explicit retry.
- Read-only repository permission; no assets, game data, renderer, save data, story, or gameplay code are changed.

## Evidence inspected

- PR #199 head: `c2b01a684e3183f1f1d719a52eac19e135334cb2`.
- PR #201 head: `42b15ecabb9c87586796243d809221016fdf1334`.
- PR #201 validation run 47490057369: setup, container, checkout and Godot version steps succeeded; the actual validation step concluded `cancelled`.
- PR #199 validation run 47283051187: same cancellation pattern.
- Existing regression validates all LocalMap definitions plus the 15 authored interior targets.

The cancellation metadata does not establish a test failure or its cause. This workflow is a diagnostic/recovery path, not a claim that the existing tests passed.

## Human QA still required

A passing headless test does not replace Godot editor screenshots, room-by-room entry/NPC/exit walkthroughs, compact-phone layout review, or physical Android touch/frame-pacing checks.
