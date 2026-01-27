export ZDOTDIR=${XDG_CONFIG_HOME}/zsh
export HISTFILE=${ZDOTDIR}/history

export PATH=~/.local/bin:$PATH

export PATH=~/.cargo/bin:$PATH
export PATH=~/.cabal/bin:$PATH
export PATH=~/.ghcup/bin:$PATH
export PATH=~/.deno/bin:$PATH

export GOPATH=~/.go
export PATH=~/.go/bin:$PATH


# Wayland+Firefox
export MOZ_ENABLE_WAYLAND=1


# opam
[[ ! -r /home/zoickx/.opam/opam-init/init.zsh ]] || source /home/zoickx/.opam/opam-init/init.zsh  > /dev/null 2> /dev/null

# no ~/.ghcup
export GHCUP_USE_XDG_DIRS=1
