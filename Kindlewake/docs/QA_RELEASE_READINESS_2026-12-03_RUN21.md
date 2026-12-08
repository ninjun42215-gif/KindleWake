# KindleWake QA release-readiness — Run 21 (2026-12-03)

## Repository snapshot

- Repository: https://github.com/ninjun42215-gif/KindleWake
- Default branch: `main`
- Main SHA observed: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`
- Main commit date: 2026-11-19 02:42:49 UTC
- Repository pushed_at: 2026-12-03 06:26:31 UTC (new activity is on feature branches; main remains unchanged)
- Open PRs: 58 (GitHub open-pulls endpoint)
- Branch listing: at least 200 branches across two pages; page 2 is complete in this inspection
- Published releases: none
- Repository metadata: auto-merge disabled; main branch reports `protected=false`, `protection.enabled=false`, required status checks enforcement off.
- Latest main commit is unsigned (`verification.verified=false`); no signing policy was inferred from this fact.

## Current highest-priority finding: launcher PNG compatibility follow-up

PR #198, **Use PNG launcher variants required by Android export preflight**:
- Head: `bc97afc4c1c79e2b19301c56eae5f8b4141cdd18`
- Base: PR #189 branch at `1b801de43f9e4944711a3993ff2020f9df1efbda`
- Draft: yes; mergeable: true at inspection.
- Changed files: launcher validation workflow, icon provenance, new visual handoff, Android export preset, launcher icon validator.
- Android preset now points to `icon_main_192.png`, `icon_fg_432.png`, and `icon_bg_432.png`; editable SVG source art is retained.
- Validator adds PNG signature/dimension checks and exact preset path checks.
- Exact-head YAML lint #47050076800: success.
- Exact-head push YAML lint #47050053770: success.
- No launcher validation, Godot import, Android export, APK artifact, or emulator run was present in the Actions runs associated with this exact head at inspection. Therefore the original export fix is plausible from the diff but not yet verified by an actual Godot export.
- QA comment posted to PR #198 requesting exact-head launcher validation, strict Android export preflight, fresh APK, and launcher icon inspection. PR remains draft.

PR #198 should remain stacked on #189 until these checks pass. No prior APK may be reused.

## Android release workflow

PR #164 remains open and draft:
- Head `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2`
- Base main `13f66ec19476c9af5ed2b5c81af95e4d8a026876`
- GitHub reports mergeable at inspection.
- Prior successful API 35 Google APIs emulator evidence is recorded in Run 20; this run did not rerun that workflow.
- The branch is still the best demonstrated candidate for title-screen OCR, renderer-log rejection, scoped release permissions, candidate-only CI artifacts, and exact tag provenance. It remains unmerged and requires owner review.

## Current open feature PR snapshot

The current open list includes #198 through the established feature stack (#197 mobile stick lifecycle, #196 rune AP normalization, #195 boss briefing/result cards, #194 boss portrait identity, #193 personality save normalization, #192 virtual-stick polish, #191 save-version metadata, #190 regional field guide, #189 launcher heraldry, #164 Android hardening, #172 QA handoff, and older stacked feature branches). Most are drafts and should not be bulk-merged. Key dependencies remain:
- #198 → #189
- #197 → #192
- #196 → #193 → #168
- #195 → #194 → #183 → #171

## Workflow and release evidence

Latest 25 Actions runs were inspected. Newest activity is limited to PR #198's YAML lint:
- #47050076800: Workflow YAML Lint, exact head `bc97afc4...`, success.
- #47050053770: Workflow YAML Lint, exact head `bc97afc4...`, success.
- Earlier intermediate push lint runs also passed on prior commits in the same branch.
- Main Safe Auto Merge runs #46867259450 and #46867007038 were skipped.
- PR #172 Android build #46866732416 failed; prior Run 20 records black emulator screenshot, GLES3 shader uniform-limit errors and APK integrity evidence. This run did not re-download that artifact.
- No published GitHub Releases exist.

## Confirmed main governance risk

The live main branch object explicitly returns:
- `protected=false`
- `protection.enabled=false`
- `required_status_checks.enforcement_level=off`
- empty required contexts/checks.

The repository has admin-level connection permission, but no repository settings were changed. Owner action is needed to enable branch protection and required CI checks.

## QA actions this run

1. Inspected repository metadata, both pages of branch refs, all 58 open PRs, latest 25 Actions runs, latest main commits and releases.
2. Inspected PR #198 metadata and its complete changed-file list/patch.
3. Confirmed the PNG preset path correction is present in the exact PR head.
4. Confirmed only YAML lint runs exist for the exact head in the currently visible run history; no Android export pass is claimed.
5. Posted QA comment on PR #198 with the missing exact-head verification requirements.
6. Updated this dated handoff record on the existing QA documentation branch; no runtime game code changed.

## Release disposition

**NOT APPROVED.** Main is unchanged at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`. No production release exists. No fresh APK was produced or verified in this run. No physical Android handset was tested. The GLES3 rendering failure on the legacy emulator path remains unresolved. PR #198's export correction has not yet been exercised by a Godot Android export.

No merge, force-push, branch deletion, repository-setting change, secret access, or release publication occurred.

## Next actions

1. Run launcher icon validation and Godot Android export on exact PR #198 head.
2. Inspect generated PNGs and adaptive launcher icon output.
3. Obtain a fresh APK tied to the exact tested checkout SHA; independently hash it.
4. Use PR #164's API 35 Google APIs/OCR path for Android UI validation.
5. Investigate GLES3 shader uniform pressure on representative Android renderers.
6. Have repository owner enable branch protection and required checks.
7. Continue physical-device validation before production signing/publication.
