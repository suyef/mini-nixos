{ pkgs, ... }:

{
  programs.bash = {
    enable = true;
    enableCompletion = true;
    historyControl = [
      "ignoreboth"
      "erasedups"
    ];
    historySize = 5000;
    historyFileSize = 10000;

    shellAliases = {
      v = "nvim";
      ll = "ls -la --color=auto";
      la = "ls -A --color=auto";
      g = "git";
      gs = "git status -sb";
      gd = "git diff";
      ai = "opencode";
      cc = "claude";
      ask = "aichat";
      bat = "acpi -bi";
    };

    profileExtra = ''
      if [ -z "''${DISPLAY:-}" ] && [ "$(tty)" = "/dev/tty1" ]; then
        exec startx
      fi
    '';

    initExtra = ''
      PS1='\[\e[33m\][\u@\h\[\e[0m\] \[\e[32m\]\w\[\e[33m\]]>\[\e[0m\] '

      if [ -f "$HOME/.config/ai/env" ]; then
        set -a
        . "$HOME/.config/ai/env"
        set +a
      fi
    '';
  };

  programs.tmux = {
    enable = true;
    prefix = "C-a";
    baseIndex = 1;
    escapeTime = 0;
    keyMode = "vi";
    mouse = true;
    terminal = "tmux-256color";
    historyLimit = 10000;

    extraConfig = ''
      set -ag terminal-overrides ",st-256color:RGB,xterm-256color:RGB"
      set -g renumber-windows on
      set -g status-position bottom

      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R
    '';
  };

  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.editor = "nvim";
      diff.algorithm = "histogram";
    };
  };

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };

  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
  };

  home.packages = with pkgs; [
    ripgrep
    fd
    jq
    xh
  ];
}
