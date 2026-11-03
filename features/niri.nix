{...}: {
  flake.nixosModules.niri = {pkgs, ...}: {
    programs.niri.enable = true;

    # niri spawns this on demand for X11 clients (Steam, Wine)
    environment.systemPackages = [pkgs.xwayland-satellite];
  };

  flake.homeModules.niri = {config, ...}: let
    terminal = "${config.programs.ghostty.package}/bin/ghostty";
  in {
    xdg.configFile."niri/config.kdl".text = ''
      prefer-no-csd

      hotkey-overlay {
          skip-at-startup
      }

      binds {
          Mod+Shift+Slash { show-hotkey-overlay; }
          Mod+Return { spawn "${terminal}"; }
          Mod+Space { spawn "fuzzel"; }
          Mod+Q { close-window; }

          Mod+Left { focus-column-left; }
          Mod+Right { focus-column-right; }
          Mod+Up { focus-window-up; }
          Mod+Down { focus-window-down; }
          Mod+Shift+Left { move-column-left; }
          Mod+Shift+Right { move-column-right; }
          Mod+Shift+Up { move-window-up; }
          Mod+Shift+Down { move-window-down; }

          Mod+R { switch-preset-column-width; }
          Mod+F { maximize-column; }
          Mod+Shift+F { fullscreen-window; }
          Mod+V { toggle-window-floating; }
          Mod+O { toggle-overview; }

          Mod+Shift+E { quit; }
      }
    '';
  };
}
