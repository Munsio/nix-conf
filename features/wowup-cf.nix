{...}: {
  flake.homeModules.wowup-cf = {pkgs, ...}: {
    home.packages = [pkgs.unstable.wowup-cf];
  };
}
