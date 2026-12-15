#!/usr/bin/env python3
import subprocess

DEFAULT_FONT = "20"

MONITOR_FONT_SIZES = {
    "LG ULTRAGEAR+": "23",
    "U32J59x": "21.2",
    "MSI G273CQ": "18",
}

out = subprocess.check_output(
    ["system_profiler", "SPDisplaysDataType"],
    text=True,
    stderr=subprocess.DEVNULL,
)

current_display = None
main_display = None

IGNORE_PREFIXES = (
    "Resolution",
    "UI Looks",
    "Display Type",
    "Mirror",
    "Online",
    "Rotation",
    "Connection Type",
    "Automatically Adjust Brightness",
)

for line in out.splitlines():
    stripped = line.strip()

    # Detect display section headers
    if stripped.endswith(":") and not stripped.startswith(IGNORE_PREFIXES):
        current_display = stripped.rstrip(":")

    # Detect which display is primary
    if stripped == "Main Display: Yes" and current_display:
        main_display = current_display
        break

font_size = MONITOR_FONT_SIZES.get(main_display, DEFAULT_FONT)

print(f"font_size {font_size}")
