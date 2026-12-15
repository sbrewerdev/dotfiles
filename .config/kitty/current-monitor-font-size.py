#!/usr/bin/env python3
import os
import json
import subprocess
import sys

YABAI = "/opt/homebrew/bin/yabai"
KITTEN = "/Applications/kitty.app/Contents/MacOS/kitten"

DEFAULT_FONT = "16"

DISPLAY_FONT_SIZES = {
    (2056, 1329): "21.2",
    (3840, 2160): "27.4",
    (3440, 1440): "24",
    (1080, 1920): "10",
    (1440, 2560): "14.6",
}

def run_json(command):
    output = subprocess.check_output(command, text=True, stderr=subprocess.PIPE)
    return json.loads(output)

try:
    current_display = run_json([YABAI, "-m", "query", "--displays", "--display"])

    frame = current_display["frame"]
    size = (round(frame["w"]), round(frame["h"]))

    font_size = DISPLAY_FONT_SIZES.get(size, DEFAULT_FONT)

    subprocess.run(
       [KITTEN, "@", "set-font-size", font_size], 
        check=True,
    )

except Exception as ex:
    print(f"Failed to set Kitty font size: {ex}", file=sys.stderr)
    sys.exit(1)
