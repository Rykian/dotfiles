# Same name as Homebrew's vendor_conf.d/mise-activate.fish, so fish loads this one instead.
# Same activation, but `mise activate fish` is cached per mise version (it takes ~16ms).
[ "$MISE_FISH_AUTO_ACTIVATE" = 0 ]; and exit
set -l mise /opt/homebrew/opt/mise/bin/mise
test -x $mise; or exit

set -l mise_version (path resolve $mise | path dirname | path dirname | path basename)
set -l cache $HOME/.cache/fish/mise-activate-$mise_version.fish
if not test -f $cache
    mkdir -p (path dirname $cache)
    # The output hard-codes the current PATH: generate it with a marker, then make it use the live $PATH
    env PATH=__P__ $mise activate fish \
        | string replace -r '^set -gx PATH (.*) __P__$' 'fish_add_path --global --path $1' \
        | string replace __P__ '$PATH' >$cache.$fish_pid
    and mv $cache.$fish_pid $cache
end
source $cache
