# 0.5.17 DOCS-R1 - private metadata and documentation revision

- Correct all eight localized descriptions: build 3724492 preserves NR OFF or unknown when entering DLSS; a known ON choice may be restored after acknowledgement.
- Explain saved-DLSS startup for a private NR ON preference, non-DLSS startup forcing OFF, and separate native DLSS/FG evidence.
- Keep version 0.5.17, every runtime/payload file and all three payload manifests byte-identical. Preserve the original candidate under its exact ZIP name and SHA256.
- Historical entries below describe their original client/version behavior. This revision makes no new live acceptance claim and is not published.

# 0.5.17 - unpublished local qualification candidate

- Fix Original/ReShade control transitions by verifying code.ccp against the active profile before reusing its pinned backup.
- Reject original bytes in an enabled profile and patched bytes in a disabled profile; retain exact runtime, source, archive and backup guards.
- Correct the publisher rejection test to cover build-specific publisher wording.
- No client archive templates, renderer libraries or NR behavior changed. GPU acceptance remains pending.

# 0.5.14 — local offline qualification candidate

- Pin the reviewed Fenris-signed Python runtime for 3724492 while retaining the exact CCP contract for 3396210.
- Add a pinned 3724492 menu/device archive port while retaining both 3396210 routes.
- Select the client manifest by build plus executable identity; reject ambiguous
  build declarations and unknown pairs.
- Preserve old generated outputs, templates, native payloads and NR guard policy.
- Copied-client runtime identity/install and live graphics acceptance remain
  pending. This candidate is unpublished; known synthetic F6/re-arm limits remain.

# 0.5.13 — unpublished local candidate

- Fix the registered local RenoDX 7 startup report (intensity=... enabled=ON/OFF) being rejected by the legacy ReShade observer. Preserve the older upscaling= format.
- Preserve UNKNOWN state for unrecognized reports, module identity, bounded input, exact ON/OFF, duplicate-token rejection, epochs and genuine F6 acknowledgement sequences.
- Rebuild ReShade as 6.8.0.11 / EveJS V12; preserve all named/unnamed export ordinals and imported DLL set.
- Normalize private RenoDX profiles to F6 (117), including inherited NUM PLUS bindings, without changing shared settings.
- Private DX12 native NR ON and 600 successful neural evaluations passed; physical F6 OFF→ON was user-confirmed and logged. Guarded update/rollback and normal helper regressions passed.
- Known limitation: the bounded process-local synthetic F6 probe did not acknowledge; automatic graphics-transition NR synchronization remains unqualified and can refuse safely. Local candidate only; no publication.

# 0.5.12 — 2026-10-29

- Verify the installed physical client without requiring the currently selected EveJS server to be attached.
- Uninstall globally from the physical client even when the selected server was never attached or the original server has been removed. Restore verified client originals while retaining server settings, private preferences and rollback backups.
- Keep drift and backup checks before restoring client files, and preserve ordinary DLSS and unrelated client files.
- Requires EveJS Launcher 1.0.76, which removes DLSS installation, receipt and server-attachment checks from character startup and keeps profile graphics settings across server upgrades.
- The renderer payload remains 0.5.11. No NVIDIA, RenoDX, ReShade or generated-client payload change is included.

# 0.5.11 — 2026-09-29

- Generate the two DLSS5 client guard entries from a compatible build 3396210 `code.ccp` even when unrelated mods have changed the archive.
- Authenticate the two original and generated PYC entries, preserve every other archive entry, and record the actual original and installed archive hashes for backup, verification and restore.
- Keep blocking a true conflict when another mod changed either of the two code entries DLSS5 must patch. The renderer binaries are unchanged from 0.5.10. A live install test on the affected player's archive is pending.

# 0.5.10 — 2026-09-29

- Fix DLSS5's own 110-second manager cutoff, which interrupted installs while the launcher still allowed time for a slow 109 MB pinned download or payload preparation.
- Use the launcher's remaining action budget and retain the last manager output if the operation times out. Keep a correlated failure result and do not claim a recovery journal exists before one has been created.
- Require EveJS Launcher 1.0.68 for the longer install operation and persistent diagnostics. The client payload and supported build 3396210 variants are unchanged from 0.5.9.
- Investigated a community failure on EveJS 0.12.9: two attempts ended after 110.8 seconds before any active install journal was created. A live install retest with this version is pending.

# 0.5.9 — 2026-09-25

- Update the pinned RenoDX DLSS5 add-on from 4.70 to 7.0.0-rc8. The manager upgrades its owned payload and retains rollback records.
- Support both known EVE client build 3396210 file variants and both `eve.js` and `evejs-repo` server package names in one download.
- Live Neural Rendering test: RTX 5090, NVIDIA driver 617.14, EVE client build 3396210 using the EveJS 0.12.9 client variant. The EVE log reported feature 18 evaluations and an ENGAGED verdict; the rendered hangar image was inspected.
- Keep the existing public client variant, ReShade build, NVIDIA DLSSNR runtime, Streamline plugin and license boundaries.

# 0.5.8 — 2026-09-08

- Move mod-specific installation, profile settings and cleanup into the mod through Launcher 1.0.53's public interface.
- Add profile-specific Neural Rendering settings and preserve existing private preferences and ReShade paths.
- Improve DLSS transitions, native toggle acknowledgement, interrupted-change recovery and startup synchronization.
- Keep F6 and synthetic transitions local to the intended client.
- Improve shared-client ownership, removal and recovery without overwriting unrelated settings or addons.
- Add GitHub update support for future releases; no EveJS server version restriction.

Update the launcher to 1.0.53 first. Upgrading from 0.5.7 requires a one-time manual mod replacement through the launcher; keep private profile data and recovery backups.

# 0.5.7 - 2026-09-05

- Fix second and later launcher starts after RenoDX or F6 persists
  `NeuralUplift=0` in `ReShade.ini`.
- Treat `NeuralUplift` as the documented live Boolean preference: both `0` and
  `1` verify, while a missing, duplicate, or out-of-domain value still fails
  closed. Other launcher-owned ReShade keys remain exact.
- Keep the 0.5.6 client payload, receipt schema, downloads, backups, and renderer
  behavior byte-for-byte unchanged. Existing 0.5.6 installations do not need a
  client reinstall; replace the package while every client is closed and use the
  matching EveJS Launcher 1.0.52.

# 0.5.6 - 2026-09-05

- Accept any sane `eve.js` package version while keeping the physical EVE client
  build, executable, generated guard and third-party payload bytes exactly pinned.
- Move mutable install receipts, rollback backups and reusable cache out of the
  EveJS server tree to `<tq parent>\_evejs\dlss5\install`, so they follow the
  physical client across side-by-side EveJS upgrades.
- Add a guarded sibling-root handoff. `Ensure` verifies the old receipt, payload,
  installed bytes, configuration and every backup; restores the old root; moves
  its terminal receipt unchanged into history; then makes a fresh target receipt.
- Leave the client stock and recoverable when target installation fails. Reject
  reparse points in the state hierarchy and refuse to copy, relabel or silently
  adopt legacy 0.5.5 root-local receipts.
- Add schema-3 launcher metadata with `evejsVersionPolicy: any` and schema-5
  client-scoped receipts. Pair this package with EveJS Launcher 1.0.51.
- Keep the complete runtime payload byte-for-byte unchanged from 0.5.5. This is
  an ownership/upgrade-safety release, not a renderer behavior change.

One-time upgrade: restore an active 0.5.5 installation with its original package
before installing 0.5.6. After that cutover, copying `mods\DLSS5` between immediate
sibling EveJS roots that share one `tq` is the supported upgrade path.

# 0.5.5 - release candidate, not published

- Install as an automatically detected launcher mod or with the standalone
  installer; verified uninstall restores original files and retains backups.
- Keep NR state and F6 control isolated per client, with automatic NR on when
  entering DLSS and off when leaving it. The accepted runtime is unchanged.
- Generate the supported client guard locally, avoiding bundled client archives
  and retained client method bodies; NVIDIA/RenoDX dependencies remain pinned
  install-time downloads.
- Add MIT licensing for original project contributions, explicit third-party
  exclusions and the Microsoft header notice; retain upstream BSD/MIT/SDK terms.
- Pair with the exact matching launcher 1.0.50. Final package/launcher artifacts
  still require fresh manual acceptance and separate approval before publication.

Upgrade safely: retain the old package and rollback state; restore the previous
installation before a fresh final-version install. Do not overlay enabled files
or edit receipt versions by hand. Shared client folders are affected for every
EveJS root using them. Local reconstruction and downloads are not legal clearance.

## Historical development records

The entries below describe their original development snapshots and tests.
They are not acceptance records for the final 0.5.5/1.0.50 artifacts.

# 0.5.5-dev - 2026-09-04 (not released)

- Reconstruct retained client-method statements from the user's pinned local
  bytecode instead of distributing the prior adapted method bodies.
- Keep the exact accepted V12 stage/final archives, native ReShade DLL and all
  downloaded runtime bytes; no renderer timing, NR/F6 policy or profile redesign.
- Authenticate both authored helpers and both source-only templates before
  helper execution, including cache hits and every generation stage. Load exact
  source bytes into private scopes; reject extra generator files and directories.
- Retain standalone entry points and install/rollback ownership semantics.
- Allow a packaging-version-only journal migration through the existing
  archived/atomic update and verification rollback path when all payload bytes
  already match; do not rewrite client files or replace original backups.
- Require the matching local v10 launcher trust update. This new installer and
  launcher need their own exact-artifact manual tests; a pass does not authorize
  publication. This is not legal clearance or a first-party license selection.

# 0.5.4-dev - historical accepted candidate, not released

The user subsequently confirmed the v9 launcher UI and additional in-game DLSS
checks passed. The earlier limited-scope record below is retained as history,
not a claim that a complete broader graphics matrix was repeated.

- Add native read-only NR state and toggle sequence scoped to the current
  process and the identified registered RenoDX module.
- Replace both Python guard copies' shared INI/log authority with the native
  API. Reject unknown state, stale/ambiguous acknowledgements and lifetime changes.
- Keep transition intent in process memory. No standalone saved character
  profiles, new Play.bat wrapper, server changes or extra managed client files.
- Preserve existing physical-F6 isolation, lifetime guard and renderer timings.
- Targeted standalone one-/two-client DLSS/Off/FSR/F6 and exit-order regression
  passed, including the previously failing second-client DLSS -> FSR switch.
  Install, verified rollback and post-uninstall stock-client login also passed.
- Matching local launcher v9 adds only this package's reviewed trust/payload
  hashes and retains older install/uninstall contracts. 874 offline launcher
  tests passed; two unrelated platform-limited tests were skipped.
- Further client/graphics testing was explicitly declined. Launcher acceptance
  is limited to UI/mod detection; its new client-launch route is not manually
  revalidated. Older launcher candidates do not gain trust from this ZIP alone.

# 0.5.3-dev - 2026-09-03

Experimental foreground-only physical F6 candidate. Exact-candidate two-client
GPU validation is pending; this is not a public release.

- Restrict physical F6 in the V10 ReShade bridge to the foreground EVE client.
  Preserve the separate process-local automatic NR injection path.
- Retain the exact V11 startup/transition generator and code.ccp contract,
  downloaded NVIDIA/RenoDX components, original executable, configuration and
  receipt/rollback model. This is not a new graphics-transition policy.
- Require a matching reviewed launcher candidate with the new manager/DLL pins
  and retained old-version trust, so installed 0.5.2 remains uninstallable.
- Uninstall 0.5.2 with its unchanged original package before installing 0.5.3.
  Keep backups, cache, receipt history and the recoverable old package; do not
  overlay enabled payloads or edit a receipt to adopt the new DLL.

No client archive, PYC, Python DLL or downloaded NVIDIA/RenoDX payload is bundled.

# 0.5.2-dev - 2026-09-03

Experimental shared-startup and transition-policy candidate. GPU validation is
pending; this is not a public release or a confirmed device-hang fix.

- Add one bounded, client-side startup worker shared by launcher and standalone
  routes. It inspects the actual renderer technique: Off/FSR disarms NR, while
  already-DLSS startup preserves the current manual NR/F6 state.
- Turn NR on after every actual transition into DLSS, regardless of the prior
  F6-off preference. Preset/shader/texture/FG changes while remaining in DLSS
  preserve the current manual choice. Leaving DLSS still disarms NR.
- Confirm NR remains off after the existing 5-second settle; unknown/on blocks
  renderer mutation. Coordinate startup and manual graphics applies with bounded
  waits and release ownership flags on failure.
- Generate the exact V11 client archive in two stages; pin and verify the
  intermediate archive, both changed PYC identities, and all five generator
  assets. Publish only the verified final archive and clean normal-failure stages.
- Add startup/tool/intermediate tampering, staged-generation cleanup, and
  disposable full-manager regression coverage. CPU-only tests do not establish
  GPU, real cooperative scheduling, multi-client or display-mode acceptance.
- Require MOD/launcher manual acceptance first, then a separate standalone
  installer/Play.bat pass. A matching reviewed launcher candidate is required.

Unchanged: native renderer and runner binaries, download URLs and artifact/signer
pins, third-party notices, installer receipt/rollback model and live game data.
No client archive, PYC, Python DLL or downloaded NVIDIA/RenoDX payload is bundled.
Restore the previous version with its original package before testing 0.5.2-dev.

# 0.5.1-dev - 2026-09-03

Experimental resource-transition guard candidate. GPU validation is pending;
this is not a public release or a confirmed device-hang fix.

- Extend NR-off protection to Shader Quality and Texture Quality changes.
- Drain queued graphics changes and their notification events before NR re-arm;
  recheck pending work after the existing 3-second settling delay.
- Preserve the user's NR preference across coalesced passes, including entry
  into DLSS from Off/FSR. Keep physical F6 and the process-local bridge unchanged.
- Bound renderer readiness to 400 polls at 25 ms; do not re-arm after timeout.
- Retain the existing 5-second NR-off and 0.5-second post-rearm delays.
- Pin the V9 candidate generator source and locally generated client archive;
  update helper, manifest and manager trust anchors for this package identity.
- Validate guard control flow with 16 CPU-only regression cases. This does not
  replace manual GPU, multi-client, display-mode or exact-launcher acceptance.

Unchanged: bundled ReShade/native runner binaries, NVIDIA/RenoDX download URLs,
artifact and signer pins, third-party notices, server/player data, and the
previous 0.5.0-dev source/artifacts. No client archive or downloaded runtime is
bundled. Uninstall the previous version with its original package before testing
a fresh 0.5.1-dev installation; no enabled in-place upgrade is claimed.

# 0.5.0-dev - 2026-09-03

Public packaging development; no live renderer deployment or GitHub release.

- Replaced the local ~1 GB lab payload tree with a five-file additive contract.
- Download exact RenoDX, DLSSNR and Streamline NR artifacts into external state;
  validate archive size/hash and full ZIP inventory before extraction.
- Enforce actual NVIDIA Authenticode and pinned signer identity rather than
  trusting a manifest's descriptive signature-status field.
- Bind the helper and manifest to the reviewed manager by SHA-256.
- Generate the accepted V8 code.ccp from the local original with a small native
  Python runner and patch builder. No CCP archive/PYC/Python DLL is bundled.
- Keep the accepted custom ReShade 6.8.0.8 binary and publish its source delta,
  exact upstream commit, toolchain record and BSD-3-Clause notice.
- Add standalone wrappers with explicit root overrides and safe config parsing;
  detect the EveJS root automatically when placed inside its mods directory.
- Share durable install state between standalone and launcher entry paths.
- Permit exact installed verification without payload cache or downloads.
- Restore originals without payload-cache dependence; keep audit/backups and
  preserve unrelated ReShade settings.
- Correct preserved-artifact receipt paths for external state directories.
- Validate cache destinations before removal/directory creation, reject reparse
  paths, and clean normal-failure staging files.
- Serialize client preparation with a physical-client-keyed, fail-fast mutex.
- Refuse differing legacy file-set receipts without automatic reinterpretation.

Not changed: native DLSS/Streamline binaries, accepted V8 transition delays,
V9 F6 bridge, live game data, active laboratory package or launcher binaries.

Known release gates: launcher first-download timeout and new trust pin,
exact-candidate manual testing, licensing of the compatibility source and
first-party code, forced-cancellation cleanup, future binary-version upgrades.
# 0.5.16

- Restore EVE's original Upscaling menu on client build 3724492.
- Control Neural Rendering from ReShade with Home or toggle it with F6.
- Preserve the last manual Neural Rendering choice across graphics transitions.

