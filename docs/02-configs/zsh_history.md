# History configuration

This document covers the behavior defined in `.zsh/configs/.zsh_history`.

## Purpose

The history setup controls zsh session history persistence and search behavior.
It is responsible for:

- storing history into a stable history file
- keeping history size high enough for daily workflow
- de-duping events while preserving useful history
- enabling incremental reverse-search shortcuts

## Main behaviors

The file configures:

- `HISTFILE="$HOME/.temp/zsh/zsh_history"` as the runtime history path (fallback
  only — disabled when Atuin is active, see below)
- `HISTSIZE=5000000` and `SAVEHIST=$HISTSIZE`
- `EXTENDED_HISTORY` to record start time and elapsed time
- `HIST_EXPIRE_DUPS_FIRST`
- `HIST_FIND_NO_DUPS`
- `HIST_IGNORE_ALL_DUPS`
- `HIST_IGNORE_DUPS`
- `HIST_IGNORE_SPACE`
- `HIST_SAVE_NO_DUPS`
- `SHARE_HISTORY` to share the command history across active sessions

It also binds:

- `Ctrl+R` → `history-incremental-search-backward`
- `Ctrl+S` → `history-incremental-search-forward`

## When Atuin is available

These settings are the fallback. If Atuin is installed and its hooks load,
`zsh_atuin_init_shell` (end of `.zsh_bootstrap`) hands history over to Atuin:

- saves the path in `ZSH_HISTFILE_PATH` (still used as the default for
  `--import-history`)
- unsets `HISTFILE` and sets `SAVEHIST=0`, so zsh neither loads nor writes the
  file
- turns off `SHARE_HISTORY` / `INC_APPEND_HISTORY`
- keeps `HISTSIZE`, so `!!`, `fc` and in-session recall still work

Set `ZSH_ATUIN_KEEP_HISTFILE=1` (e.g. in `.zshenv`) to keep writing the zsh file
alongside Atuin.

## How it works

On shell startup, the history config does the following:

1. sets the history file and size
2. ensures the temp directory exists
3. enables deduplication and sharing options
4. installs fallback reverse-search bindings

When Atuin is installed it keeps its own database in addition to the zsh history
file, and its shell init (run later by the bootstrap) takes over `Ctrl+R` and
the Up arrow. `fzf` also binds `Ctrl+R`; Atuin loads after fzf, so Atuin wins.

## Typical usage

To inspect the active history settings:

```bash
echo "$HISTFILE"
print -r -- "$HISTSIZE"
setopt | grep HIST
```

To search history interactively:

- press `Ctrl+R` to reverse-search your command history
- press `Ctrl+S` to search forward if enabled in your terminal

## Step-by-step guidance

### 1. Ensure the history directory exists

```bash
mkdir -p ~/.temp/zsh
```

### 2. Check the active file path

```bash
echo "$HISTFILE"
```

### 3. Test history persistence

```bash
echo test-history-$(date +%s) >> ~/.temp/zsh/zsh_history
history | tail -n 10
```

### 4. Ensure shell history-sharing is active

```bash
setopt | grep SHARE_HISTORY
```

## Recommended workflow

For a standard session:

```bash
source ~/.zshrc
history | tail -n 20
```

This confirms that the session has history enabled and that the runtime is using
the expected file and retention behavior.

## Troubleshooting

If history is missing or stale:

- check whether `HISTFILE` is set correctly
- confirm the `.temp/zsh` directory exists
- verify that `SHARE_HISTORY` and the deduplication settings are active
- check whether Atuin configuration is overriding the default history path

## Description

History is a quiet but important part of the shell runtime. It preserves command
continuity across sessions and gives the shell a helpful, low-friction way to
recover previous work without adding complexity or startup noise.
