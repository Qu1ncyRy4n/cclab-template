# Agent guidance

This is a lab analysis project. A researcher directs the work; keep them in control of
decisions and changes.

## Project rules

- Python is managed by uv. Run everything as `uv run ...`; add packages with `uv add`.
  Do not use pip or conda here.
- An analysis lives in `pocs/` as a pair: `POCn.py` (cells split by `# %%`) and
  `POCn.ipynb`. Edit the `.py`, then run `uv run jupytext --sync pocs/POCn.py` so the
  notebook matches. See `pocs/README.md`.
- Code used by more than one POC goes in `src/cclab/` with a test in `tests/`. A POC
  never imports another POC.
- Data is never committed. It stays in `data/` or outside the repository; see `.gitignore`.
- Before calling a change done: `uv run ruff check .` and `uv run pytest -q`.
- Commit only when asked. Do not add agent, model, or company attribution to commits.

## Skills

Read the matching file before doing that kind of work.

- `.agents/skills/convo-stack/SKILL.md`: at session start, when a tangent appears, and
  before stopping. Working memory is in `docs/convo/`.
- `.agents/skills/git-change-finalization/SKILL.md`: when staging or committing.
- `.agents/skills/maintain-documentation/SKILL.md`: when changing README files or `docs/`.
