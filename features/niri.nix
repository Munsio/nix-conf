{lib, ...}: {
  flake.nixosModules.niri = {pkgs, ...}: {
    programs.niri.enable = true;

    environment.systemPackages = [
      # niri spawns this on demand for X11 clients (Steam, Wine)
      pkgs.xwayland-satellite
      pkgs.wl-clipboard
    ];
  };

  flake.homeModules.niri = {config, ...}: let
    terminal = config.home.sessionVariables.TERMINAL;
  in {
    # Other modules check this to add their own niri/<name>.kdl include
    options.niri.enable = lib.mkEnableOption "niri" // {default = true;};

    config.xdg.configFile."niri/config.kdl".text = lib.mkIf config.niri.enable ''
      prefer-no-csd

      hotkey-overlay {
          skip-at-startup
      }

      input {
          keyboard {
              xkb {
                  layout "us"
                  variant "altgr-intl"
              }
          }
          touchpad {
              tap
              natural-scroll
          }
          mod-key "Super"
          mod-key-nested "Alt"
      }

      layout {
          gaps 10
      }

      binds {
          Mod+Shift+Slash { show-hotkey-overlay; }
          Mod+Return { spawn "${terminal}"; }
          Mod+Q { close-window; }

          Mod+Left { focus-column-left; }
          Mod+Right { focus-column-right; }
          Mod+Up { focus-window-up; }
          Mod+Down { focus-window-down; }
          Mod+Shift+Left { move-column-left; }
          Mod+Shift+Right { move-column-right; }
          Mod+Shift+Up { move-window-up; }
          Mod+Shift+Down { move-window-down; }

          Mod+1 { focus-workspace 1; }
          Mod+2 { focus-workspace 2; }
          Mod+3 { focus-workspace 3; }
          Mod+4 { focus-workspace 4; }
          Mod+5 { focus-workspace 5; }
          Mod+6 { focus-workspace 6; }
          Mod+7 { focus-workspace 7; }
          Mod+8 { focus-workspace 8; }
          Mod+9 { focus-workspace 9; }
          Mod+Shift+1 { move-column-to-workspace 1; }
          Mod+Shift+2 { move-column-to-workspace 2; }
          Mod+Shift+3 { move-column-to-workspace 3; }
          Mod+Shift+4 { move-column-to-workspace 4; }
          Mod+Shift+5 { move-column-to-workspace 5; }
          Mod+Shift+6 { move-column-to-workspace 6; }
          Mod+Shift+7 { move-column-to-workspace 7; }
          Mod+Shift+8 { move-column-to-workspace 8; }
          Mod+Shift+9 { move-column-to-workspace 9; }

          Mod+Ctrl+Up { focus-workspace-up; }
          Mod+Ctrl+Down { focus-workspace-down; }
          Mod+Ctrl+Shift+Up { move-column-to-workspace-up; }
          Mod+Ctrl+Shift+Down { move-column-to-workspace-down; }
          Mod+Ctrl+Left { focus-monitor-left; }
          Mod+Ctrl+Right { focus-monitor-right; }
          Mod+Ctrl+Shift+Left { move-column-to-monitor-left; }
          Mod+Ctrl+Shift+Right { move-column-to-monitor-right; }
          Mod+WheelScrollDown cooldown-ms=150 { focus-workspace-down; }
          Mod+WheelScrollUp cooldown-ms=150 { focus-workspace-up; }

          Mod+R { switch-preset-column-width; }
          Mod+F { maximize-column; }
          Mod+Shift+F { fullscreen-window; }
          Mod+V { toggle-window-floating; }
          Mod+O { toggle-overview; }
          Mod+W { toggle-column-tabbed-display; }
          Mod+BracketLeft { consume-or-expel-window-left; }
          Mod+BracketRight { consume-or-expel-window-right; }
          Alt+Left { set-column-width "-5%"; }
          Alt+Right { set-column-width "+5%"; }
          Alt+Up { set-window-height "-5%"; }
          Alt+Down { set-window-height "+5%"; }

          Super+P { screenshot; }
          Super+Ctrl+P { screenshot-screen; }
          Super+Ctrl+Shift+P { screenshot-window; }

          XF86AudioMute allow-when-locked=true { spawn "wpctl" "set-mute" "@DEFAULT_AUDIO_SINK@" "toggle"; }
          XF86AudioRaiseVolume allow-when-locked=true { spawn "wpctl" "set-volume" "-l" "1" "@DEFAULT_AUDIO_SINK@" "5%+"; }
          XF86AudioLowerVolume allow-when-locked=true { spawn "wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "5%-"; }
          XF86AudioPlay allow-when-locked=true { spawn "playerctl" "play-pause"; }
          XF86AudioNext allow-when-locked=true { spawn "playerctl" "next"; }
          XF86AudioPrev allow-when-locked=true { spawn "playerctl" "previous"; }

          Mod+Shift+E { quit; }
      }
    '';
  };
}
