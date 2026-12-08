{ ... }:

{
  flake.modules.nixos.boot =

    { ... }:

    {
      boot.loader = {
        systemd-boot = {
          enable = true;
          configurationLimit = 120;
        };

        efi.canTouchEfiVariables = true;
      };

      #     boot = {
      #       resumeDevice = "/dev/mapper/cryptsystem";
      #       kernelParams = [
      #         "resume_offset=533760"
      #         "mem_sleep_default=deep"
      #       ];
      #     };
      #
      #     powerManagement.enable = true;
      #
      #
      # systemd.sleep.settings.Sleep = {
      #   HibernateDelaySec = "30m";
      #   SuspendState = "mem";
      # };
    };
}
