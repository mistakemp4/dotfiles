#!/usr/bin/env python3
# focus spotify, else launch it
import json
import os
import subprocess

windows = json.loads(subprocess.check_output(["niri", "msg", "--json", "windows"]))
win = next((w for w in windows if (w["app_id"] or "").lower() == "spotify"), None)

if win:
    subprocess.run(["niri", "msg", "action", "focus-window", "--id", str(win["id"])], check=True)
else:
    os.execvp("spotify", ["spotify"])
