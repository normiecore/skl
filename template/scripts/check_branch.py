"""Says whether a build may be made from here: from main, or from a branch called release/... for a mend of what testers have.

    python3 scripts/check_branch.py        run by the TestFlight workflow, which has just run every test on this commit
"""
import os
import re

ref = os.environ["GITHUB_REF"]
if not re.fullmatch(r"refs/heads/(main|release/[\w.-]+)", ref):
    raise SystemExit(f"::error::Builds are made from main, or from a branch called release/... for a mend. This is {ref}.")
print("A build may be made from " + ref.removeprefix("refs/heads/"))
