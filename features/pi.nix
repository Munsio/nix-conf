{inputs, ...}: {
  flake.homeModules.pi = {pkgs, ...}: let
    pi = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.pi;
    # npm and git are needed by `pi install` for npm:/git: sources
    piWrapped = pkgs.symlinkJoin {
      name = "pi-wrapped-${pi.version}";
      paths = [pi];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/pi --suffix PATH : ${pkgs.lib.makeBinPath [pkgs.nodejs pkgs.git]}
      '';
    };
  in {
    home.packages = [piWrapped];
  };
}
