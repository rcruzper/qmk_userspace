# Iris rev6 — my QMK configuration

Keymap for the Keebio Iris rev6. CI builds the firmware and publishes the `.hex`
in the releases of this repository.

| Item | Value |
|---|---|
| Keyboard | `keebio/iris/rev6` |
| Keymap | `rcruzper` |
| MCU | ATmega32U4 |
| Bootloader | `atmel-dfu` |
| QMK | pinned in `.github/workflows/build_binaries.yaml` |

## Layers

The diagrams show the 42-key layout: 3 rows of 6 keys and 3 thumb keys on each half.

| Symbol | Meaning |
|---|---|
| `[X]` | Hold to use layer X |
| `·` | Transparent: the key of the layer below is used |
| `▓▓▓` | The key that you hold to use this layer |
| `⌃ ⌥ ⌘ ⇧` | Home row mods: tap for the letter, hold for the modifier |

On NAV and NUM the left half is transparent, so the home row mods work with the
arrows and the digits. For example, `⌘ 1` is NUM + `D` + `1`.

### DEF: base layer

```text
┌─────┬─────┬─────┬─────┬─────┬─────┐     ┌─────┬─────┬─────┬─────┬─────┬─────┐
│ Tab │  Q  │  W  │  E  │  R  │  T  │     │  Y  │  U  │  I  │  O  │  P  │ Bksp│
├─────┼─────┼─────┼─────┼─────┼─────┤     ├─────┼─────┼─────┼─────┼─────┼─────┤
│ Esc │  A⌃ │  S⌥ │  D⌘ │  F⇧ │  G  │     │  H  │  J⇧ │  K⌘ │  L⌥ │  ;⌃ │  '  │
├─────┼─────┼─────┼─────┼─────┼─────┤     ├─────┼─────┼─────┼─────┼─────┼─────┤
│Shift│  Z  │  X  │  C  │  V  │  B  │     │  N  │  M  │  ,  │  .  │  /  │ Caps│
└─────┴─────┴─────┴─────┴─────┴─────┘     └─────┴─────┴─────┴─────┴─────┴─────┘
                  ┌─────┬─────┬─────┐     ┌─────┬─────┬─────┐
                  │[NUM]│[NAV]│Enter│     │Space│[SYM]│ Del │
                  └─────┴─────┴─────┘     └─────┴─────┴─────┘
```

### NAV: F keys and arrows

```text
┌─────┬─────┬─────┬─────┬─────┬─────┐     ┌─────┬─────┬─────┬─────┬─────┬─────┐
│ F12 │  F1 │  F2 │  F3 │  F4 │  F5 │     │  F6 │  F7 │  F8 │  F9 │ F10 │ F11 │
├─────┼─────┼─────┼─────┼─────┼─────┤     ├─────┼─────┼─────┼─────┼─────┼─────┤
│  ·  │  ·  │  ·  │  ·  │  ·  │  ·  │     │  ←  │  ↓  │  ↑  │  →  │  ·  │  ·  │
├─────┼─────┼─────┼─────┼─────┼─────┤     ├─────┼─────┼─────┼─────┼─────┼─────┤
│ Boot│  ·  │  ·  │  ·  │  ·  │  ·  │     │  ·  │  ·  │  ·  │  ·  │  ·  │  ·  │
└─────┴─────┴─────┴─────┴─────┴─────┘     └─────┴─────┴─────┴─────┴─────┴─────┘
                  ┌─────┬─────┬─────┐     ┌─────┬─────┬─────┐
                  │  ·  │ ▓▓▓ │  ·  │     │  ·  │  ·  │  ·  │
                  └─────┴─────┴─────┘     └─────┴─────┴─────┘
```

### SYM: symbols

```text
┌─────┬─────┬─────┬─────┬─────┬─────┐     ┌─────┬─────┬─────┬─────┬─────┬─────┐
│  ·  │  <  │  [  │  {  │  (  │  ~  │     │  ·  │  )  │  }  │  ]  │  >  │  ·  │
├─────┼─────┼─────┼─────┼─────┼─────┤     ├─────┼─────┼─────┼─────┼─────┼─────┤
│  ·  │  -  │  +  │  =  │  _  │  `  │     │  ·  │  \  │  |  │  ·  │  :  │  "  │
├─────┼─────┼─────┼─────┼─────┼─────┤     ├─────┼─────┼─────┼─────┼─────┼─────┤
│  ·  │  !  │  @  │  #  │  $  │  %  │     │  ^  │  &  │  *  │  ·  │  ?  │  ·  │
└─────┴─────┴─────┴─────┴─────┴─────┘     └─────┴─────┴─────┴─────┴─────┴─────┘
                  ┌─────┬─────┬─────┐     ┌─────┬─────┬─────┐
                  │  ·  │  ·  │  ·  │     │  ·  │ ▓▓▓ │  ·  │
                  └─────┴─────┴─────┘     └─────┴─────┴─────┘
```

### NUM: numbers and media

```text
┌─────┬─────┬─────┬─────┬─────┬─────┐     ┌─────┬─────┬─────┬─────┬─────┬─────┐
│  ·  │ Prev│ Play│ Next│  ·  │  ·  │     │  ·  │  7  │  8  │  9  │  ·  │  ·  │
├─────┼─────┼─────┼─────┼─────┼─────┤     ├─────┼─────┼─────┼─────┼─────┼─────┤
│  ·  │  ·  │  ·  │  ·  │  ·  │  ·  │     │  ·  │  4  │  5  │  6  │  ·  │  ·  │
├─────┼─────┼─────┼─────┼─────┼─────┤     ├─────┼─────┼─────┼─────┼─────┼─────┤
│  ·  │ Stop│ Vol-│ Vol+│ Mute│  ·  │     │  ·  │  1  │  2  │  3  │  ·  │  ·  │
└─────┴─────┴─────┴─────┴─────┴─────┘     └─────┴─────┴─────┴─────┴─────┴─────┘
                  ┌─────┬─────┬─────┐     ┌─────┬─────┬─────┐
                  │ ▓▓▓ │  ·  │  ·  │     │  ·  │  0  │  ·  │
                  └─────┴─────┴─────┘     └─────┴─────┴─────┘
```

## Releases

- `latest`: always the most recent build of `main`.
- `vN-<commit>`: one per push to `main`. Use them to roll back.

## Flashing

You need `dfu-programmer`:

```bash
brew install dfu-programmer
```

Each half has its own MCU. **You must flash both** with the same file.
The hardware decides which hand is which, not the firmware.

### 1. Download

```bash
cd ~/Downloads
gh release download latest -R rcruzper/qmk_userspace
```

### 2. Separate the halves

> **CAUTION:** remove power before you touch the cable between the halves.

1. Unplug the USB.
2. Unplug the cable between the two halves.
3. Plug the USB into the left half only.

### 3. Enter the bootloader

- Press the reset button on the board once, **or**
- hold the center left thumb key (NAV layer) and press the bottom-left key.

### 4. Check and flash

```bash
dfu-programmer atmega32u4 get     # if it says "no device present", repeat step 3
dfu-programmer atmega32u4 erase --force
dfu-programmer atmega32u4 flash keebio_iris_rev6_rcruzper.hex
dfu-programmer atmega32u4 reset
```

### 5. Repeat on the right half

Unplug the USB, plug it into the right half and repeat steps 3 and 4.
The BOOT key is on the left half: for this half use the reset button.

### 6. Reconnect

Unplug the USB, connect the cable between the halves and plug in the USB.
Test one key on each side.

