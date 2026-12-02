#!/usr/bin/env bash
set -euo pipefail

readonly REPO="rcruzper/qmk_userspace"
readonly HEX_NAME="keebio_iris_rev6_rcruzper.hex"
readonly MCU="atmega32u4"
readonly RELEASE="${1:-latest}"
readonly DOWNLOAD_DIR="$(mktemp -d)"
trap 'rm -rf "$DOWNLOAD_DIR"' EXIT

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Error: '$1' is not installed. Install it with: $2" >&2
    exit 1
  fi
}

bootloader_present() {
  dfu-programmer "$MCU" get >/dev/null 2>&1
}

wait_for_bootloader() {
  printf 'Waiting for the bootloader'
  until bootloader_present; do
    printf '.'
    sleep 1
  done
  echo ' found.'
}

# A half that stays in the bootloader after the reset must not be taken for the next half.
wait_until_bootloader_gone() {
  while bootloader_present; do
    sleep 1
  done
}

flash_connected_half() {
  local hex_file="$1"
  wait_for_bootloader
  dfu-programmer "$MCU" erase --force
  dfu-programmer "$MCU" flash "$hex_file"
  dfu-programmer "$MCU" reset
  wait_until_bootloader_gone
}

main() {
  require_command gh "brew install gh"
  require_command dfu-programmer "brew install dfu-programmer"

  echo "Downloading $HEX_NAME from release '$RELEASE'..."
  gh release download "$RELEASE" -R "$REPO" -p "$HEX_NAME" -D "$DOWNLOAD_DIR"
  local hex_file="$DOWNLOAD_DIR/$HEX_NAME"

  echo
  echo "CAUTION: remove power before you touch the cable between the halves."
  echo "  1. Unplug the USB."
  echo "  2. Unplug the cable between the two halves."
  read -r -p "Press Enter when both cables are unplugged."

  echo
  echo "== Left half =="
  echo "  1. Plug the USB into the left half only."
  echo "  2. Press the reset button, or hold NAV (center left thumb) and press the bottom-left key."
  flash_connected_half "$hex_file"

  echo
  echo "== Right half =="
  echo "  1. Unplug the USB from the left half."
  echo "  2. Plug the USB into the right half only."
  echo "  3. Press the reset button (the BOOT key is on the left half)."
  flash_connected_half "$hex_file"

  echo
  echo "Done. Unplug the USB, connect the cable between the halves and plug in the USB."
  echo "Test one key on each side."
}

main
