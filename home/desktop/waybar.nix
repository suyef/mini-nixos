{ config, ... }:

let
  c = config.lib.stylix.colors.withHashtag;
in
{
  programs.waybar = {
    enable = true;

    settings.mainBar = {
      layer = "top";
      position = "top";
      height = 24;
      spacing = 12;

      modules-left = [
        "ext/workspaces"
      ];

      modules-right = [
        "memory"
        "battery"
        "clock"
      ];

      "ext/workspaces" = {
        format = "{name}";
        on-click = "activate";
      };

      memory = {
        interval = 10;
        format = "MEM {percentage}%";
      };

      battery = {
        interval = 30;
        states = {
          warning = 25;
          critical = 12;
        };
        format = "BAT {capacity}%";
        format-charging = "CHG {capacity}%";
        format-full = "FULL {capacity}%";
      };

      clock = {
        interval = 30;
        format = "{:%Y-%m-%d %H:%M}";
      };
    };

    style = ''
      * {
        font-family: "Iosevka Custom", "Symbols Nerd Font Mono", monospace;
        font-size: 10pt;
        border: none;
        border-radius: 0;
        min-height: 0;
      }

      window#waybar {
        background-color: ${c.base00};
        color: ${c.base05};
        border-bottom: 1px solid ${c.base02};
      }

      #workspaces button {
        padding: 0 8px;
        background-color: transparent;
        color: ${c.base04};
      }

      #workspaces button.active {
        background-color: ${c.base0D};
        color: ${c.base00};
        font-weight: bold;
      }

      #workspaces button.urgent {
        background-color: ${c.base08};
        color: ${c.base00};
      }

      #memory,
      #battery,
      #clock {
        padding: 0 8px;
        color: ${c.base05};
      }

      #battery.charging {
        color: ${c.base0B};
      }

      #battery.warning {
        color: ${c.base0A};
      }

      #battery.critical {
        background-color: ${c.base08};
        color: ${c.base00};
      }

      #clock {
        color: ${c.base0D};
      }
    '';
  };
}
