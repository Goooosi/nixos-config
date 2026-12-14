top@{ inputs, ... }:
let
  user = top.config.flake.meta.username;
in
{
  flake.nixosConfigurations.legion = inputs.nixpkgs.lib.nixosSystem {
    modules = [ top.config.flake.modules.nixos.legion ];
  };

  flake.modules.nixos.legion = {
    imports =
      (with inputs.self.modules.nixos; [
        base 
        audio
        guitar
        game
        nvidia
        legion-fan-curve
      ])
      ++ [
        # ./_legion/hardware-configuration.nix
        inputs.nix-flatpak.nixosModules.nix-flatpak
      ];

    home-manager.users.${user}.imports = [ inputs.self.modules.homeManager.music ];

    services.flatpak = {
      packages = [
        "org.jellyfin.JellyfinDesktop"
        "org.kde.kcolorchooser"
        "fr.handbrake.ghb"
      ];
    };
    hardware.facter.enable = true;
    hardware.facter.reportPath = ./_legion/facter.json;
    fileSystems."/" = {
      device = "/dev/disk/by-uuid/3d506471-8e02-44c9-9026-c54c3501ad60";
      fsType = "ext4";
    };

    fileSystems."/boot" = {
      device = "/dev/disk/by-uuid/F84B-A505";
      fsType = "vfat";
      options = [
        "fmask=0077"
        "dmask=0077"
      ];
    };

    system.stateVersion = "26.05";
    networking.hostName = "legion";
  };
}
