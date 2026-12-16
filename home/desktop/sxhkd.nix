{ pkgs, ... }:

{
  home.packages = [ pkgs.sxhkd ];

  xdg.configFile."sxhkd/sxhkdrc".text = ''
    super + Return
        st

    super + d
        dmenu_run -c -l 10 -bw 2 -h 26

    super + shift + a
        st -e opencode

    super + shift + x
        slock

    super + Escape
        pkill -USR1 -x sxhkd

    super + alt + {q,r}
        bspc {quit,wm -r}

    super + {_,shift + }q
        bspc node -{c,k}

    super + m
        bspc desktop -l next

    super + {t,s,f}
        bspc node -t {tiled,floating,fullscreen}

    super + {_,shift + }{h,j,k,l}
        bspc node -{f,s} {west,south,north,east}

    super + {_,shift + }{1-6}
        bspc {desktop -f,node -d} '^{1-6}'

    super + alt + {h,j,k,l}
        bspc node -z {left -20 0,bottom 0 20,top 0 -20,right 20 0}

    super + alt + shift + {h,j,k,l}
        bspc node -z {right -20 0,top 0 20,bottom 0 -20,left 20 0}

    XF86AudioRaiseVolume
        wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+

    XF86AudioLowerVolume
        wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-

    XF86AudioMute
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle

    XF86AudioMicMute
        wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle

    XF86MonBrightnessUp
        brightnessctl set +5%

    XF86MonBrightnessDown
        brightnessctl set 5%-

    Print
        maim | xclip -selection clipboard -t image/png

    super + Print
        maim -s | xclip -selection clipboard -t image/png
  '';
}
