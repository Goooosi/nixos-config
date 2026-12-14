{ inputs, ... }: {
  flake.modules.homeManager.packages = { pkgs, ... }: {

    programs.obsidian = {
      enable = true;
      vaults.notes.target = "Documents/Obsidian";
      defaultSettings.app = {
        alwaysUpdateLinks = true;
        spellcheck = true;
      };
    };
    home.packages = with pkgs; [
      btop
      firefox
      libsecret
      mpv
      nautilus
      postman
      proton-vpn
      resources
      usbimager
      vesktop
      wvkbd
      localsend
      lazygit
      librewolf
      fastfetch
<<<<<<< HEAD:modules/programs/packages.nix
      inputs.sony-headphones-client.packages.${pkgs.stdenv.hostPlatform.system}.default
      rnote
=======
      android-studio
      android-tools
      # (pkgs.callPackage ../../pkgs/sony-headphones.nix { })
>>>>>>> 91014f0 (e):modules/homeManager/packages.nix
    ];
  };
}
