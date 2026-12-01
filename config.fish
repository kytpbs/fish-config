if not status is-interactive
    # Commands to run in interactive sessions can go here
    return 0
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

# make sudoedit use nvim
if type -q nvim
    set -gx SUDO_EDITOR nvim
end

if test -d /opt/ros/humble
    bsource /opt/ros/humble/setup.bash
end

function __auto_setup --on-variable PWD
    if test -f ./install/setup.bash
        bsource ./install/setup.bash
    end
end

# bun
if test -d "$HOME/.bun"
    set --export BUN_INSTALL "$HOME/.bun"
    set --export PATH $BUN_INSTALL/bin $PATH
end

# rust
if test -d "$HOME/.cargo/bin"
    set -gx PATH "$HOME/.cargo/bin" $PATH
end

# Node and NPM
if type -q nvm
    nvm use 24
end

# pixi
if test -x "$HOME/.pixi/bin/pixi"
    set -gx PATH "$HOME/.pixi/bin" $PATH
    pixi completion --shell fish | source
end

# Added by LM Studio CLI (lms)
if test -d /home/kaya/.lmstudio/bin
    set -gx PATH $PATH /home/kaya/.lmstudio/bin
end
# End of LM Studio CLI section
