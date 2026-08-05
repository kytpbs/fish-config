if status is-interactive
# Commands to run in interactive sessions can go here
end

# Environment
set -gx PYTHONIOENCODING utf-8


# oh-my-posh prompt
# Default theme; swap in --config ~/.poshthemes/<yourtheme>.omp.json if you have one
oh-my-posh init fish | source

# ssh-agent in background
if not set -q SSH_AUTH_SOCK
    eval (ssh-agent -c) >/dev/null
end

# zoxide
zoxide init fish | source

# Abbreviations (like aliases but expand when you hit space/enter — you see the real command)
abbr -a gs git status

# Functions
function n
    if test (count $argv) -gt 0
        nvim $argv
    else
        nvim .
    end
end

# make sudoedit use nvim
if type -q nvim
    set -gx SUDO_EDITOR nvim
end

function fuck
    # Lazy-load thefuck on first call
    functions -e fuck
    thefuck --alias fuck | source
    fuck $argv
end

function cloudpush
    gcloud compute ssh main --command 'docker system prune -f -a'
    echo "Pruned Docker system, updating container image..."
    gcloud compute instances update-container main --container-image=docker.io/kytpbs/herif_bot-auto:latest
end

function cloudssh
    gcloud compute ssh main
end

bsource /opt/ros/humble/setup.bash

function __auto_setup --on-variable PWD
    if test -f ./install/setup.bash
        bsource ./install/setup.bash
    end
end


# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# rust
if test -d "$HOME/.cargo/bin"
    set -gx PATH "$HOME/.cargo/bin" $PATH
end

# Node and NPM
nvm use 24

# pixi
if test -x "$HOME/.pixi/bin/pixi"
    set -gx PATH "$HOME/.pixi/bin" $PATH
    pixi completion --shell fish | source
end

