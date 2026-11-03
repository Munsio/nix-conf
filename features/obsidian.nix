{...}: {
  flake.homeModules.obsidian = {
    config,
    lib,
    pkgs,
    ...
  }: {
    home.packages = [
      pkgs.obsidian
    ];

    wayland.windowManager.hyprland.extraConfig = lib.mkIf config.wayland.windowManager.hyprland.enable ''
      hl.on("workspace.created", function(ws)
        if ws.name == "special:obsidian" and ws.is_empty then
          hl.exec_cmd("obsidian", { workspace = "special:obsidian silent" })
        end
      end)
      hl.window_rule({ match = { class = "^(obsidian|md\\.obsidian\\.Obsidian)$" }, workspace = "special:obsidian" })
      hl.bind("ALT + O", hl.dsp.workspace.toggle_special("obsidian"))
    '';
  };
}
