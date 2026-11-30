# KindleWake QA and Android release-readiness — Run 18

**Date:** 30 November 2026  
**Repository:** https://github.com/ninjun42215-gif/KindleWake  
**Project:** `Kindlewake/` · Godot 4.2.2 · GL Compatibility · Android  
**QA branch:** `qa/project-health-audit-doc-consistency-2026-11-21`  
**Base main SHA:** `13f66ec19476c9af5ed2b5c81af95e4d8a026876`

## Executive disposition

**Not production-release-ready.** Main is unchanged. Two new feature PRs received substantive validation: PR #191's save-version hardening passed its 41-case regression suite and the 1,009-check strict suite; PR #192's virtual-stick implementation passed its 14 focused touch assertions, all 20 scene loads and the 1,009-check strict suite. Both Android candidate builds exported APKs but failed emulator runtime verification on the legacy mainline SwiftShader path. The captured PR #192 screen is black; logcat contains four GLES3 scene-shader link failures exceeding the emulator's 261 fragment-uniform-vector limit, followed by process death.

No merge, force-push, branch deletion, repository-setting change, secret access or release publication occurred. No physical Android device was tested.

## Repository snapshot

- Main: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`, committed 19 Nov 2026 02:42:49 UTC.
- Branches: 196 (two GitHub branch-list pages: 100 + 96).
- Open PRs: 53.
- Published GitHub Releases: 0.
- Repository metadata: public, default branch `main`, auto-merge disabled.
- Rulesets API returned an empty list.
- Branch-protection detail endpoint returned HTTP 403 to this integration; required reviewers/checks therefore remain unverified, not assumed absent.
- Latest visible Safe Auto Merge run: [#46375054356](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46375054356), skipped. Main did not advance.

## PR #191 — malformed/fractional save-version metadata

[PR #191](https://github.com/ninjun42215-gif/KindleWake/pull/191)  
Head: `5a7477364bf68f47b914c85f2ac01005e8c5dd7e`  
Current base: `fix/companion-quest-save-normalization-2026-11-27` at `fab926e41b0f7476894478de5e4de27eabbeb94e`.  
Compare: 4 commits ahead / 0 behind parent.

The change rejects fractional, non-finite, wrong-type and non-positive save-version metadata before unsafe conversion; retains integer and integer-valued-float compatibility; classifies future versions before casting; and preserves the no-downgrade rule for valid future-version primaries.

Exact-head verification (run while the stack was temporarily targeted at main, before retargeting to its parent):
- [Project Health #46351464322](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46351464322) — passed.
- [Workflow YAML Lint #46351464305](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46351464305) — passed.
- [Version Sync #46351464284](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46351464284) — passed.
- [Android Build #46351464290](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46351464290) — import, 20-scene smoke, strict suite, all campaign suites, APK export and upload passed; emulator process verification failed.
- Downloaded test-log ZIP SHA-256: `2ba363bb197d96ed8e65c906664aac400b87f404879cc746b99288260a68dd5d`.
- `test_save_version_metadata.txt`: **41 checks / 0 failures**.
- `test_companion_quest_normalization.txt`: 24 / 0.
- `test_empire_development_integrity.txt`: 22 / 0.
- Main strict suite: 1,009 / 0; scene smoke: 20 loaded / 0 failures.
- Workflow checked out synthetic PR merge commit `1c91fc9d3efd4162b0a6d9270e97d57709135d43`, with log message “Merge 5a747736... into 13f66ec...”. Do not label the APK as a standalone PR-head build.
- APK artifact [#15346143523](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46351464290/artifacts/15346143523): downloaded ZIP SHA-256 `6091f795425b4f824d0448a72d7152beb5ad8aabf88fc71ad030e5ad33911401`, matching artifact metadata; extracted APK SHA-256 `cfa9e69befdf0a30471068a06b2c6cd3117247d41af3fbd2f8a15908975859ff`, 65,852,762 bytes. Build summary reports valid CI signature, ABIs arm64-v8a / armeabi-v7a / x86_64 and no requested permissions.
- Emulator screenshot is black. Logcat records four `SceneShaderGLES3: Program linking failed` messages because fragment uniforms exceed `GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)`; the app process subsequently dies. No Java fatal exception or native fatal-signal stack trace was captured.

**Disposition:** the save-version change has strong deterministic regression coverage. Keep stacked on #184/#179 and draft until parent-stack review and a separate Android renderer pass.

## PR #192 — precision mobile exploration stick

[PR #192](https://github.com/ninjun42215-gif/KindleWake/pull/192)  
Head: `8395a04821e45c7ebf27934ddc1d2420f459e074`; base main.  
Compare: 3 commits ahead / 0 behind. Four changed files: virtual-stick script, 127-line focused test, dedicated validation workflow and visual handoff.

Exact-head checks:
- [Mobile Exploration Stick Validation #46374689887](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46374689887) — passed: Godot 4.2.2 import, 20/20 scenes, 14/14 focused assertions and 1,009/1,009 strict project checks.
- [Project Health #46374689938](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46374689938) — passed.
- [Workflow YAML Lint #46374689869](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46374689869) — passed.
- [Version Sync #46374689907](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46374689907) — passed.
- [Android Build #46374689926](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46374689926) — import, scene smoke, strict tests, APK export and upload passed; emulator runtime failed.

The focused test covers 156px minimum size, exclusive hit testing, first-finger ownership, foreign finger drag/release isolation, full deflection, owning release, deadzone rejection, mid-travel remapping, radius clamp, mouse fallback and signal emission.

Android run evidence:
- Checkout log explicitly used `refs/remotes/pull/192/merge` and recorded synthetic merge SHA `91b58fe4e824553d38f1d3424d9466e2eed2eaae` (“Merge 8395a048... into 13f66ec...”).
- Emulator launch initially returned `Status: ok` / `LaunchState: COLD`, but the process died before the 30-second liveness assertion. The final `pidof` assertion failed.
- Screenshot `honor400-emulator.png` was independently opened and is entirely black.
- Logcat has four GLES3 scene-shader link failures at the 261 fragment-uniform-vector limit, followed by process death. No Java fatal exception or native fatal-signal stack trace was found.
- The emulator runner also logged a malformed multi-line `cmd overlay enable-exclusive` command; it was a warning and did not stop the script. It is not established as the cause of the process death.
- APK artifact [#15356251105](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46374689926/artifacts/15356251105): downloaded ZIP SHA-256 `4b697b76a04163b4c8a1d081f49d7c2d011ae339bb9da0276c9cca2128155afb`, matching GitHub artifact metadata; extracted APK SHA-256 `161a5c65703c7ae3eb7c75ac8e9ab000933bde3ddee905c495f29132ef093063`, 65,852,762 bytes.
- Test-log artifact [#15356680113](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46374689926/artifacts/15356680113): downloaded ZIP SHA-256 `1caa98ef19943756b2bb43d2bd3d67bf574252af62ac1b54e7521221e0f29915), matching artifact metadata.
- Build summary reports valid CI signature, ABIs arm64-v8a / armeabi-v7a / x86_64 and no requested permissions.

QA comment [#7277175331](https://github.com/ninjun42215-gif/KindleWake/pull/192#issuecomment-7277175331) asks for a defensive app-focus/pause reset test: the current component clears only on the owning touch release, and the test invokes `_gui_input` directly. This is a coverage gap, not a reproduced stuck-input defect. The deadzone is currently a script variable, not an Inspector-exported setting.

**Disposition:** retain draft until lifecycle interruption coverage, editor visual inspection and actual-device touch ergonomics are completed.

## Android workflow and release security

Mainline `.github/workflows/build-apk.yml` remains the older path:
- AOSP ATD image and forced `swiftshader_indirect`.
- Process-liveness check without screenshot OCR or renderer-error rejection.
- Fatal/script grep uses an `|| true` suffix that can swallow the intended failure.
- A tag-triggered `publish-tag-release` job has `contents: write` and attaches the routine CI candidate APK to a GitHub Release.

Mainline `.github/workflows/publish-android-release.yml` still grants workflow-wide `contents: write`; its manifest source field uses `${{ github.sha }}` rather than the SHA of the exact tag commit checked out by the job.

[PR #164 — Android emulator and release provenance hardening](https://github.com/ninjun42215-gif/KindleWake/pull/164) remains draft and unmerged at `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2` (22 ahead / 0 behind main). Its exact-head runs are confirmed:
- [Build Android #45810983519](https://github.com/ninjun42215-gif/KindleWake/actions/runs/45810983519) — passed.
- [Project Health #45810983525](https://github.com/ninjun42215-gif/KindleWake/actions/runs/45810983525) — passed.
- [Workflow YAML Lint #45810983616](https://github.com/ninjun42215-gif/KindleWake/actions/runs/45810983616) — passed.
- [Version Sync #45810983499](https://github.com/ninjun42215-gif/KindleWake/actions/runs/45810983499) — passed.

That PR uses API 35 Google APIs x86_64, visible-title/menu OCR and explicit renderer-error checks; isolates production `contents: write` to the protected publish job; and records the exact checked-out tag SHA. It is the strongest demonstrated CI path, but remains unmerged and is not physical-device validation.

No secret values were accessed. Production signing-secret presence and GitHub Environment reviewer configuration remain unverified.

## Handoff and remaining gates

- This report is added to the existing QA documentation branch; no runtime/gameplay files are changed.
- No new third-party assets were introduced by PR #191 or #192.
- No fresh main-branch source handoff artifact was independently verified in this run.
- Required next steps: human review of #164; renderer/GLES compatibility investigation on the Google APIs emulator and representative physical devices; finish #192 lifecycle tests and editor visuals; integrate #191 only with #184/#179; verify production signing identity and protected reviewers; run physical-phone touch, pause/resume, save/load, audio, memory, thermal and frame-pacing checks.

**Release decision:** hold. The CI APKs above are test-signed candidates tied to synthetic PR merge commits, not production APKs. No physical Android handset has been tested and no release is approved.


## Additional active-PR triage (30 Nov)

- **PR #189 — launcher icon:** head `1b801de43f9e4944711a3993ff2020f9df1efbda`. Launcher Icon Validation, Project Health, YAML Lint and Version Sync passed, but [Android Build #46238083462](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46238083462) failed during Godot import/export preflight. The exact log says the three Android launcher preset entries point to SVGs and are “missing or not a PNG”: main 192px, adaptive foreground 432px and adaptive background 432px. APK upload and emulator stages were skipped; no APK was produced. QA comment [#7277209003](https://github.com/ninjun42215-gif/KindleWake/pull/189#issuecomment-7277209003) records the exact paths and requested PNG validation/export fix.
- **PR #186 — regional interiors:** head `23fa13eb6b87905f558b78d18246167eb54f62d2`. Its Android Build #46116868790 reports success, and import, 20 scenes, strict tests, export and upload passed. However, I downloaded/opened test-log artifact [#15252047912](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46116868790/artifacts/15252047912): screenshot shows an empty menu shell with five blank panels and no readable labels. Logcat contains four SceneShaderGLES3 linker failures at the 261-vector limit. The log ZIP SHA-256 is `d45034c5adbab46801969f01e1571cca6fd81ca484b70e31088cdb6761556e8b`, matching artifact metadata. QA comment [#7277209619](https://github.com/ninjun42215-gif/KindleWake/pull/186#issuecomment-7277209619) records this false-positive visual gate. The previously recorded 58-map structural validation is a separate result and was not re-run in Run 18.
- **PR #188 — Chronicle mobile UI:** head `8956f9e0e250bdfb2dd7d76d108b9f7630d5724e`. Project Health, YAML Lint, Version Sync and Chronicle House Art Validation passed; Android Build #46236139210 failed at emulator verification.
- **PR #190 — regional field guide:** head `5bb6bbe4f28d5f39732ff2a6e09f4ea4d6bfcebc`. Project Health, YAML Lint and Version Sync passed; Android Build #46371074983 failed at emulator verification. Its description records a dependency on atlas PR #176; preserve that integration ordering and do not treat the parent/child content as independently visually approved.
- **PR #183 — tactical battlefield surface details:** head `c1acdd413b58dd986e710074847b65efba6a3f78`. Only YAML Lint is recorded on its current stacked branch; no exact-head Godot scene or Android test is recorded. Keep draft.
- **PR #170 — lethal rune-status battle turn:** head `85f5366a197ba3e55a9eecb0aff911f13e0876ed`. Project Health, YAML Lint and Version Sync passed; Android Build #46222497831 failed at emulator verification. Prior headless turn-queue regression coverage remains useful, but Android rendering is not approved.
- **PR #185 — semantic UI audio:** head `88603d2a2ea6e936035b61474e1659ad79e6d34c`. Project Health, YAML Lint and Version Sync passed; Android Build #45952128835 failed at emulator verification. Its stacked cleanup PR #187 still requires combined headless validation; audio playback/volume/mute behavior on a handset remains untested.

The active visual/feature candidates above remain drafts. A green legacy Android workflow is not sufficient visual approval where its screenshot or logcat contradicts process-liveness. Prefer the Google APIs + OCR + renderer-error gate from PR #164 after human review.
