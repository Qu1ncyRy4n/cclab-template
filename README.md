# cclab-template

Starting point for a lab analysis project: Python, notebooks, shared code, and a paper folder.
Works on Windows, macOS and Linux.

## Start a project

1. On GitHub, press **Use this template** and create your repository.
2. Clone it.
3. Install [uv](https://docs.astral.sh/uv/) once per machine:

   ```sh
   # Windows (PowerShell)
   winget install --id=astral-sh.uv -e

   # macOS / Linux
   curl -LsSf https://astral.sh/uv/install.sh | sh
   ```

4. In the project folder:

   ```sh
   uv sync
   ```

   This downloads the right Python and every package into `.venv`. Nothing else to install.

## Daily use

```sh
uv run jupyter lab               # notebooks in the browser
uv run python pocs/POC1.py       # run a script top to bottom
uv run pytest -q                 # tests
uv add numpy                     # add a package
```

In VS Code, open the folder, choose the `.venv` interpreter, and run the `# %%` cells in
`pocs/POC1.py` directly.

If you have [just](https://just.systems), `just` lists the same commands as short verbs. It is optional.

## Layout

```
pocs/          analyses: POCn.py and POCn.ipynb, same code, use either (see pocs/README.md)
src/cclab/     shared functions; any POC can `import cclab`
tests/         tests for src/cclab
paper/         code that reproduces figures, and the LaTeX manuscript
docs/          notes and specs
  convo/       where the work stands; read docs/convo/head.md to pick up (see docs/convo/README.md)
data/          your data; never committed (see .gitignore)
AGENTS.md      rules for AI coding assistants; skills in .agents/skills/
```
