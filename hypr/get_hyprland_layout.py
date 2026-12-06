import subprocess

cmd = "hyprctl devices -j"

try:
    current_layout = subprocess.check_output(cmd, shell=True, text=True).strip()
    if "Rus" in current_layout[2785:2797]:
        print("RU")
    else:
        print("US")
except Exception:
    current_layout = "Err"


