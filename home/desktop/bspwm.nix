{ pkgs, ... }:

{
  xsession.windowManager.bspwm = {
    enable = true;

    settings = {
      border_width = 2;
      window_gap = 6;
      top_padding = 24;
      split_ratio = 0.52;
      borderless_monocle = true;
      gapless_monocle = true;
      single_monocle = true;
      focus_follows_pointer = true;
      remove_disabled_monitors = true;
      remove_unplugged_monitors = true;
    };

    rules = {
      "Pavucontrol" = {
        state = "floating";
        center = true;
      };
    };

    extraConfig = ''
      for m in $(${pkgs.bspwm}/bin/bspc query -M --names); do
        ${pkgs.bspwm}/bin/bspc monitor "$m" -d 1 2 3 4 5 6
      done

      ${pkgs.procps}/bin/pkill -x sxhkd || true
      ${pkgs.sxhkd}/bin/sxhkd &

      ${pkgs.procps}/bin/pkill -x sxbar || true
      ${pkgs.sxbar}/bin/sxbar &
    '';
  };
}
