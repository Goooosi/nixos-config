top@{ inputs, ... }:
{
  flake.nixosConfigurations.acer = inputs.nixpkgs.lib.nixosSystem {
    modules = [ top.config.flake.modules.nixos.acer ];
  };

  flake.modules.nixos.acer = {
    imports =
      (with inputs.self.modules.nixos; [
        base
        acer-battery
        mongodb
      ])
      ++ [
        # ./_acer/hardware-configuration.nix
      ];
    hardware.facter.enable = true;
    hardware.facter.reportPath = ./_acer/facter.json;
    services.acer-battery.enable = true;
    fileSystems."/" = {
      device = "/dev/disk/by-uuid/f60122bf-3077-4cb5-9228-d865b48e4fd2";
      fsType = "ext4";
    };

    fileSystems."/boot" = {
      device = "/dev/disk/by-uuid/5389-F850";
      fsType = "vfat";
      options = [
        "fmask=0077"
        "dmask=0077"
      ];
    };

    system.stateVersion = "26.05";
    networking.hostName = "acer";
  };
}
