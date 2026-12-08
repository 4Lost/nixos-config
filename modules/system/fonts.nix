{ ... }:

{
  flake.modules.nixos.font-desktop =
    { lib, pkgs, ... }:

    {
      options.font.size = 20;
    };

  flake.modules.nixos.font-laptop =
    { lib, pkgs, ... }:

    {
      options.font.size = 9;
    };

  flake.modules.nixos.font =
    { lib, pkgs, ... }:

    {
      options = {
        font = {
          name = lib.mkOption {
            type = lib.types.str;
            default = "Fira Code";
          };

          size = lib.mkOption {
            type = lib.types.number;
            default = 11;
          };

          package = lib.mkOption {
            type = lib.types.package;
            default = pkgs.fira-code;
          };
        };

        icon = {
          name = lib.mkOption {
            type = lib.types.str;
            default = "Oranchelo";
          };

          package = lib.mkOption {
            type = lib.types.package;
            default = pkgs.oranchelo-icon-theme;
          };
        };
      };
    };
}
