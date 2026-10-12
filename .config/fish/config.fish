if status --is-login
 if test -z "$DISPLAY" -a $XDG_VTNR = 1
   startx
 end
end

if status is-interactive
  set -x EDITOR "nvim" 
  set -x VISUAL "nvim"
  set -x TERM "xterm-256color"

  function def
    begin
        sdcv -n -u "Longman Dictionary of Contemporary English Extras 5th Ed. (En-En)" \
            --utf8-output --color $argv 2>&1
        echo
        trans :uk --show-original=N --show-original-phonetics=Y --show-languages=N \
            --show-translation-phonetics=N --show-prompt-message=N $argv
    end | \
    fold --width=$COLUMNS | \
    less --quit-if-one-screen -RX
  end

  set -x UNI "$HOME/uni"
  set -x XDG_CONFIG_HOME "$HOME/.config"
  set -x XDG_STATE_HOME "$HOME/.local/state"
  set -x XDG_CACHE_HOME "$HOME/.cache"
  set -x XDG_DATA_HOME "$HOME/.local/share"
  
  set -U fish_user_paths $HOME/bin $fish_user_paths
  set -U fish_user_paths $HOME/.local/bin $fish_user_paths
  set -U fish_user_paths $PYENV_ROOT/bin $fish_user_paths
  set -U fish_user_paths /opt/cuda/bin $fish_user_paths

  set -x DOCKER_CONFIG "$XDG_CONFIG_HOME/docker" 
  set -x CARGO_HOME "$XDG_DATA_HOME/cargo"
  set -x RUSTUP_HOME "$XDG_DATA_HOME/rustup" 
  set -x RUSTUP_HOME "$XDG_DATA_HOME/rustup"
  set -x WINEPREFIX "$XDG_DATA_HOME/wine/" 
  set -x JUPYTER_CONFIG_DIR "$XDG_CONFIG_HOME/jupyter"
  set -x ANDROID_HOME "$XDG_DATA_HOME/android" 
  set -x _CONDA_ROOT "/opt/anaconda"  
  set -x PYENV_ROOT "$HOME/.pyenv"

  set -g fish_autosuggestion_enabled 0
  
  if test -e ~/.cache/wal/colors.fish
    source ~/.cache/wal/colors.fish
  end
  
  function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
      builtin cd -- "$cwd"
    end
    command rm -f -- "$tmp"
  end


  alias v="vim"
  alias nv="nvim"

  alias dotfiles="git --git-dir=$HOME/.cfg/ --work-tree=$HOME"

  alias on="cd ~/Notes"
  alias rn="nvim ~/Notes/inbox/*.md"

  set pkgdir "$HOME/.npm"
  alias npm="npm --cache $HOME/.cache/npm-cache"
  
  bind \el forward-word
  bind \eh backward-word

  bind \eg beginning-of-line
  bind \eG end-of-line
  
  fish_ssh_agent

  set fish_greeting
  # Commands to run in interactive sessions can go here
end
