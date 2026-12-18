# claude-prefs

My working preferences for [Claude Code](https://code.claude.com/docs): how it plans, checks its work,
writes and reviews code. The repo is public so that any machine can fetch it without an account. It is
written for my own use.

This repo is generated. Changes are made in a private source and exported here, so it takes no pull
requests.

## Install

```sh
git clone https://github.com/anjoung/claude-prefs.git ~/claude-prefs
cd ~/claude-prefs
./install.sh --dry-run
./install.sh
```

Restart Claude Code, then run `/memory` and `/context` to confirm that the files load.

The script needs `git` and a POSIX shell (macOS, Linux, or Git Bash on Windows). It copies files into
`~/.claude`, or `$CLAUDE_CONFIG_DIR` when that is set:

| Part | Goes to | Loads |
|---|---|---|
| `core` | `claude-prefs/`, with one import line in `CLAUDE.md` | Always |
| `rules` | `rules/claude-prefs/` | With Python, R, Stata or Quarto files |
| `agents` | `agents/claude-prefs/` | When Claude delegates a review |
| `skills` | `skills/<name>/` | On request, or when the task matches |

It never touches `settings.json`, hooks or credentials. It skips and reports any file that it did not
install or that was edited after the install.

- **Install some parts:** `./install.sh --only core,rules`. An employer's managed settings can block
  personal skills and agents, and this is the fallback.
- **Another config folder:** the files name paths under `~/.claude`. When `$CLAUDE_CONFIG_DIR` points
  elsewhere, read those paths relative to that folder.
- **Update:** `git pull`, then `./install.sh --dry-run` to read the diff, then `./install.sh`.
- **Remove:** `./install.sh --uninstall`.

## Research module

Conventions for empirical research projects are off by default. To turn them on, add this line to the
project's `CLAUDE.local.md`. Claude Code asks once to approve the import.

```
@~/.claude/claude-prefs/research.md
```

## Work and personal separation

Changes flow one way: the private source, this repo, then the work machine. Nothing goes back.

- Clone over HTTPS without signing in. The installer also turns off pushing from the clone.
- Work-specific instructions go in the work machine's own `CLAUDE.md` or in the work repo.
- Check that your employer allows personal configuration before you install it.

## License

MIT. Several files are adapted from other MIT projects, listed in [NOTICE.md](NOTICE.md).
