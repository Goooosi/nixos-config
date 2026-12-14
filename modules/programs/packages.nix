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
      inputs.sony-headphones-client.packages.${pkgs.stdenv.hostPlatform.system}.default
      rnote
      android-studio
      android-tools
    ];
  };
}
