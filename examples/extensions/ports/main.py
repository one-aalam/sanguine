"""Lists programs listening on a port. Only Python's standard library is used."""
import json
import os
import signal
import subprocess
import sys


def rows():
    # -F prints one field to a line, which survives any program name.
    out = subprocess.run(
        ["/usr/sbin/lsof", "-nP", "-iTCP", "-sTCP:LISTEN", "-Fpcn"],
        capture_output=True, text=True,
    ).stdout
    pid = name = ""
    seen = set()
    for line in out.splitlines():
        kind, value = line[:1], line[1:]
        if kind == "p":
            pid = value
        elif kind == "c":
            name = value
        elif kind == "n":
            port = value.rsplit(":", 1)[-1]
            if port.isdigit() and (pid, port) not in seen:
                seen.add((pid, port))
                yield int(port), pid, name


def item(port, pid, name):
    address = f"localhost:{port}"
    return {
        "id": f"{port}-{pid}",
        "title": f"{port}",
        "subtitle": name,
        "keywords": name,
        "accessory": f"pid {pid}",
        "icon": "network",
        "actions": [
            {"title": "Open in Browser", "type": "url", "value": f"http://{address}"},
            {"title": "Copy Address", "type": "copy", "value": address},
            {"title": f"Stop {name}", "type": "run", "value": f"stop:{pid}", "confirm": True},
        ],
    }


def main():
    request = json.loads(sys.argv[1])
    reply = {}
    action = request.get("action", "")
    if action.startswith("stop:"):
        try:
            os.kill(int(action[5:]), signal.SIGTERM)
            reply["message"] = "Asked it to stop."
        except (ProcessLookupError, PermissionError) as problem:
            reply["error"] = f"Couldn't stop it: {problem.strerror}."
            print(json.dumps(reply))
            return
    reply["items"] = [item(*r) for r in sorted(rows())]
    print(json.dumps(reply))


main()
