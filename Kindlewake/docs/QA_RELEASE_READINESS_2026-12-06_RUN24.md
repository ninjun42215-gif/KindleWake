# QA Release Readiness — Run 24 (2026-12-06)

## Repository snapshot
- Default branch: main
- Main SHA: 13f66ec19476c9af5ed2b5c81af95e4d8a026876 (commit date 2026-11-19T02:42:49Z)
- Repository pushed_at: 2026-12-06T03:10:06Z; the main ref itself did not advance.
- Open PRs: 62 (GitHub API first-page open-pull listing returned 62).
- Published releases: 0.
- Main branch metadata: protected=false. All branches returned in the inspected branch pages also reported protected=false.
- Safe Auto Merge run #47602139517 completed as skipped.

## PR #200 — campaign save finite-number validation
- Current head at inspection: eccd9683d99ba09d2524e8be2a1a97bc3bf8455e (updated after the previously reported 1a218933... head).
- Base: main at 13f66ec19476c9af5ed2b5c81af95e4d8a026876.
- Open, draft, GitHub mergeable=true.
- Exact-head YAML lint #47601865384: success.
- Exact-head Project Health #47601865361: success.
- Exact-head Version Sync #47601865350: success.
- Exact-head Android Build #47601865339: FAILURE.
- Android job 145931669260 built and uploaded APK artifact #15967571303 (ZIP size 65,297,844 bytes) before emulator validation failed. This is a CI candidate, not a release-approved APK.
- Emulator installed the APK and am start returned Status: ok, then after 30 seconds pidof com.kindlewake.game failed: "Kindlewake did not remain running after launcher start". The 4,858-byte screenshot was captured before that liveness check, but its pixels were not independently inspected in this run.
- Emulator logs also show initial adb offline retries and malformed multiline cmd overlay enable-exclusive invocations (shell treats lines such as '---' and 'com.android.systemui' as commands). These are harness warnings; they do not explain the missing game process by themselves.
- Root cause of game-process exit is not yet established. Retrieve artifact #15967324157 (test-logs) and inspect android-logcat.txt and android-activities.txt before attributing to a renderer or script fault.
- No APK SHA-256 was independently calculated in this run.

## PR #199 / #201 interior work
- #199 head c2b01a684e3183f1f1d719a52eac19e135334cb2, base regional-interior-room-dressing branch 23fa13eb6b87905f558b78d18246167eb54f62d2; open draft, mergeable.
- #201 head 42b15ecabb9c87586796243d809221016fdf1334, base #199 head; open draft, mergeable.
- #201 YAML lint #47490057367 passed.
- Regional Interior Content Validation #47490057369 remained in_progress at inspection. Earlier push validation #47490047880 was cancelled. Do not count cancellation as pass.

## Repository / release posture
- No published releases returned.
- No main advancement.
- Branch protection is not enabled according to public branch metadata; owner action required. QA did not change settings.
- #164 remains draft; its API 35 emulator/OCR success is historical and was not rerun in this execution.
- No physical Android device test occurred.
- No merge, force-push, branch deletion, repository-setting change, secret access or production publication occurred.

## Required next actions
1. Inspect #15967324157 test-log artifact's logcat and screenshot to determine why the app process exited.
2. Re-run #200's Android emulator check after addressing the confirmed app exit; do not accept am start Status: ok as runtime success.
3. Fix the multiline overlay command construction in the emulator harness and fail on renderer/script fatal errors without 

## Run 24 diagnostic addendum — 2026-12-06

Downloaded and inspected test-log artifact #15967324157 (ZIP SHA-256: `f6fa8f102960bb3aea301b6a32a13176e43e93e85d9d1e2cc531854a99a2ff0b`). The included `honor400-emulator.png` is 1368×632 and entirely black. Logcat records four `SceneShaderGLES3` program-link failures because fragment shader uniforms exceed `GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)`, plus the global shader-variable buffer warning above 16,384 bytes. The game starts as PID 1831; about two seconds later Android records `Process 1831 exited due to signal 9 (Killed)`, and ActivityManager reports the foreground process died. No FATAL EXCEPTION or GDScript SCRIPT/PARSE error was found in the inspected log. The renderer errors and process kill are both confirmed, but causality is not proven; an OS/emulator/external kill (including resource pressure) remains possible. The Android job correctly failed its 30-second `pidof` liveness gate. APK artifact #15967571303 was uploaded before the gate failed; artifact ZIP SHA-256 is `20024322583ee5d94cf116265b1e8184c18b0d679413c61c66351b910a299539`. The build summary reports an APK SHA prefix only (`d6400636e440a613`), so no full inner-APK digest is claimed.

The same job log exposes a malformed multiline `cmd overlay enable-exclusive` invocation: shell interprets output lines such as `---` and `com.android.systemui` as separate commands. This is a harness defect to fix independently; it does not by itself explain the app process death.

Run 24 findings and artifact IDs were posted to PR #200 and this handoff PR. No merge, device test, settings change or release occurred.
