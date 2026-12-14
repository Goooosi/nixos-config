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
      ++ [ ./_acer/hardware-configuration.nix ];
    hardware.facter.enable = true;
    hardware.facter.reportPath = ./_acer/facter.json;
    services.acer-battery.enable = true;

    system.stateVersion = "26.05";
    networking.hostName = "acer";
  };
}
