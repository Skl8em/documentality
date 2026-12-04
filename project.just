# documentality's own recipes, added to the gate by the template's justfile (README, "Extending").

# The tests are those of the documentation gate: `docsys check` runs the checks and
# the tools docsys.yaml configures (codifying/gate.md).
project-test:
    uv run --locked docsys check
