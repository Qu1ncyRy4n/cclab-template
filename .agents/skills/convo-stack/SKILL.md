---
name: convo-stack
description: Keep the developer-agent conversation short and resumable with `docs/convo/head.md` and a stack of small item files. Use at session start or pickup, when a tangent appears, when a topic is settled or deferred, and before ending a session.
---
# Keep The Conversation On A Stack

`docs/convo/` is the working memory of this repository. The layout, the four
verbs (push, pop, close, park), and the address scheme are in
`docs/convo/README.md`. Read that file once, then follow it.

## Read In Order

1. `docs/convo/head.md`.
2. `docs/convo/stack/sequence.md`.
3. The current item file only. Open another item only when you work it.

## Rules For An Agent

- Only the developer closes an item. Propose a close; do not assume one.
- Park only when the developer asks or approves the list.
- A new topic is pushed, not pursued, unless the developer says to switch.
- Rewrite `head.md` before ending a session. It is the handoff note; do not
  write a separate dated pickup or handoff file.
- Results, decisions, and evidence go in the rest of `docs/`, not in `convo/`.

## Verify

After any verb, `sequence.md`, `head.md`, and the files in `stack/` agree:
every line under `current` and `next` has a file, and no other item file
exists.
