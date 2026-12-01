# documentality's own recipes, added to the gate by the template's justfile (README, "Extending").

# The tests are those of the documentation gate (docsys.yaml): scripts/check.py, not a pytest suite.
# DOCSYS_DEVSHELL=1 tells it the devShell's tools are already on the PATH.
project-test:
    DOCSYS_DEVSHELL=1 uv run --locked python scripts/check.py
