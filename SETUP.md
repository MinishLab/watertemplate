# Setting up a project from this template

These instructions are for an agent turning this template into a new project. Follow them in order.

## 1. Collect the inputs

Ask the user for anything below that they have not already given:

| Placeholder   | Meaning                                         | Example                          |
|---------------|-------------------------------------------------|----------------------------------|
| `PACKAGE`     | Project name, used for PyPI and the GitHub repo | `model2vec`, `my-tool`           |
| `DESCRIPTION` | One-line description of the project             | `Fast static embeddings`         |
| `NAME`        | Author name                                     | `The Minish Lab`                 |
| `EMAIL`       | Author email (must be a valid address)          | `info@example.com`               |
| GitHub owner  | Organization or user that owns the repo         | `MinishLab` (the default)        |

Also ask:

- **Will the project be released to PyPI?** Some projects are never released.
- **Should test coverage be uploaded to Codecov?**

Derive the import name from the project name: lowercase it and replace `-` and `.` with `_`. For example `my-tool` gives `my_tool`. The import name must be a valid Python identifier. If the project name has no `-` or `.`, both names are the same.

## 2. Rename the GitHub directory

```bash
git mv DOT_github .github
```

Use plain `mv` if the directory is not tracked by git.

## 3. Rename the package directory

```bash
git mv PACKAGE <import_name>
```

## 4. Replace the placeholders

Replace every occurrence of `PACKAGE`, using the import name or the project name depending on where it appears:

| File                           | Occurrence                                    | Replace with  |
|--------------------------------|-----------------------------------------------|---------------|
| `pyproject.toml`               | `name = "PACKAGE"`                            | project name  |
| `pyproject.toml`               | `PACKAGE` in the `[project.urls]` URLs         | repo name     |
| `pyproject.toml`               | `packages = ["PACKAGE"]`                      | import name   |
| `pyproject.toml`               | `PACKAGE.version.__version__`                 | import name   |
| `pyproject.toml`               | `--cov=PACKAGE`                               | import name   |
| `Makefile`                     | every `PACKAGE/`                              | import name   |
| `.pre-commit-config.yaml`      | `args: [PACKAGE/]` in the mypy hook           | import name   |
| `.github/workflows/ci.yaml`    | `--source=PACKAGE`                            | import name   |
| `tests/test_version.py`        | `from PACKAGE.version import ...`             | import name   |

Then fill in the remaining placeholders in `pyproject.toml`:

- `description = "DESCRIPTION"`
- `authors = [{name = "NAME", email = "EMAIL"}]`
- If the GitHub owner is not `MinishLab`, change it in the three `[project.urls]` entries.

When you are done, this must print nothing:

```bash
grep -rnE "PACKAGE|DESCRIPTION|\"NAME\"|\"EMAIL\"|DOT_github" --exclude-dir=.git --exclude=SETUP.md .
```

## 5. Remove unused workflows

- If the project will not be released, delete `.github/workflows/release.yaml`.
- If coverage will not be uploaded to Codecov, delete the `Upload results to Codecov` step from `.github/workflows/ci.yaml`.

## 6. Update the LICENSE and README

- In `LICENSE`, set the copyright line to the current year and the copyright holder the user gave (by default the author name).
- Write a short `README.md` with at least the project name as a heading and the description. If the project will be released, add installation instructions (`pip install <project name>`).

## 7. Install and verify

```bash
make install
make lint
make typecheck
make test
```

All four must succeed. This also creates `uv.lock`. Keep it: the pre-commit mypy hook runs `uv run --frozen`, which needs the lockfile. If a step fails, fix the cause rather than loosening the configuration.

## 8. Clean up

- Delete this file (`SETUP.md`).
- Do not commit or push unless the user asks you to.
- Tell the user which values you used and anything you had to change beyond these steps.

Remind the user of the manual steps that apply, which you cannot do from the repository:

- If coverage is uploaded to Codecov: add a `CODECOV_TOKEN` secret to the GitHub repo.
- If the project will be released: create a `release` environment in the GitHub repo and configure PyPI trusted publishing for the `release.yaml` workflow.
