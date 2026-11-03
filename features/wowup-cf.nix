{...}: {
  flake.homeModules.wowup-cf = {pkgs, ...}: {
    home.packages = [pkgs.wowup-cf];
  };
}
