if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Output of `brew shellenv fish`, inlined: running it costs ~16ms per shell
set -gx HOMEBREW_PREFIX /opt/homebrew
set -gx HOMEBREW_CELLAR /opt/homebrew/Cellar
set -gx HOMEBREW_REPOSITORY /opt/homebrew
fish_add_path --global --move --path /opt/homebrew/bin /opt/homebrew/sbin
if test -n "$MANPATH"; set -gx MANPATH (string replace --regex '^:*(.*?):*$' ':$1' -- "$MANPATH"); end
set -q INFOPATH; or set INFOPATH ''; set -gx INFOPATH /opt/homebrew/share/info $INFOPATH

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

# bun
set --export BUN_INSTALL "$HOME/.bun"
fish_add_path --global $BUN_INSTALL/bin

# Added by Antigravity IDE
fish_add_path $HOME/.antigravity-ide/antigravity-ide/bin
