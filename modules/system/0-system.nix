{ self, ... }:

{
  flake.modules.nixos.system =
    { ... }:

    {
      imports = with self.modules.nixos; [
        audio
        boot
        configuration
        font
        home-manager
        impermanence
        mounts
        printer
        sops
        steam
      ];
    };
}
