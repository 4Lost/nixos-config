{ ... }:

{
  flake.modules.homeManager.catppuccin-gtk =
    {
      config,
      font,
      icon,
      pkgs,
      ...
    }:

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
          inherit (font) name package;
        };

        iconTheme = {
          inherit (icon) name package;
        };
      };
    };
}
