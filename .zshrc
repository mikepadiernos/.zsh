# shellcheck shell=bash disable=SC1090,SC1091
# ~/.zshrc -> ~/.zsh/.zshrc
#
# Entry point. Sets environment + paths, then hands off to configs/.zsh_bootstrap,
# which loads configs/, modules/ and tool shell integrations in a fixed order.
#
# Note: on this machine /etc/zsh/zshrc (grml-zsh-config) runs *before* this file.
# Startup profiling: ZSH_STARTUP_PROFILE=1 zsh -i -c exit

# zmodload zsh/zprof   # uncomment (with `zprof` at the bottom) for function-level profiling

# --- Core environment ---------------------------------------------------------
export LC_ALL=en_US.UTF-8
export SHELL="${commands[zsh]:-${SHELL:-/bin/zsh}}"
export EDITOR=nvim
export DIRENV_WARN_TIMEOUT=0   # silence direnv's "taking a while" warning

# --- Framework behavior -------------------------------------------------------
# Clone plugins listed in plugins/git_repos.txt when missing (fresh checkouts).
export ZSH_PLUGIN_AUTO_INSTALL_REPOS="${ZSH_PLUGIN_AUTO_INSTALL_REPOS:-true}"
export ZSH_PROMPT_LAYOUT="singleline_verbose"

# Optional per-machine overrides (uncomment and edit):
# export ZSH_STARTUP_QUIET=false          # print module status lines at startup
# export ZSH_RUNTIME_USER="your-username"
# export ZSH_SUDO_PASS_ENTRY="local/sudo/your-username"   # pass entry used by sudo + tools
# export ZSH_PLUGINS_FORK_OWNERS="your-forks,team-forks"
# export ZSH_PLUGINS_FORK_OWNER_REGEX='(fork|forks)$'
# export ZSH_PLUGINS_FORK_URL_REGEX='github.com[:/](your-user|your-org-forks)/'
# export ZSH_GIT_DEFAULT_NAME="Your Name"
# export ZSH_GIT_DEFAULT_EMAIL="you@example.com"
# export ZSH_GIT_PERSONAL_NAME="Your Personal Name"
# export ZSH_GIT_PERSONAL_EMAIL="you@personal.example"
# export ZSH_GIT_WORK_NAME="Your Work Name"
# export ZSH_GIT_WORK_EMAIL="you@work.example"

# --- Framework paths ----------------------------------------------------------
export FILES="${FILES:-$HOME/.files}"   # app configs (symlink sources)
export ZSH="$HOME/.zsh"
export ZSH_CONFIGS="$ZSH/configs"
export ZSH_MODULES="$ZSH/modules"
export ZSH_PLUGINS="$ZSH/plugins"
export ZSH_THEMES="$ZSH/themes"

# --- Tool environment ---------------------------------------------------------
export PASSWORD_STORE_DIR="$HOME/.pass"
export GPG_PASSPHRASE_PASS_ENTRY="gpg/passphrase"
export GOPATH="$HOME/.go"      # GOBIN + PATH handled in modules/.zsh_go

# --- PATH ---------------------------------------------------------------------
# Later modules (homebrew, mise) prepend their own entries; mise ends up first.
typeset -U path PATH
[[ -d "$HOME/.local/bin" ]]        && path=("$HOME/.local/bin" $path)
[[ -d "$HOME/.local/share/pnpm" ]] && path=("$HOME/.local/share/pnpm" $path)
[[ -d "$HOME/.cargo/bin" ]]        && path+=("$HOME/.cargo/bin")

# --- Hand off -----------------------------------------------------------------
source "${ZSH_CONFIGS}/.zsh_bootstrap"

# zprof
