{...}: {
  flake.darwinModules.omniwm = {
    homebrew.casks = ["omniwm"];
  };

  flake.homeModules.omniwm = {
    config,
    lib,
    ...
  }: {
    # Out-of-store link so OmniWM's Settings window writes back into the repo
    xdg.configFile."omniwm/settings.toml" = lib.mkIf (builtins.pathExists ./settings.toml) {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-conf/features/omniwm/settings.toml";
    };
  };
}
