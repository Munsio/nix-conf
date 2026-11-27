{
  self,
  inputs,
  ...
}: {
  flake.homeModules.whirl-home = {
    config,
    lib,
    ...
  }: {
    wayland.windowManager.hyprland.extraConfig = lib.mkIf config.wayland.windowManager.hyprland.enable ''
      hl.monitor({ output = "desc:AOC U34G2G1 0x00001BA3", mode = "3440x1440@99.98", position = "0x0", scale = 1 })
      hl.monitor({ output = "desc:BOE NE135A1M-NY1", mode = "2880x1920@120.00", position = "3440x220", scale = 2 })
      hl.workspace_rule({ workspace = "1", monitor = "DP-3" })
      hl.on("hyprland.start", function()
        hl.exec_cmd("hyprctl dispatch workspace 1")
      end)
    '';

    xdg.configFile."niri/config.kdl".text = ''
      output "PNP(AOC) U34G2G1 0x00001BA3" {
          mode "3440x1440@99.982"
          position x=0 y=0
          scale 1
          focus-at-startup
      }

      output "eDP-1" {
          mode "2880x1920@120.000"
          position x=3440 y=220
          scale 2
      }

      include "whirl.kdl"
    '';

    xdg.configFile."niri/whirl.kdl".text = ''
      binds {
          XF86MonBrightnessUp allow-when-locked=true { spawn "brightnessctl" "set" "5%+"; }
          XF86MonBrightnessDown allow-when-locked=true { spawn "brightnessctl" "set" "5%-"; }
      }
    '';
  };

  flake.nixosModules.whirl-home-manager = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "hm-backup";
      extraSpecialArgs = {inherit inputs;};
      users.martin.imports = [
        self.homeModules.martin
        self.homeModules.martin-whirl
        self.homeModules.whirl-home
        self.homeModules.niri
        self.homeModules.noctalia
        self.homeModules.icons-cursors
        self.homeModules.stylix
        self.homeModules.wayland-idle-inhibitor
        inputs.stylix.homeModules.stylix
        inputs.nvf.homeManagerModules.nvf
        inputs.wayland-pipewire-idle-inhibit.homeModules.default
        inputs.zen-browser-flake.homeModules.beta
      ];
    };
  };
}
