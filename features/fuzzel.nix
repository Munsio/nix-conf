{...}: {
  flake.homeModules.fuzzel = {
    config,
    lib,
    ...
  }: let
    background = "#${config.lib.stylix.colors.base00}";
    background-alt = "#${config.lib.stylix.colors.base01}";
    foreground = "#${config.lib.stylix.colors.base05}";
  in {
    programs.fuzzel = {
      enable = true;
      settings = {
        main = {
          font = "JetBrainsMono Nerd Font Mono:size 12";
          dpi-aware = "yes";
          icon-theme = "Zafiro-icons-Dark";
          terminal = "ghostty -e";
          inner-pad = 10;
        };

        colors = {
          background = "${background}ff";
          text = "${foreground}ff";
          selection = "${background-alt}ff";
          selection-text = "${foreground}ff";
          border = "${background-alt}ff";
        };
      };
    };

    home.file.".local/bin/fuzzel-power-menu" = {
      executable = true;
      text = ''
        #!/usr/bin/env bash

        entries="󰌾 Lock\n󰤄 Logout\n󰒲 Suspend\n󰑓 Reboot\n⏻ Shutdown"

        selected=$(echo -e $entries | fuzzel --dmenu)

        case $selected in
            "󰌾 Lock")
                noctalia msg session lock
                ;;
            "󰤄 Logout")
                if [ -n "$NIRI_SOCKET" ]; then
                    niri msg action quit --skip-confirmation
                else
                    hyprctl dispatch 'hl.dsp.exit()'
                fi
                ;;
            "󰒲 Suspend")
                noctalia msg session lock-and-suspend
                ;;
            "󰑓 Reboot")
                systemctl reboot
                ;;
            "⏻ Shutdown")
                systemctl poweroff
                ;;
        esac
      '';
    };

    wayland.windowManager.hyprland.extraConfig = lib.mkIf config.wayland.windowManager.hyprland.enable ''
      hl.bind("SUPER + space", hl.dsp.exec_cmd("fuzzel"))
      hl.bind("ALT + L", hl.dsp.exec_cmd("noctalia msg session lock"), { locked = true })
      hl.bind("ALT + escape", hl.dsp.exec_cmd("~/.local/bin/fuzzel-power-menu"))
      hl.bind("CTRL + ALT + V", hl.dsp.exec_cmd("clipman pick --tool=CUSTOM --tool-args='fuzzel -w 100 -d'"))
      hl.layer_rule({ match = { namespace = "launcher" }, no_anim = true })
    '';

    xdg.configFile = lib.mkIf (config.niri.enable or false) {
      "niri/config.kdl".text = ''include "fuzzel.kdl"'';
      "niri/fuzzel.kdl".text = ''
        binds {
            Mod+Space { spawn "fuzzel"; }
            Mod+Escape { spawn "${config.home.homeDirectory}/.local/bin/fuzzel-power-menu"; }
            Mod+Ctrl+V { spawn "clipman" "pick" "--tool=CUSTOM" "--tool-args=fuzzel -w 100 -d"; }
        }
      '';
    };

    home.sessionVariables = {PATH = "$HOME/.local/bin:$PATH";};
  };
}
