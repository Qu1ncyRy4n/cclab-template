# convo

Working memory for the project: where the work stands, so you or someone else (or an
AI assistant) can pick it up cold. It holds only what the next reader needs. Results,
decisions and evidence belong in the rest of `docs/`.

```
convo/
  head.md              what now: topic, current item, what is waiting, what not to touch
  stack/
    sequence.md        current, next, done
    1-item.md          one topic, a few lines
    1a-item-sub.md     a child address is a tangent of its parent
  scratch/             dated and disposable
```

## Picking up

Read `head.md`, then `stack/sequence.md`, then the current item file only.

## Handing off

Rewrite `head.md` before you stop. It is the handoff note; there is no separate dated
handoff file, because Git keeps the history.

## Four verbs

- **push:** a new topic or tangent appears. Write `stack/<address>-<slug>.md` with the
  question, what is known, and what is open. Add one line under `next` in `sequence.md`.
  Do not chase it now.
- **pop:** the current item is closed or parked. The top line of `next` becomes
  `current` in `sequence.md` and in `head.md`.
- **close:** the item is settled. Delete its file. Keep a line under `done` only when a
  write-up is still owed, and name what is owed.
- **park:** the item matters, but not now. Move it to wherever the project tracks todos
  (a GitHub issue, for example) and delete its file.

## Addresses

A top-level item takes the next number. A tangent takes its parent's address plus a
letter (`1a`), and a tangent of that takes a number (`1a1`). Order under `next` is
priority, not address order.

## Keep it small

`head.md` stays near 30 lines. An item file stays under about ten lines: link to a doc,
do not copy it. After any verb, every line under `current` and `next` has a file, and no
other item file exists.
