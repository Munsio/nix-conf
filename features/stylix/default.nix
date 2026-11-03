{...}: {
  flake.homeModules.stylix = {pkgs, ...}: {
    # The qt target pulls in Kvantum Manager; stylix writes the Kvantum config itself.
    xdg.dataFile."applications/kvantummanager.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=Kvantum Manager
      Exec=kvantummanager
      NoDisplay=true
    '';

    stylix = {
      enable = true;
      autoEnable = false;
      image = ./wallpapers/nord-trees.jpg;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/everforest-dark-hard.yaml";
      polarity = "dark";

      targets = {
        hyprland = {
          enable = true;
          hyprpaper.enable = true;
        };

        gtk.enable = true;
        qt.enable = true;

        font-packages.enable = true;
      };

      fonts = {
        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font Mono";
        };
        sansSerif = {
          package = pkgs.dejavu_fonts;
          name = "DejaVu Sans";
        };
        serif = {
          package = pkgs.dejavu_fonts;
          name = "DejaVu Serif";
        };

        sizes = {
          applications = 10;
          terminal = 12;
          desktop = 10;
          popups = 10;
        };
      };

      cursor = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
        size = 22;
      };
    };
  };
}
