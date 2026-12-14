{ inputs, ... }:
{
  flake.modules.nixos.base = { ... }: {

    # make root unlogable
    users.users.root.hashedPassword = "!";
    # auto nix garbage collection and optimization
    # and unfree pkgs
    nix.optimise.automatic = true;
    nixpkgs.config.allowUnfree = true;
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
    # flakes
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    # all modules
    imports =
      with inputs.self.modules.nixos;
      [
        boot
        hardware
        network
        tailscale
        power
        buildCache
        fonts
        misc
        appImage
        flatpak
        nix-unpatched-binaries
        wm
        zi
        home-manager
        shell
        portals
        gtk
      ]
      ++ [ inputs.umbreon-qylock.nixosModules.default ];
    system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
  };
}
