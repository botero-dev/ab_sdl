#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

DEST="content/sample"
mkdir -p "$DEST"

# Pin to the optimized Khronos revision (pixel-identical to the originals).
KHRONOS_REV="8effe0d0d15650e58dcdc3ea310dae404d6a0b6c"
KHRONOS_RAW="https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/${KHRONOS_REV}"

fetch() {
	local url="$1"
	local output="$2"

	if [[ -s "$output" ]]; then
		printf 'Already present: %s\n' "$output"
		return
	fi

	printf 'Downloading: %s\n' "$output"
	curl --fail --location --retry 3 --continue-at - --output "$output" "$url"
}

# Khronos glTF Sample Assets
fetch \
	"$KHRONOS_RAW/Models/AlphaBlendModeTest/glTF-Binary/AlphaBlendModeTest.glb" \
	"$DEST/AlphaBlendModeTest.glb"

fetch \
	"$KHRONOS_RAW/Models/DamagedHelmet/glTF-Binary/DamagedHelmet.glb" \
	"$DEST/damaged_helmet.glb"

# Poly Haven HDRI
fetch \
	"https://dl.polyhaven.org/file/ph-assets/HDRIs/hdr/1k/empty_play_room_1k.hdr" \
	"$DEST/empty_play_room_1k.hdr"

printf 'Sample assets ready in %s\n' "$DEST"
