# Changelog

All notable changes to GlassWeave are documented in this file.

## GlassWeave Vista 0.1.0 - 2026-12-23

This is the first public build of the Mac app. You find it with the files of version 0.2.4.

- Turn a JPEG, PNG or HEIC photo, or one of three built-in landscapes, into a picture with depth. It drifts slowly or follows the pointer.
- Set it as a live wallpaper on one display. It stays when you close the window and comes back the next time you open Vista. Remove it from the menu bar icon or the Dock menu.
- Save a 5-second MP4 loop or a web page that follows the pointer. Both are free.
- Camera head tracking and side-by-side 3D need a GlassWeave Pro key. The camera starts only after you confirm it, never at launch.
- Vista shares its license file with the `glassweave` command. A file from 0.2.4 or older needs one online check. A file copied from another Mac needs the key again.

## [0.2.4] - 2026-12-20

- The command checks that your Polar key belongs to GlassWeave before it asks for a device seat. The free commands still work without a key.

## [0.2.3] - 2026-12-19

- The macOS CLI and `weave_lenticular_frame` can read and write `half-tab` PNGs. Two 1920 × 1080 eyes occupy one 1920 × 1080 frame. Existing `tab` output keeps both eyes at full height. A dry run checks for uneven halves without writing a file. Half-TAB output follows the same Pro rules as TAB.
- [Stereo check](examples/stereo-check.html) generates left/right test images in a browser without reading files, connecting to hardware or uploading data. The page works in ten languages. [Setup guides](docs/start.md) cover nine languages in addition to English.

## [0.2.2] - 2026-12-13

### Changed
- Upgraded `glassweave mcp` to `protocolVersion: "2025-03-26"`, added full MCP `annotations` (`title`, `readOnlyHint`, `destructiveHint`, `idempotentHint`, `openWorldHint`) and `additionalProperties: false` across all 6 tools, documented every parameter, enriched tool descriptions with Free-Core/Pro and macOS-only `weave` disclosures, and covered the `STW-040` nil render-port hint in unit tests.

## [0.2.1] - 2026-12-07

### Added
- Linux x86_64 build, `glassweave-0.2.1-linux-x86_64.tar.gz`, compiled on Ubuntu 22.04 with Swift 6.4.3 and the Swift runtime linked in. It needs glibc 2.35 or newer and libcurl 4 (`libcurl4` on Debian and Ubuntu). Before release, `--version` and an MCP `initialize` + `tools/list` run from the archive in `debian:bookworm-slim` as user `nobody`.
- On Linux, `probe`, `vendors`, `switch`, `restore`, `calibrate`, `license` and `mcp` work as on macOS, and `track` reads `--fixture`, `--eye-coords` or `GLASSWEAVE_UVC_TRACE`. Lens writes go to `/dev/i2c-*` (DDC/CI) and `/dev/hidraw*` (USB-HID); like the macOS paths, they have not been tried on a physical 3D monitor.

### Not available on Linux
- `weave` exits `3` (`HARDWARE_UNAVAILABLE`, "Metal GPU renderer is only available on macOS.") and the MCP `weave_lenticular_frame` tool returns `HARDWARE_UNAVAILABLE`: the renderer is Metal-only.
- Live `track` finds V4L2 cameras under `/dev/video*` but does no face-landmark inference.

### Changed
- Nothing changes on macOS except the version number.
- The test suite builds and runs on Linux: 98 tests there, 4 of them skipped because they need Metal. All 119 run on macOS.

## [0.2.0] - 2026-12-06

Every change below was exercised with fixtures, the lens simulator, fake ports, PTYs and loopback stubs. None was tested on a physical 3D monitor.

### Changed (visible to scripts and agents)
- Eye-tracked phase shift is `x_mid / (2 * zone_pitch_mm) * (optimal_view_mm / z_mid)`. `zone_pitch_mm` is a panel constant (`--zone-pitch-mm`, MCP `zone_pitch_mm`, default 63 mm, an assumption), no longer the viewer's measured IPD. An eye midpoint 31.5 mm off centre now gives `delta_phase` 0.25 (0.1.0: 0.5). A move of one zone pitch gives 0.5 and changes the woven bytes; two zone pitches give 1.0 and the same bytes as no move.
- `--out-layout tab` stacks full-height eyes: W x H eyes give a W x 2H image (0.1.0: W x H), so TAB output reads back as TAB input.
- `weave --dry-run` and the MCP `weave_lenticular_frame` dry run open the input and check its size, layout and the output bounds. They fail with the error the real run would give (0.1.0 returned `ok` with zero dimensions for a missing input).
- Inputs the kernel cannot split exit 2: odd-width half-SBS, full-SBS narrower than 2 pixels (1x1 included), TAB shorter than 2 pixels.
- `--lens-phase` / `lens_phase` is reduced modulo 1 before any float math: `16777217.5` weaves as phase 0.5, and `1e40` is accepted as phase 0.
- `track --count` above 10,000 and `calibrate` ranges above 64 values exit 2 instead of being silently truncated.
- `restore` always writes 2D (it never replays a 3D mode stored in the snapshot), needs no license, reads the lens back and reports `verified` from that readback. `restore --dry-run` writes nothing, keeps the snapshot and reports `dry_run: true`.
- A second `switch` keeps an existing snapshot whose prior mode is 2D.
- `vendors --json` entries carry `verified: false` and a `provenance` note. A live `switch` or `restore` on an unverified descriptor exits 2 unless `--allow-unverified` (MCP `allow_unverified: true`) is given; fixtures and `--sim` are unaffected. A `vendors.json` without the new keys still loads, as unverified.
- MCP `weave_lenticular_frame` refuses to overwrite an existing file unless `overwrite: true`. The guard lives in the core service, so the CLI applies it too (CLI: `--yes` or a TTY).
- An unwritable `weave` output directory exits 4 (`PERMISSION_DENIED`), as documented (0.1.0: exit 1).
- `--describe`: `mcp`, `switch` and `restore` are `privileged`, `weave` and `license` are `reversible-write`; every command lists its flags, and `global_flags` lists the global ones.
- Bare `glassweave` prints usage (exit 0) instead of probing hardware; flags without a subcommand exit 2. `--help --json` returns the usage in the JSON envelope.
- `GLASSWEAVE_POLAR_API_URL` and `GLASSWEAVE_POLAR_ORG_ID` are read only by DEBUG builds; release builds always use the built-in Polar endpoint and organization (neither name appears in the 0.2.0 release binary's strings).
- Stripped `arm64` binary: 958,144 bytes (0.1.0 built with the same Swift 6.4.2 toolchain, `strip -x` and ad-hoc signature: 869,584 bytes).

### Added
- MCP tool `restore_lens_mode` (6 tools in total) and a `snapshot_dir` argument on both lens tools. `glassweave mcp` defaults to the CLI's snapshot directory (`--snapshot-dir`, else `~/.config/glassweave/snapshots`), so `glassweave restore` undoes an MCP switch and the reverse.
- JSON-RPC batches get one array of replies (none when the batch holds only notifications); responses sent by the client are ignored instead of answered with `-32600`.
- `zone_pitch_mm` on `solve_lenticular_calibration` and `weave_lenticular_frame`; `overwrite` on `weave_lenticular_frame`.

### Fixed
- A readback that throws after the lens write, or a rollback write that fails, no longer skips the rollback: the previous mode is written back up to 3 times, 50 ms apart, and a rollback that does not read back is reported as `ROLLBACK_FAILED` (exit 1).
- `SIGHUP` and `SIGQUIT` are handled like `SIGINT` and `SIGTERM`. Handlers are installed before the lens write, and the default handlers come back only after the rollback write has finished.
- The live DDC/CI adapters wait 50 ms after each Set VCP. DDC/CI traffic goes only to the display whose EDID vendor and product IDs match the descriptor; the "first external display" fallback is gone.
- Half-SBS and TAB unsqueeze clamp sampling to each eye's half in the CPU reference kernel and in the Metal shader, so no colour bleeds across the seam.
- PNG output is encoded in memory and then written atomically: a failed write leaves an existing file unchanged and no temporary file behind.
- Licensing: a cached validation dated more than 5 minutes in the future is rejected. The cache is bound to the activation id returned by activate and is never overwritten with the license-key id; validate sends `activation_id`. A cache older than one day is re-validated online and drops to Free only on a non-granted answer, or when offline past the grace period. `GLASSWEAVE_LICENSE_KEY` is activated the first time it is seen, so it takes a device seat like `license activate`. Deactivate accepts a 2xx with an empty body. A configured benefit id is pinned. Error text carries the real message. All Polar HTTP goes through an injectable transport, and tests use stubs only.
- `calibrate` and `solve_lenticular_calibration` describe what they compute: `optimal_view_mm` (and, for the MCP tool, `lens_pitch` and `lens_slant`) is passed through, not solved.
- Tests that ran `switch` or `probe` against the live adapter are hermetic (temporary HOME, `GLASSWEAVE_ADAPTER=none`, Polar pointed at a closed loopback port).

## [0.1.0] - 2026-11-21

### Added
- Clean-room 4-vendor glasses-free 3D descriptor catalog (Samsung Odyssey 3D, Acer SpatialLabs, ASUS Spatial Vision, Lenovo ThinkVision 27 3D) with `<config-dir>/vendors.json` override support.
- VESA DDC/CI I2C codec (`0x37` / `0x6E` / `0x6F` / `0x51` / `0x50` XOR) + isolated `SPIAdapter` (`IOAVService*` `dlsym`), macOS `IOHIDDevice`, and `#if os(Linux)` `/dev/i2c-*` + `/dev/hidraw*` via `CGlassWeaveLinux`.
- Non-TTY `--yes` guard, `lstat` symlink-guarded atomic snapshots, readback verification, 15s `sigaction` (`sa_flags = 0`) auto-revert to `2d`, and free `restore` subcommand.
- `AVFoundation` + `Vision` UVC eye tracker, `--eye-coords` JSON/CSV/JSONL, `GLASSWEAVE_UVC_TRACE`, and `lost-face` hold/fade state machine.
- Runtime-compiled Metal slanted subpixel lenticular shader with dynamic eye-tracking phase shift, `shaders/lenticular.glsl`, `shaders/lenticular.wgsl`, CPU `LenticularReferenceKernel` parity, and `calibrate` sweep.
- Dual CLI (`--json`, `--describe`, `--dry-run`, `--from-json -`), stdio JSON-RPC 2.0 `glassweave mcp`, Polar.sh licensing + `-DOSS_EDITION` compile seam, and `scripts/package_release.sh`.
