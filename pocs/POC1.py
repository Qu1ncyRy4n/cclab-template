# %% [markdown]
# # POC1: example
#
# Shape of a proof of concept. Use this file OR `POC1.ipynb`; they are the same
# analysis. Copy both to `POC2.*` to start your own, then delete this one.

# %%
from pathlib import Path

import cclab

# %%
out = Path("out")
out.mkdir(exist_ok=True)
(out / "hello.txt").write_text(cclab.hello() + "\n")
print(cclab.hello())
