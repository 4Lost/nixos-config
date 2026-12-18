{ ... }:

{
  flake.modules.nixos.printer =
    { pkgs, ... }:

    {
      environment.systemPackages = with pkgs; [
        cups
        gutenprint
        sane-backends
        sane-airscan
        simple-scan
      ];

      services.printing = {
        enable = true;
        browsed.enable = true;
      };

      services.avahi = {
        enable = true;
        nssmdns4 = true;
      };

      hardware.sane = {
        enable = true;
        netConf = "192.168.0.242";
        extraBackends = [ pkgs.sane-airscan ];
      };

      users.users.elias.extraGroups = [
        "scanner"
        "lp"
      ];
    };
}
