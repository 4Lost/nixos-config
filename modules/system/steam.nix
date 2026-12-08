{ ... }:

{
  flake.modules.nixos.steam =
    { pkgs, ... }:

    {
      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;

        extraCompatPackages = with pkgs; [
          proton-ge-bin
        ];
      };

      hardware.graphics = {
        enable = true;
        enable32Bit = true; # Crucial for running 32-bit games (like Wine/Proton)
        extraPackages = [
          pkgs.mesa.opencl # for old graphic cards
        ];
      };

      services.xserver.videoDrivers = [ "amdgpu" ];
    };
}
