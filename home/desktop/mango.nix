{
  config,
  pkgs,
  ...
}:

let
  c = config.lib.stylix.colors;
in
{
  wayland.windowManager.mango = {
    enable = true;

    autostart_sh = ''
      ${pkgs.foot}/bin/foot --server &
      ${pkgs.waybar}/bin/waybar &
      ${pkgs.mako}/bin/mako &
      ${pkgs.swayidle}/bin/swayidle -w \
        timeout 300 '${pkgs.wlopm}/bin/wlopm --off \*' \
        resume '${pkgs.wlopm}/bin/wlopm --on \*' \
        timeout 420 '${pkgs.swaylock}/bin/swaylock -f' \
        before-sleep '${pkgs.swaylock}/bin/swaylock -f' &
    '';

    settings = {
      # Keep heavy shaders off on ThinkPad X201 Ironlake (GLES 2.0)
      blur = 0;
      shadows = 0;
      border_radius = 0;
      borderpx = 2;
      gappih = 6;
      gappiv = 6;
      gappoh = 6;
      gappov = 6;
      smartgaps = 0;

      rootcolor = "0x${c.base00}ff";
      bordercolor = "0x${c.base02}ff";
      focuscolor = "0x${c.base0D}ff";
      urgentcolor = "0x${c.base08}ff";
      focused_opacity = 1.0;
      unfocused_opacity = 0.92;

      animations = 1;
      layer_animations = 1;
      animation_type_open = "zoom";
      animation_type_close = "fade";
      animation_duration_open = 180;
      animation_duration_close = 140;
      animation_duration_move = 180;
      animation_duration_tag = 180;

      default_mfact = 0.55;
      default_nmaster = 1;
      new_is_master = 1;

      xkb_rules_layout = "us";
      xkb_rules_options = "caps:escape";
      repeat_rate = 40;
      repeat_delay = 250;
      tap_to_click = 1;
      natural_scrolling = 1;
      disable_while_typing = 1;
      sloppyfocus = 1;

      tagrule = [
        "id:1,layout_name:tile"
        "id:2,layout_name:tile"
        "id:3,layout_name:tile"
        "id:4,layout_name:tile"
        "id:5,layout_name:tile"
        "id:6,layout_name:tile"
      ];

      bind = [
        "SUPER,Return,spawn,footclient"
        "SUPER,d,spawn,tofi-drun --drun-launch=true"
        "SUPER+SHIFT,a,spawn,footclient -e opencode"
        "SUPER+SHIFT,x,spawn,swaylock"

        "SUPER,q,killclient"
        "SUPER+ALT,r,reload_config"
        "SUPER+ALT,q,quit"

        "SUPER,h,focusdir,left"
        "SUPER,j,focusdir,down"
        "SUPER,k,focusdir,up"
        "SUPER,l,focusdir,right"

        "SUPER+SHIFT,h,exchange_client,left"
        "SUPER+SHIFT,j,exchange_client,down"
        "SUPER+SHIFT,k,exchange_client,up"
        "SUPER+SHIFT,l,exchange_client,right"

        "SUPER,t,setlayout,tile"
        "SUPER,w,setlayout,dwindle"
        "SUPER,m,setlayout,monocle"
        "SUPER,s,togglefloating"
        "SUPER,f,togglefullscreen"

        "SUPER,1,view,1,0"
        "SUPER,2,view,2,0"
        "SUPER,3,view,3,0"
        "SUPER,4,view,4,0"
        "SUPER,5,view,5,0"
        "SUPER,6,view,6,0"

        "SUPER+SHIFT,1,tag,1,0"
        "SUPER+SHIFT,2,tag,2,0"
        "SUPER+SHIFT,3,tag,3,0"
        "SUPER+SHIFT,4,tag,4,0"
        "SUPER+SHIFT,5,tag,5,0"
        "SUPER+SHIFT,6,tag,6,0"

        "NONE,XF86AudioRaiseVolume,spawn,wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"
        "NONE,XF86AudioLowerVolume,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
        "NONE,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
        "NONE,XF86AudioMicMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
        "NONE,XF86MonBrightnessUp,spawn,brightnessctl set +5%"
        "NONE,XF86MonBrightnessDown,spawn,brightnessctl set 5%-"
        "NONE,Print,spawn,sh -c 'grim - | wl-copy'"
        "SUPER,Print,spawn,sh -c 'grim -g \"$(slurp)\" - | wl-copy'"
      ];
    };
  };
}
