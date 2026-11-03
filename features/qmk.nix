{...}: {
  flake.nixosModules.qmk = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      qmk
    ];

    services.udev.packages = with pkgs; [
      qmk-udev-rules
    ];

    hardware.keyboard.qmk.enable = true;
  };
}
