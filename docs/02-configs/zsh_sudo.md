# sudo configuration

This document covers [configs/.zsh_sudo](../../configs/.zsh_sudo).

## Purpose

Answer sudo password prompts from `pass`, for interactive `sudo` and for `tools --update`.

## Behavior

- `sudo` is a shell function. It calls plain `sudo` directly when credentials are already cached, when you pass `-S`, `-A` or `-n`, or when no pass entry exists.
- Otherwise it reads the first line of the pass entry and runs `sudo -A` with a temporary askpass helper.
- The secret is written only to a `0700` directory under `$XDG_RUNTIME_DIR` (tmpfs) and removed when the command ends, including on Ctrl-C or errors.
- `tools --update` uses the same helpers to validate sudo once and keep it alive during system package updates.

## Pass entry lookup

The first entry that exists wins:

1. `$ZSH_SUDO_PASS_ENTRY`
2. `$ZSH_TOOLS_SUDO_PASS_ENTRY`, `$ZSH_TOOLS_SUDO_PASS_ENTRY_ALT` (legacy, still honored)
3. `local/sudo/<user>`
4. `pass/local/sudo/<user>`

Dotted legacy names such as `pass.local.sudo.<user>` are translated to paths.

## Setup

```bash
pass insert local/sudo/$USER
_zsh_sudo_pass_entry      # prints the entry that will be used
```
