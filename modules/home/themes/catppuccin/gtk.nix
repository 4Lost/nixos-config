{ ... }:

{
  flake.modules.homeManager.catppuccin-gtk =
    { config, pkgs, ... }:

    {
      home.packages = with pkgs; [ dconf ];

      gtk = {
        enable = true;

        theme = {
          name = "Catppuccin-Mocha-Compact-Pink-Dark";

          package = pkgs.catppuccin-gtk.override {
            accents = [ "pink" ];
            size = "compact";
            tweaks = [ "rimless" ];
            variant = "mocha";
          };
        };

        font = {
          package = config.font.package;
          name = config.font.name;
        };

        iconTheme = {
          package = config.icon.package;
          name = config.icon.name;
        };
      };
    };
}
