{...}: {
  flake.nixosModules.print = {
    services.printing.enable = true;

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

    # "everywhere" queries the printer live, so wait for network and retry
    systemd.services.ensure-printers = {
      wants = ["network-online.target"];
      after = ["network-online.target"];
      startLimitIntervalSec = 600;
      startLimitBurst = 10;
      serviceConfig = {
        Restart = "on-failure";
        RestartSec = 30;
      };
    };
  };
}
