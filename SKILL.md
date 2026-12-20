---
name: glassweave
description: >-
  Eye-tracked glasses-free 3D CLI and MCP server with optical profiles for Samsung Odyssey 3D,
  Acer SpatialLabs, ASUS Spatial Vision, and Lenovo ThinkVision 27 3D. Use when
  probing 3D monitors, switching 2D/3D lenticular lenses over DDC/CI or USB-HID with
  snapshot, readback and rollback (timed auto-revert only at a TTY; agents call restore),
  reading UVC eye-tracking coordinates, calibrating optical profiles, or rendering
  eye-tracked lenticular/interlaced/SBS/TAB/anaglyph frames.
---

# Skill: GlassWeave (`glassweave`)

## Install & Discovery

The v0.2.4 CLI and MCP bundle run on Apple Silicon with macOS 14+. The x86_64 Linux CLI needs glibc 2.35+ and libcurl 4. It supports every command except the Metal-only `weave`. DDC/CI and HID use `/dev/i2c-*` and `/dev/hidraw*` on Linux. Physical lens controls depend on the monitor and its firmware. [Release downloads](https://github.com/raydeoliveira/glassweave/releases/tag/v0.2.4)

```bash
brew install raydeoliveira/tap/glassweave
glassweave --describe
```

## Safe Lens Switch Workflow
1. Probe displays and cameras (read-only):
   ```bash
   glassweave probe --json
   glassweave vendors --json
   ```
2. Dry-run the switch (no lens traffic, no snapshot written):
   ```bash
   glassweave switch --mode 3d --vendor samsung --dry-run --json
   ```
3. Switch the lens.
   - Agents and scripts (no TTY): `--yes` is required. After a verified switch nothing reverts it automatically, so the caller must run step 4 when done:
     ```bash
     glassweave switch --mode 3d --vendor samsung --yes --json
     ```
   - A person at a terminal: the switch waits up to `--confirm-timeout` seconds for `y` + Enter and writes the previous mode back on timeout or on `SIGINT`/`SIGTERM`/`SIGHUP`/`SIGQUIT`. Without a TTY and without `--yes` it exits `2`:
     ```bash
     glassweave switch --mode 3d --vendor samsung --confirm-timeout 15
     ```
4. Return to 2D. `restore` always writes the 2d frame, reads it back, and needs no license:
   ```bash
   glassweave restore --vendor samsung --json
   ```

On a real monitor the four built-in descriptors are unverified (`vendors --json` shows `verified: false`), so a live `switch` or `restore` exits `2` until the user agrees and you add `--allow-unverified` to both commands. Fixtures and `--sim` need no flag. A failed rollback reports `ROLLBACK_FAILED` (exit `1`); run step 4 again.

## Eye Tracking, Calibration & Lenticular Weaving
- Confirm the packing format before rendering. `tab` stacks two full-height views. For a vertically compressed pair, use `half-tab` only when it appears in `glassweave --help` or the MCP tool schema. This option first shipped in 0.2.3. With 1920 × 1080 input in `half-tab`, a dry run to `full-sbs` should report 3840 × 1080. Rendering uses Metal on macOS. Output other than Dubois anaglyph requires Pro in the commercial edition.
- Calibrate `lens_pitch`, `lens_slant` and `lens_phase` on a synthetic pair (`optimal_view_mm` is passed through from the vendor profile or `--optimal-view-mm`, not measured) and pipe into `weave`. Add `--dry-run` to check the input and output geometry first, and `--yes` to replace an existing `woven.png`:
  ```bash
  glassweave calibrate --vendor samsung --json \
    | glassweave weave --input frame_sbs.png --out-layout lenticular --eye-coords 0,0,650,63,0,650 --output woven.png --from-json - --json
  ```
- Eye-tracked phase shift is `x_mid / (2 * zone_pitch_mm) * (optimal_view_mm / z_mid)`. The 63 mm default zone pitch (`--zone-pitch-mm`) is an assumption, not a measured panel constant.
- Stream deterministic eye-tracking trace (`sweep`, `lost-face`, `center`) or UVC camera samples:
  ```bash
  glassweave track --fixture sweep --stream
  ```

## Native MCP Mode
Run `glassweave mcp` over stdio (JSON-RPC 2.0, `protocolVersion: 2025-03-26`, batches accepted) to invoke `probe_lenticular_displays`, `list_vendor_profiles`, `solve_lenticular_calibration`, `switch_lens_mode`, `restore_lens_mode` and `weave_lenticular_frame`. The last three default to `dry_run: true`.
- `switch_lens_mode` arms no auto-revert. Call `restore_lens_mode` with the same `snapshot_dir` to return to 2D. Both default to the CLI's directory (`glassweave mcp --snapshot-dir`, else `~/.config/glassweave/snapshots`), so `glassweave restore` also undoes an MCP switch.
- Live writes on an unverified descriptor need `allow_unverified: true` on both lens tools.
- `weave_lenticular_frame` replaces an existing file only with `overwrite: true`. `zone_pitch_mm` (default 63) sets the eye-tracked phase scale for it and for `solve_lenticular_calibration`.

## Exit Codes
- `0` ok | `1` runtime failure, timeout rollback or `ROLLBACK_FAILED` | `2` invalid usage/validation/upstream error, non-TTY `switch` without `--yes`, unverified descriptor without `--allow-unverified` | `3` hardware unavailable | `4` permission/TCC/symlink denied or unwritable output directory | `5` Pro license required (`glassweave license activate --key <KEY>`) | `130` `SIGINT`/`SIGTERM`/`SIGHUP`/`SIGQUIT` after the previous lens mode was written back
