Proofs of concept: exploration that may die.

- One pair per analysis: `POCn.py` and `POCn.ipynb`. They hold the same code; use whichever you like.
- `POCn.py` is split into cells by `# %%` lines. VS Code, PyCharm and Spyder run one cell at a time from it.
- Output goes in `out/` (gitignored).
- A POC imports `src/cclab`, never another POC.
- A POC that earns a figure is copied into `paper/` and cleaned.

## Keeping the pair in step

Jupyter Lab (`uv run jupyter lab`) saves both files whenever you save either one.

If you edited one of them in another editor, bring the other up to date:

```sh
uv run jupytext --sync pocs/POC1.py
```

To start a new one, copy `POC1.py` to `POC2.py` and run:

```sh
uv run jupytext --sync pocs/POC2.py
```
