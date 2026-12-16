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
      TERMINAL = "footclient";
      PAGER = "less -R";
    };
  };

  stylix.targets = {
    foot.enable = true;
    fzf.enable = true;
    mako.enable = true;
    nixvim.enable = true;
    swaylock.enable = true;
    tmux.enable = true;
  };

  xdg.enable = true;
  programs.home-manager.enable = true;
}
