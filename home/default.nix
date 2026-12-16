{
  user,
  stateVersion,
  ...
}:

{
  imports = [
    ./desktop
    ./shell
    ./nixvim
    ./ai
  ];

  home = {
    username = user;
    homeDirectory = "/home/${user}";
    inherit stateVersion;

    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
      TERMINAL = "st";
      PAGER = "less -R";
    };
  };

  stylix.targets = {
    bspwm.enable = true;
    dunst.enable = true;
    fzf.enable = true;
    nixvim.enable = true;
    tmux.enable = true;
    xresources.enable = true;
  };

  xdg.enable = true;
  programs.home-manager.enable = true;
}
