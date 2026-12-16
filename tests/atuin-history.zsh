#!/usr/bin/env zsh

set -e
source "${0:A:h:h}/modules/.zsh_atuin"

zsh_startup_is_truthy() { [[ "$1" == 1 ]] }
zsh_atuin_is_available() { return 0 }
source_cached_init() { _atuin_preexec() { :; } }

(
	HISTFILE=/tmp/atuin-test-history SAVEHIST=100
	setopt SHARE_HISTORY
	zsh_atuin_init_shell
	(( ! ${+HISTFILE} && SAVEHIST == 0 ))
	[[ ! -o SHARE_HISTORY ]]
	[[ "$ZSH_HISTFILE_PATH" == /tmp/atuin-test-history ]]
	[[ "$(zsh_atuin_default_history_file)" == /tmp/atuin-test-history ]]
)

(
	HISTFILE=/tmp/atuin-opt-out-history SAVEHIST=100 ZSH_ATUIN_KEEP_HISTFILE=1
	zsh_atuin_init_shell
	[[ "$HISTFILE" == /tmp/atuin-opt-out-history && $SAVEHIST == 100 ]]
)

(
	source_cached_init() { :; }
	HISTFILE=/tmp/atuin-no-hook-history SAVEHIST=100
	zsh_atuin_init_shell
	[[ "$HISTFILE" == /tmp/atuin-no-hook-history && $SAVEHIST == 100 ]]
)

(
	zsh_atuin_is_available() { return 1 }
	HISTFILE=/tmp/atuin-unavailable-history SAVEHIST=100
	zsh_atuin_init_shell
	[[ "$HISTFILE" == /tmp/atuin-unavailable-history && $SAVEHIST == 100 ]]
)

(
	source_cached_init() { return 42 }
	HISTFILE=/tmp/atuin-failed-history SAVEHIST=100
	if zsh_atuin_init_shell; then
		exit 1
	else
		[[ $? == 42 && "$HISTFILE" == /tmp/atuin-failed-history && $SAVEHIST == 100 ]]
	fi
)

print "Atuin history checks passed"
