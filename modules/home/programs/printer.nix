{ ... }:

{
  flake.modules.homeManager.printer =
    { pkgs, ... }:

    {
      home.packages = with pkgs; [
        # bambu-studio
        freecad
        gnumake
        openscad
        prusa-slicer
      ];
    };
}
