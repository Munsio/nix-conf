{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.vortex-home-manager = {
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
        self.homeModules.martin-vortex
        self.homeModules.stylix
        self.homeModules.lutris
        self.homeModules.wowup-cf
        self.homeModules.niri
        self.homeModules.fuzzel
        self.homeModules.ghostty
        self.homeModules.vortex-display
        inputs.stylix.homeModules.stylix
        inputs.nvf.homeManagerModules.nvf
        inputs.zen-browser-flake.homeModules.twilight
      ];
    };
  };

  flake.homeModules.vortex-display = {
    # DP-1 is the virtual Sunshine display (EDID set in hosts/vortex/default.nix);
    # HDMI-A-2 is the real monitor for emergency local access.
    xdg.configFile."niri/config.kdl".text = ''
      output "DP-1" {
          mode "3440x1440"
          position x=0 y=0
      }

      output "HDMI-A-2" {
          position x=3440 y=0
      }

      debug {
          // Fullscreen games scan out DCC-compressed buffers that Sunshine's KMS capture can't import (crashes it, Sunshine#5471)
          disable-direct-scanout
      }

      // Already logged in by the time a Moonlight session connects
      spawn-at-startup "steam"
    '';
  };
}
