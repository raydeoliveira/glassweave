# GlassWeave

GlassWeave prepares stereo images for 3D displays on Apple Silicon Macs and simulates lens switching on macOS and Linux. Check eye order and image shape in a browser before connecting hardware.

No 3D display? [GlassWeave Vista](#glassweave-vista-mac-app) is a Mac app that turns a photo into a live wallpaper with depth.

[如何测试 3D 显示器](docs/start.md#zh-cn) · [Cómo probar una pantalla 3D](docs/start.md#es) · [Como testar uma tela 3D](docs/start.md#pt-br) · [Comment tester un écran 3D](docs/start.md#fr) · [3D ディスプレイのテスト方法](docs/start.md#ja) · [3D-Bildschirm testen](docs/start.md#de) · [Как проверить 3D-монитор](docs/start.md#ru) · [3D 모니터 테스트 방법](docs/start.md#ko) · [اختبار شاشة ثلاثية الأبعاد](docs/start.md#ar)

## Test your 3D display without installing anything

[Open the stereo test in your browser](https://raydeoliveira.github.io/glassweave/) or [download the offline copy](https://github.com/raydeoliveira/glassweave/releases/download/v0.2.4/stereo-check.html). The same file comes with GlassWeave in the [examples folder](examples/stereo-check.html). The page draws a test pattern locally. It has no access to your files or display controls.

[![Full-SBS test chart with a green L, an orange R and matching alignment circles](examples/full-sbs.png)](examples/full-sbs.png)

Choose the same format on the page and the display. After switching the display to 3D, cover each eye in turn. **The left eye should see L and the right eye R.** If the letters are reversed, choose Swap eyes. If a circle looks oval in 3D, check the packing format and player scaling. All four corner marks should be visible.

| Display input | Choose on the page | PNG with 1920 × 1080 source views |
|---|---|---|
| [RayNeo Air 3s Pro](https://www.rayneo.com/blogs/news/rayneo-air-3s-pro-display-resolution-explained) or [XREAL One series](https://tutorials.xreal.com/docs/glasses/one-series/osd/3d-mode/) in Full SBS mode | Full SBS | [3840 × 1080](examples/full-sbs.png) |
| XREAL One series in Half SBS mode | Half SBS | 1920 × 1080, each view squeezed horizontally |
| Projector with vertically compressed top/bottom input | Half TAB | [1920 × 1080](examples/half-tab.png), 540 rows per eye |
| Player expecting full-height top/bottom | Full TAB | 1920 × 2160 |
| Display with line-interlaced input | Alternating rows | 1920 × 1080, first row left. Use native pixels with no resizing |

On an **Epson EH-TW7100**, match the projector’s side-by-side or top-and-bottom setting to the test image. Epson lists both formats in [South Africa](https://www.epson.co.za/projectors/home/entertainment/eh-tw7100-with-hc-lamp-warranty-v11h959040) and the [Middle East](https://www.epson-middleeast.com/en/projectors/home/entertainment/eh-tw7100-with-hc-lamp-warranty-v11h959040). The [PowerLite Home Cinema 750HD](https://files.support.epson.com/htmldocs/plhc750/plhc750ug7/source/product_info/concepts/projector_features_plhc750hd.html) also lists both.

These checks test the image format only. Check the accepted resolution and refresh rate in your model’s manual. The host, cable and player must supply that signal. A PNG cannot signal HDMI frame packing or activate a lens. We haven’t tested these devices in person.

## Try the free CLI

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
glassweave calibrate --vendor samsung --json
```

The simulated probe returns `Odyssey 3D G90XF`. All four built-in monitor profiles are unverified on physical hardware. The simulation makes no lens writes.

On an Apple Silicon Mac, save [full-sbs.png](examples/full-sbs.png) and run this in the download folder. The free red/cyan conversion produced a 1920 × 1080 PNG with GlassWeave 0.2.3 on an M4 Max.

```sh
glassweave weave --input full-sbs.png --out-layout dubois-anaglyph --output red-cyan.png --json
```

The browser can generate all five patterns on its own. GlassWeave 0.2.3 adds `half-tab` for two views squeezed vertically into one frame. Use `tab` for two full-height views. CLI rendering needs Metal. Linux supports probing and calibration.

On an Apple Silicon Mac, download [half-tab.png](examples/half-tab.png) and check the output dimensions before rendering.

```sh
glassweave weave --in-layout half-tab --input half-tab.png --out-layout full-sbs --output expanded.png --dry-run --json
```

The dry run reports 3840 × 1080 and leaves the output path untouched. The browser test and red/cyan export are free. To save a Full SBS image on an Apple Silicon Mac, get [GlassWeave Pro ($29 once)](https://buy.polar.sh/polar_cl_RVXA4XqANyC7aXm12WybluTFQ7u2cxvoClgln2MWxuk?utm_source=github&utm_medium=listing&utm_campaign=glassweave&utm_content=readme&utm_term=en). Buying a key won’t add a 3D mode to your display.

Have a key? Use the [current GitHub release](https://github.com/raydeoliveira/glassweave/releases/latest) and supply the key privately through `GLASSWEAVE_LICENSE_KEY`. Keep it out of prompts and shared configuration files.

If you need all four tools, the [$49 Spatial bundle](https://buy.polar.sh/polar_cl_KTtCY3iQC4bzjqp93aC6LCog8UZqzZzuDgkAs3BvF74?utm_source=github&utm_medium=listing&utm_campaign=spatial-bundle&utm_content=readme&utm_term=en) includes EdidSmith, xrctl, DepthPipe and GlassWeave. The four individual keys cost $106. StereoWeave is sold separately.

[Downloads](https://github.com/raydeoliveira/glassweave/releases) · [Agent setup](SKILL.md) · [MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.raydeoliveira%2Fglassweave/versions/latest)

[![raydeoliveira/glassweave MCP server](https://glama.ai/mcp/servers/raydeoliveira/glassweave/badges/score.svg)](https://glama.ai/mcp/servers/raydeoliveira/glassweave)

## GlassWeave Vista (Mac app)

[Try the moving scene in your browser](https://raydeoliveira.github.io/scoop-hardware/apps/vista.html). Drag across the lake to see the near trees move against the mountains. The demo works on a phone without a camera.

![A sunset over a mountain lake. Trees, sailboat and mountains drift at different speeds, so the drawing looks deep.](docs/vista/sunset-loop.webp)

GlassWeave Vista gives a JPEG, PNG or HEIC photo depth. Near and far parts drift slowly, or they follow the pointer. The app estimates depth from the main subject, and you can load your own depth map instead. It also comes with three landscapes, such as the one above.

Set the scene as a live wallpaper on one display and close the window. The wallpaper stays, and it comes back the next time you open Vista. You can remove it from Vista's menu bar icon or its Dock menu. To see it after every login, add Vista under **System Settings → General → Login Items**.

The wallpaper is free, and so is saving a 5-second MP4 loop or an interactive web page. Camera head tracking and side-by-side 3D need [GlassWeave Pro ($29 once)](https://buy.polar.sh/polar_cl_RVXA4XqANyC7aXm12WybluTFQ7u2cxvoClgln2MWxuk?utm_source=github&utm_medium=listing&utm_campaign=glassweave&utm_content=readme&utm_term=en). Your photos and the camera picture stay on the Mac.

[Download GlassWeave Vista 0.1.0](https://github.com/raydeoliveira/glassweave/releases/download/v0.2.4/GlassWeave-Vista-0.1.0-macos-arm64.zip) (0.9 MB). It needs an Apple Silicon Mac with macOS 14 or later. The interface comes in English, Spanish, Brazilian Portuguese, French, Japanese, Simplified Chinese and Arabic. We haven't tested camera tracking with a person yet.

Homebrew users can run `brew install --cask raydeoliveira/tap/glassweave-vista` instead.

macOS blocks the first launch because the app is not notarized by Apple. If you downloaded the ZIP, check it before you extract it. The result should be `fcfbabf1750727968dc2c219a0d2166ec2b5d87552480a90bbeb4124d0be4065`.

```sh
shasum -a 256 GlassWeave-Vista-0.1.0-macos-arm64.zip
```

Open the app once, then choose **Open Anyway** under **System Settings → Privacy & Security**.

## What It Does and Does Not Do

| Capability | Status | Notes / Requirements |
|---|---|---|
| 4-vendor optical table (`vendors`) | Implemented; descriptors unverified | Samsung Odyssey 3D, Acer SpatialLabs, ASUS Spatial Vision, Lenovo ThinkVision 27 3D. Every built-in entry reports `verified: false` and a `provenance` note in `vendors --json`; `<config-dir>/vendors.json` overrides use the same keys |
| DDC/CI & USB-HID lens switching (`switch`, `restore`) | Implemented, unverified on hardware | VESA DDC/CI (`0x37`, `0x6E`/`0x6F`, `0x51`, `0x50` XOR) via isolated `IOAVService*` SPI (`dlsym`), sent only to the display whose EDID vendor/product IDs match the descriptor, + `IOHIDDevice` matched by the descriptor's USB vendor/product IDs; `#if os(Linux)` `/dev/i2c-*` & `/dev/hidraw*` via `CGlassWeaveLinux` on Linux. Tested against fixtures, the simulator and fake ports only. A live write on an unverified descriptor needs `--allow-unverified` (MCP: `allow_unverified: true`) |
| UVC eye tracking (`track`) | Supported; live landmarks on macOS only | macOS `AVFoundation` + `Vision` `VNDetectFaceLandmarksRequest` (requires Camera TCC permission). Linux lists V4L2 cameras under `/dev/video*` but runs no landmark model, so eye positions come from `--eye-coords`, stdin JSONL, `GLASSWEAVE_UVC_TRACE` or `--fixture` there; `--count` is capped at 10,000 samples |
| Eye-tracked lenticular shaders (`weave`, `calibrate`) | Supported; `weave` on macOS only | On Linux `weave` exits `3` (`HARDWARE_UNAVAILABLE`) and `calibrate` runs. Runtime-compiled Metal MSL (`lenticular`, `row-interlaced`, `col-interlaced`, `checkerboard`, `full-sbs`, `half-sbs`, `tab`, `half-tab`, `dubois-anaglyph`), `shaders/lenticular.glsl`, `shaders/lenticular.wgsl`, CPU parity oracle. Eye-tracked phase shift = `x_mid / (2 * zone_pitch_mm) * (optimal_view_mm / z_mid)`; the 63 mm default zone pitch (`--zone-pitch-mm`) is an assumption, not a measured panel constant. `calibrate` sweeps pitch, slant and phase on a synthetic red/blue pair (at most 64 values per range); `optimal_view_mm` is passed through, not measured |
| Proprietary vendor firmware opcodes | Honest limit | Vendor 3D lens-toggle VCP/HID registers are undocumented publicly; clean-room defaults are provided and overridable via `--config-dir <dir>/vendors.json`. Always test with `--dry-run` first; a live write needs `--allow-unverified` until an entry says `"verified": true` |

## Install & Uninstall

The Homebrew package installs the macOS build on Apple Silicon with macOS Sonoma (14) or later, and the Linux build on x86_64 Linux with glibc 2.35 or later. Inspect the simulated Samsung Odyssey 3D display and camera.

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

The release page provides the macOS and Linux archives, the MCP bundle and SHA-256 checksums. The Mac binary uses an ad hoc signature and has no Apple notarization. [Version 0.2.4 downloads](https://github.com/raydeoliveira/glassweave/releases/tag/v0.2.4)

### Linux (x86_64)

The Linux build needs glibc 2.35 or later (Ubuntu 22.04+, Debian 12+) and libcurl 4. Every command except `weave` runs; `weave` needs Metal and exits `3`.

```sh
sudo apt-get install -y libcurl4   # Debian and Ubuntu
curl -fLO https://github.com/raydeoliveira/glassweave/releases/download/v0.2.4/glassweave-0.2.4-linux-x86_64.tar.gz
curl -fLO https://github.com/raydeoliveira/glassweave/releases/download/v0.2.4/SHA256SUMS.txt
sha256sum --ignore-missing -c SHA256SUMS.txt
tar -xzf glassweave-0.2.4-linux-x86_64.tar.gz
sudo install -m 0755 glassweave-0.2.4-linux-x86_64/glassweave /usr/local/bin/glassweave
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
glassweave 0.2.4 (commercial, arm64)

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
- `2`: Invalid usage, NaN/Inf/bounds error (`track --count` above 10,000, a calibrate range above 64 values), input the weave cannot use (missing file, odd-width half-SBS, odd-height half-TAB, full-SBS narrower or TAB shorter than 2 pixels, a side above 16,384 pixels), an existing `weave` output without `--yes` or a TTY, non-TTY `switch` without `--yes`, a live lens write on an unverified descriptor without `--allow-unverified`, or upstream `--from-json` `ok: false`
- `3`: Supported 3D display or UVC camera unavailable (default when no physical hardware is attached and no `--fixture`/`--sim` is given), or `weave` on Linux, which has no Metal renderer
- `4`: OS TCC permission denied, symlink rejected, or `weave` output directory not writable
- `5`: Pro license required/invalid
- `130`: `SIGINT`/`SIGTERM`/`SIGHUP`/`SIGQUIT` received after the previous lens mode was written back

Run `glassweave` or `glassweave --help` for human CLI usage (`--help --json` wraps it in the JSON envelope), `glassweave --describe` for the JSON capability manifest, or `glassweave mcp` for stdio JSON-RPC 2.0 MCP tools.

## License & Security

- [Commercial license for the binaries](https://github.com/raydeoliveira/glassweave/blob/main/COMMERCIAL_LICENSE.md)
- [MIT license for the public repository’s documentation, packaging manifests, Dockerfile, examples and skill files](https://github.com/raydeoliveira/glassweave/blob/main/LICENSE)
- Security policy: [SECURITY.md](SECURITY.md)
