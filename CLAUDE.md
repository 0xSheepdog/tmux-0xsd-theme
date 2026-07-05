# tmux-0xsd-theme

A tmux theme/config repository.

---

## Repository environment (dual-user, group-shared)

This repo is a single shared checkout at `/home/claude/tmux-0xsd-theme`, worked
by two users on the same host: the `claude` agent (directory owner) and the
operator `jdp` (a member of the `claude` group). There is no second clone —
both operate on the same tree.

- **`umask 002` is required** for both users so directories/files either side
  creates land group-writable, not group-read-only. Already set in the
  agent's `~/.bash_profile`; confirm it's also set for the operator's login
  shell on any new machine.

---

## Git conventions

- **Commits:** light Conventional Commits — `<type>: <description>`, with
  types `feat`, `fix`, `docs`, `refactor`, `chore`, `wip`. Body optional. No
  tooling or hooks enforce this — it is a convention, not a gate.
- **Branches:** main-only by default; feature branches optional for risky or
  multi-commit work.
- **Merging:** squash feature branches before merging to main to keep history
  linear.
- **Signing policy (SSH commit signing):** pushed commits are SSH-signed by
  the operator (`jdp`). The load-bearing rules:
  - **Identity is repo-local.** `user.name`/`user.email` are set in
    `.git/config` to the operator's GitHub private commit email, so every
    commit — agent and operator — carries consistent, GitHub-verifiable
    identity.
  - **Signing config is global-only.** `commit.gpgsign`, `user.signingkey`,
    and `gpg.format` belong ONLY in the operator's global git config —
    **never** repo-local. Repo-local config is shared with the `claude` user,
    who must keep committing unsigned; setting signing there would break the
    agent's ability to commit.
  - **Agent commits are unsigned by design.** The agent commits conventionally
    but unsigned and leaves signing to `jdp`. The operator reviews and
    re-signs the unpushed stack before pushing; their own direct commits
    auto-sign via global `commit.gpgsign`.
  - **Re-sign command:** `git rebase --exec 'git commit --amend --no-edit -S' <base>`
    — note `<base>` is a single upstream ref; the `<base>..HEAD` *range* form
    is **wrong** for `git rebase`.
