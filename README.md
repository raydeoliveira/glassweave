# GlassWeave

[![raydeoliveira/glassweave MCP server](https://glama.ai/mcp/servers/raydeoliveira/glassweave/badges/score.svg)](https://glama.ai/mcp/servers/raydeoliveira/glassweave)

> **Product Hub:** [raymonddeoliveira.com/software#glassweave](https://www.raymonddeoliveira.com/software#glassweave) · **Releases:** [GitHub Releases](https://github.com/raydeoliveira/glassweave/releases) · **Verified MCP:** [Glama](https://glama.ai/mcp/servers/raydeoliveira/glassweave) · **Official MCP Registry:** [io.github.raydeoliveira/glassweave](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.raydeoliveira%2Fglassweave/versions/latest) · **Free Core:** `brew install raydeoliveira/tap/glassweave` · **Skill:** `npx skills add raydeoliveira/glassweave`

Eye-tracked glasses-free 3D CLI and stdio MCP server for Samsung Odyssey 3D, Acer SpatialLabs, ASUS Spatial Vision, and Lenovo ThinkVision 27 3D. The stripped macOS `arm64` binary is ~940 KB with zero external runtime dependencies; the Linux `x86_64` build is ~60 MB (Swift runtime included), needs glibc 2.35+ and libcurl 4, and has every command except the Metal-only `weave`. The four display descriptors are clean-room placeholders: none has been tested on the physical monitor.

## Try in 10 Seconds (Zero Hardware Needed)

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
glassweave calibrate --vendor samsung --json
```

Inspects the Odyssey 3D optical descriptor and computes deterministic lenticular pitch/slant calibration JSON locally with zero attached hardware. To keep the examples handy, star [GlassWeave on GitHub](https://github.com/raydeoliveira/glassweave).

## What It Does and Does Not Do

| Capability | Status | Notes / Requirements |
|---|---|---|
| 4-vendor optical table (`vendors`) | Implemented; descriptors unverified | Samsung Odyssey 3D, Acer SpatialLabs, ASUS Spatial Vision, Lenovo ThinkVision 27 3D. Every built-in entry reports `verified: false` and a `provenance` note in `vendors --json`; `<config-dir>/vendors.json` overrides use the same keys |
| DDC/CI & USB-HID lens switching (`switch`, `restore`) | Implemented, unverified on hardware | VESA DDC/CI (`0x37`, `0x6E`/`0x6F`, `0x51`, `0x50` XOR) via isolated `IOAVService*` SPI (`dlsym`), sent only to the display whose EDID vendor/product IDs match the descriptor, + `IOHIDDevice` matched by the descriptor's USB vendor/product IDs; `#if os(Linux)` `/dev/i2c-*` & `/dev/hidraw*` via `CGlassWeaveLinux` on Linux. Tested against fixtures, the simulator and fake ports only. A live write on an unverified descriptor needs `--allow-unverified` (MCP: `allow_unverified: true`) |
| UVC eye tracking (`track`) | Supported; live landmarks on macOS only | macOS `AVFoundation` + `Vision` `VNDetectFaceLandmarksRequest` (requires Camera TCC permission). Linux lists V4L2 cameras under `/dev/video*` but runs no landmark model, so eye positions come from `--eye-coords`, stdin JSONL, `GLASSWEAVE_UVC_TRACE` or `--fixture` there; `--count` is capped at 10,000 samples |
| Eye-tracked lenticular shaders (`weave`, `calibrate`) | Supported; `weave` on macOS only | On Linux `weave` exits `3` (`HARDWARE_UNAVAILABLE`) and `calibrate` runs. Runtime-compiled Metal MSL (`lenticular`, `row-interlaced`, `col-interlaced`, `checkerboard`, `full-sbs`, `half-sbs`, `tab`, `dubois-anaglyph`), `shaders/lenticular.glsl`, `shaders/lenticular.wgsl`, CPU parity oracle. Eye-tracked phase shift = `x_mid / (2 * zone_pitch_mm) * (optimal_view_mm / z_mid)`; the 63 mm default zone pitch (`--zone-pitch-mm`) is an assumption, not a measured panel constant. `calibrate` sweeps pitch, slant and phase on a synthetic red/blue pair (at most 64 values per range); `optimal_view_mm` is passed through, not measured |
| Proprietary vendor firmware opcodes | Honest limit | Vendor 3D lens-toggle VCP/HID registers are undocumented publicly; clean-room defaults are provided and overridable via `--config-dir <dir>/vendors.json`. Always test with `--dry-run` first; a live write needs `--allow-unverified` until an entry says `"verified": true` |

## Install & Uninstall

The Homebrew package installs the macOS build on Apple Silicon with macOS Sonoma (14) or later, and the Linux build on x86_64 Linux with glibc 2.35 or later. Inspect the simulated Samsung Odyssey 3D display and camera.

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

The release page provides the macOS and Linux archives, the MCP bundle and SHA-256 checksums. [Version 0.2.1 downloads](https://github.com/raydeoliveira/glassweave/releases/tag/v0.2.1)

### Linux (x86_64)

The Linux build needs glibc 2.35 or later (Ubuntu 22.04+, Debian 12+) and libcurl 4. Every command except `weave` runs; `weave` needs Metal and exits `3`.

```sh
sudo apt-get install -y libcurl4   # Debian and Ubuntu
curl -fLO https://github.com/raydeoliveira/glassweave/releases/download/v0.2.1/glassweave-0.2.1-linux-x86_64.tar.gz
curl -fLO https://github.com/raydeoliveira/glassweave/releases/download/v0.2.1/SHA256SUMS.txt
sha256sum --ignore-missing -c SHA256SUMS.txt
tar -xzf glassweave-0.2.1-linux-x86_64.tar.gz
sudo install -m 0755 glassweave-0.2.1-linux-x86_64/glassweave /usr/local/bin/glassweave
```

To run the MCP server in a container, build the repository's [Dockerfile](https://github.com/raydeoliveira/glassweave/blob/main/Dockerfile) with `docker build --platform linux/amd64 -t glassweave .` and start it with `docker run -i --rm glassweave`. It runs `glassweave mcp` as user `nobody` in `debian:bookworm-slim`, with no access to host displays or cameras.

### Uninstall

```bash
brew uninstall glassweave
rm -rf ~/.config/glassweave
```

## Quick Start (Human + `--json` Agent Usage)

With GlassWeave installed, add the [agent instructions](SKILL.md) to your project for display profile lookup and lens-switch previews.

```sh
npx skills add raydeoliveira/glassweave
```

```bash
$ glassweave --version
glassweave 0.2.1 (commercial, arm64)

$ glassweave probe --fixture samsung-odyssey-3d --json
{"data":{"cameras":[{"id":"sim-uvc-0","is_external":true,"name":"Simulated UVC Eye Tracker (fixture:samsung-odyssey-3d)"}],"display_identity":{"manufacturer_code":"samsung","monitor_name":"Odyssey 3D G90XF","product_id_hex":"7412","vendor_id_hex":"4c2d"},"displays":[{"lens_mode":"2d","model":"Odyssey 3D G90XF","product_id_hex":"7412","vendor":"samsung","vendor_id_hex":"4c2d"}]},"error":null,"ok":true,"schema_version":1}

$ glassweave switch --mode 3d --fixture samsung --snapshot-dir /tmp/gw-snap --dry-run --json
{"data":{"applied":false,"confirmed":false,"display":{"lens_mode":"2d","model":"Odyssey 3D G90XF","product_id_hex":"7412","vendor":"samsung","vendor_id_hex":"4c2d"},"dry_run":true,"interrupted":false,"note":"Dry-run plan for Odyssey 3D G90XF: 2d -> 3d via ddc.","planned_frame_hex":"51 84 03 ea 00 01 53","previous_mode":"2d","rolled_back":false,"snapshot_path":"/tmp/gw-snap/lens_snapshot_4c2d_7412.json","target_mode":"3d","transport":"ddc","verified":false},"error":null,"ok":true,"schema_version":1}

$ glassweave restore --fixture samsung --snapshot-dir /tmp/gw-snap --dry-run --json
{"data":{"applied":false,"confirmed":false,"display":{"lens_mode":"2d","model":"Odyssey 3D G90XF","product_id_hex":"7412","vendor":"samsung","vendor_id_hex":"4c2d"},"dry_run":true,"interrupted":false,"note":"Dry-run plan for Odyssey 3D G90XF: write 2d via ddc. Nothing was written and the snapshot was kept.","planned_frame_hex":"51 84 03 ea 00 00 52","previous_mode":"2d","rolled_back":false,"snapshot_path":"/tmp/gw-snap/lens_snapshot_4c2d_7412.json","target_mode":"2d","transport":"ddc","verified":false},"error":null,"ok":true,"schema_version":1}

# UNIX composability: pipe calibrate optical_profile into eye-tracked weave.
# The dry run opens frame_sbs.png (a 1920x1080 full-SBS PNG) and checks it exactly as the real run would.
$ glassweave calibrate --vendor samsung --json \
  | glassweave weave --input frame_sbs.png --output woven.png --eye-coords 0,0,650,63,0,650 --dry-run --from-json - --json
{"data":{"delta_phase":0.25,"dry_run":true,"effective_phase":0.25,"elapsed_ms":0,"eye_height":1080,"eye_width":960,"gpu_name":"Apple M4 Max","in_layout":"full-sbs","input_path":"frame_sbs.png","media_artifact":{"eye_height":1080,"eye_width":960,"frames_processed":0,"out_layout":"lenticular","output_height":1080,"output_path":"woven.png","output_width":960},"out_layout":"lenticular","output_height":1080,"output_path":"woven.png","output_width":960},"error":null,"ok":true,"schema_version":1}
```

The dry runs above write nothing: `/tmp/gw-snap` and `woven.png` are not created. `delta_phase` is `31.5 / (2 * 63) * (650 / 650) = 0.25`: the eye midpoint is 31.5 mm right of centre at the Samsung profile's 650 mm viewing distance, with the default 63 mm zone pitch.

## Safety & Rollback

- **Pre-switch snapshot**: `switch` persists `lens_snapshot_<vid>_<pid>.json` atomically before any DDC/CI or USB-HID write, rejecting symbolic links via `lstat` (exit `4`). A second `switch` keeps an existing snapshot whose prior mode is `2d`.
- **Readback and rollback**: after the write, `switch` reads the lens back. If the readback differs or fails, it writes the previous mode back, up to 3 attempts 50 ms apart, and reports `ROLLBACK_FAILED` (exit `1`) when the previous mode still does not read back.
- **Non-TTY protection**: Refuses mutating `switch` calls in non-interactive pipelines without `--yes` (exit `2`).
- **Timed auto-revert (TTY only)**: at a terminal, `switch` waits up to `--confirm-timeout` seconds (default 15) for `y` + Enter and writes the previous mode back on timeout (exit `1`) or on `SIGINT`, `SIGTERM`, `SIGHUP` or `SIGQUIT` (exit `130`). Non-restarting `sigaction` handlers (`sa_flags = 0`) are installed before the lens write and stay installed until the rollback write has finished.
- **No auto-revert with `--yes` or MCP**: a switch confirmed by `--yes` or made through the MCP `switch_lens_mode` tool stays in 3D. Return to 2D with `glassweave restore --vendor <name>` or the MCP `restore_lens_mode` tool. Both default to `~/.config/glassweave/snapshots` (`--snapshot-dir` / `snapshot_dir` override it).
- **Explicit `restore`**: always writes the `2d` frame (a stored 3D mode is never replayed), reads the lens back and reports `verified` from that readback; it needs no Pro license. `restore --dry-run` writes nothing and keeps the snapshot.
- **Unverified descriptors**: a live `switch` or `restore` on a descriptor with `verified: false` exits `2` unless `--allow-unverified` (MCP: `allow_unverified: true`) is passed. Fixtures and `--sim` need no acknowledgement.
- **OS Permissions**: USB-HID requires macOS Input Monitoring; live UVC tracking requires Camera permission (`System Settings -> Privacy & Security`). Denied permissions return exit `4`. On Linux, DDC/CI needs read and write access to `/dev/i2c-*` (often through the `i2c` group) and USB-HID needs access to `/dev/hidraw*` (root or a udev rule); a denied open also exits `4`.

## Exit Codes & Discovery

- `0`: Success
- `1`: Runtime failure, confirmation-timeout rollback, `ROLLBACK_FAILED`, or a PNG write failure (`STORAGE_FAILURE`; an existing output file is left unchanged)
- `2`: Invalid usage, NaN/Inf/bounds error (`track --count` above 10,000, a calibrate range above 64 values), input the weave cannot use (missing file, odd-width half-SBS, full-SBS narrower or TAB shorter than 2 pixels, a side above 16,384 pixels), an existing `weave` output without `--yes` or a TTY, non-TTY `switch` without `--yes`, a live lens write on an unverified descriptor without `--allow-unverified`, or upstream `--from-json` `ok: false`
- `3`: Supported 3D display or UVC camera unavailable (default when no physical hardware is attached and no `--fixture`/`--sim` is given), or `weave` on Linux, which has no Metal renderer
- `4`: OS TCC permission denied, symlink rejected, or `weave` output directory not writable
- `5`: Pro license required/invalid (never emitted under `-DOSS_EDITION`)
- `130`: `SIGINT`/`SIGTERM`/`SIGHUP`/`SIGQUIT` received after the previous lens mode was written back

Run `glassweave` or `glassweave --help` for human CLI usage (`--help --json` wraps it in the JSON envelope), `glassweave --describe` for the JSON capability manifest, or `glassweave mcp` for stdio JSON-RPC 2.0 MCP tools.

## License & Security

- Binaries: [COMMERCIAL_LICENSE.md](COMMERCIAL_LICENSE.md) (Commercial Free Core + Polar.sh Pro, or MIT-ready open-source build with `-DOSS_EDITION`)
- This repository's documentation, packaging manifests, Dockerfile and skill files: [MIT License](LICENSE)
- Security policy: [SECURITY.md](SECURITY.md)
