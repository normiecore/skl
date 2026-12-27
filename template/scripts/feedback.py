"""Opens an issue here for each thing testers sent through TestFlight, so that nobody has to pass it on.

    python3 scripts/feedback.py        run every few hours by the Feedback workflow

Asks Apple for no name or address of a tester. Pictures stay in App Store Connect, behind the link in the issue. Only for a
private repository: what people wrote is theirs. An issue that was opened before is known by the mark at its end.
"""
import json
import os
import urllib.parse
import urllib.request

from friends_beta import Apple, find_app

KINDS = {"betaFeedbackScreenshotSubmissions": "Feedback", "betaFeedbackCrashSubmissions": "Crash"}
NEWEST = 50


def github(path, body=None):
    request = urllib.request.Request(
        f"https://api.github.com/repos/{os.environ['GITHUB_REPOSITORY']}/{path}".rstrip("/"), data=json.dumps(body).encode() if body else None,
        headers={"Accept": "application/vnd.github+json", "Authorization": "Bearer " + os.environ["GITHUB_TOKEN"]})
    with urllib.request.urlopen(request, timeout=45) as response:
        return json.load(response)


def known():
    """Every mark there is, in open and closed issues."""
    marks, page = "", 1
    while True:
        found = github(f"issues?labels=testers&state=all&per_page=100&page={page}")
        marks += "\n".join(issue.get("body") or "" for issue in found)
        if len(found) < 100:
            return marks
        page += 1


def issue(kind, one, builds, app):
    """The title and the text of an issue for one thing a tester sent."""
    said = one["attributes"]
    build = ((one.get("relationships") or {}).get("build") or {}).get("data") or {}
    words = (said.get("comment") or "").strip()
    first = words.splitlines()[0][:70] if words else "no words"
    quoted = "\n".join("> " + line for line in words.splitlines()) or "(No words.)"
    return f"{kind}: {first}", (
        f"{quoted}\n\nBuild {builds.get(build.get('id'), 'unknown')}, {said.get('deviceModel') or 'some phone'}, iOS {said.get('osVersion') or 'unknown'}, "
        f"{said['createdDate'][:16].replace('T', ' ')} UTC. Pictures and reports are in "
        f"[App Store Connect](https://appstoreconnect.apple.com/apps/{app['id']}/testflight/screenshots).\n\n"
        "**Before closing:** what were they trying to do? What else has the same fault? Which cheap check would have caught it? "
        f"Then a line in docs/TESTERS.md.\n\n<!-- apple:{one['id']} -->")


def main():
    if not github("")["private"]:
        raise SystemExit("::error::This repository is public, and what testers wrote isn't. Nothing was fetched.")
    apple = Apple()
    app = find_app(apple)
    marks, new = known(), 0
    for path, kind in KINDS.items():
        query = {"sort": "-createdDate", "limit": NEWEST, "include": "build", "fields[builds]": "version"}
        answer = apple(f"apps/{app['id']}/{path}?" + urllib.parse.urlencode(query))
        builds = {x["id"]: x["attributes"]["version"] for x in answer.get("included", []) if x["type"] == "builds"}
        for one in reversed(answer["data"]):
            if f"apple:{one['id']} " not in marks:
                title, body = issue(kind, one, builds, app)
                github("issues", {"title": title, "body": body, "labels": ["testers"]})
                new += 1
    print(f"{new} new")


if __name__ == "__main__":
    main()
