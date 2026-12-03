# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap
# mise shims before /usr/bin so non-interactive shells (scripts, agents) get the mise-pinned node (22.21.1), not system node
case ":$PATH:" in *":$HOME/.local/share/mise/shims:"*) PATH="$HOME/.local/share/mise/shims:${PATH//":$HOME/.local/share/mise/shims"/}" ;; *) PATH="$HOME/.local/share/mise/shims:$PATH" ;; esac; export PATH

# If not running interactively, don't do anything else (leave this above the rc source)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source "$OMARCHY_PATH/default/bash/rc"

# ANDROID STUDIO VARIABLES
export ANDROID_HOME=$HOME/Android/Sdk
export ANDROID_SDK_ROOT=$ANDROID_HOME

export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin

# Add your own exports, aliases, and functions here.
export ENABLE_LSP_TOOL=1
#
# Make an alias for invoking commands you use constantly
# alias p='python'
alias vim="nvim"

# Restore TERM_PROGRAM so Ghostty-aware apps (e.g. Claude Code) send native notifications
if [ -n "$GHOSTTY_BIN_DIR" ] && [ "$TERM_PROGRAM" = "tmux" ]; then
  export TERM_PROGRAM=ghostty
fi

# One shared copy of Terraform providers instead of one per folder
export TF_PLUGIN_CACHE_DIR=$HOME/.cache/terraform-plugins
