{ inputs, ... }: {
  flake.modules.homeManager.packages = { pkgs, ... }: {
    imports = [ inputs.SonyHeadphonesClient.homeModules.default ];
    programs.SonyHeadphonesClient = {
      enable = true;
      pauseMediaOnRemove = true;
      mpris.enable = true;
    };
    programs.obsidian = {
      enable = true;
      vaults.notes.target = "Documents/Obsidian";
      defaultSettings.app = {
        alwaysUpdateLinks = true;
        spellcheck = true;
      };
    };
    services.mpris-proxy.enable = true;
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
      rnote
      android-studio
      android-tools
    ];
  };
}
