{...}: {
  flake.darwinModules.omniwm = {
    homebrew.casks = ["omniwm"];
  };

  flake.homeModules.omniwm = {
    config,
    lib,
    ...
  }: {
    xdg.configFile = {
      # Niri-style shortcuts; they override overlapping Settings shortcuts
      "omniwm/init.luau".source = ./init.luau;

      # Out-of-store link so OmniWM's Settings window writes back into the repo
      "omniwm/settings.luau" = lib.mkIf (builtins.pathExists ./settings.luau) {
        source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-conf/features/omniwm/settings.luau";
      };
    };
  };
}
