# Keychron K1 Ultra 8K: whole-keyboard color per layer

Custom build of Keychron's own ZMK firmware (branch `rtl8762g`, firmware v1.0.1)
for the **Keychron K1 Ultra 8K (ANSI)**. The entire keyboard lights up in a fixed
color depending on the active layer. Works over USB, 2.4 GHz and Bluetooth, because
it runs in the firmware itself.

| Layer | Default use | Color |
|---|---|---|
| 0 | Mac | red |
| 1 | Mac Fn | green |
| 2 | Windows | white |
| 3 | Windows Fn | blue |

Caps Lock and the battery/pairing indicators stay visible on top of the color.
Brightness follows the normal backlight brightness; backlight off stays off.

> Personal project, no warranty. Flashing custom firmware is at your own risk.
> Recovery: flash the official firmware via launcher.keychron.com > Firmware Update.

## What changed

- `app/src/rgb/rgb_matrix.c`: `layer_rgb_render()` fills the matrix with the color of
  the highest active layer, after the effect renders and before the lock indicators.
- `app/boards/shields/keychron_k1_ultra_ansi/layer_rgb_colors.h`: the color table
  (`{hue, saturation}`, 0-255). Layers past the end of the table keep the normal effect.
- `app/boards/shields/keychron/Kconfig.shield`: `CONFIG_KEYCHRON_LAYER_RGB`, selected
  by the K1 Ultra ANSI shield.

## Build (Windows, Docker Desktop)

```powershell
.\layer-rgb\setup.ps1   # once: Zephyr + modules into Docker volumes
.\layer-rgb\build.ps1   # ~15 min -> layer-rgb\output\keychron_k1_ultra_ansi_layer_rgb.bin
```

`setup.ps1` works around GitHub rejecting anonymous git protocol v2 fetches from
inside Docker: it uses protocol v1 and fetches anything still missing with the
host's git.

## Flash

```powershell
.\layer-rgb\flash.ps1   # serves the flasher on http://localhost:8765/flasher/
```

1. Connect the keyboard by USB cable (cable mode).
2. Open http://localhost:8765/flasher/ in Chrome or Edge, click **Connect & identify**
   and pick the "K1 Ultra 8K" device.
3. Choose the `.bin` from `layer-rgb\output` and click **Flash firmware**.

The flasher is a copy of [naaraxi/zmk](https://github.com/naaraxi/zmk)'s WebHID
flasher (MIT, see `flasher/LICENSE`) with the K1 Ultra 8K ANSI (`KCZKK18K`) added to
its list of allowed models. The image is staged and CRC-verified on the device
before it is activated.

Keychron Launcher keeps working for remapping and lighting. Do not run a Launcher
firmware update unless you want to go back to stock.
