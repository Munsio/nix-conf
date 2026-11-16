{...}: {
  flake.nixosModules.print = {pkgs, ...}: {
    services = {
      printing = {
        enable = true;
        drivers = with pkgs; [
          hplip
        ];
      };
    };

    hardware.printers = {
      ensureDefaultPrinter = "HP_Laser_107w";
      ensurePrinters = [
        {
          name = "HP_Laser_107w";
          description = "HP Laser 107w";
          location = "cups.treml.group";
          deviceUri = "ipp://cups.treml.group:631/printers/HP_Laser_107w";
          model = "everywhere";
          ppdOptions.PageSize = "A4";
        }
      ];
    };
  };
}
