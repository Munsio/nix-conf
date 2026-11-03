{inputs, ...}: {
  flake.nixosModules.xremap = {...}: {
    imports = [inputs.xremap-flake.nixosModules.default];

    services.xremap = {
      enable = true;
      serviceMode = "user";
      userName = "martin";
      withHypr = true;
      watch = true;

      config.keymap = [
        {
          name = "macOS-style editing shortcuts from the Keychron (Mac mode)";
          # By USB id: the K1 Max types through more than one evdev node.
          device.only = [
            "ids:0x3434:0x0a10" # K1 Max
            "ids:0x3434:0xd030" # Keychron Link dongle
          ];
          # Ghostty binds super+c/v/a natively (features/ghostty.nix) and has no
          # cut/undo actions; stepping aside here lets those fire instead of
          # eating the raw Super combo before Ghostty sees it.
          application.not = ["com.mitchellh.ghostty"];
          remap = {
            "Super-c" = "C-c";
            "Super-v" = "C-v";
            "Super-x" = "C-x";
            "Super-z" = "C-z";
            "Super-a" = "C-a";
            "Super-l" = "C-l";
            "Super-t" = "C-t";
            "Super-w" = "C-w";
            "Super-r" = "C-r";
          };
        }
      ];
    };
  };
}
