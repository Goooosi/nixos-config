top@{ inputs, ... }:
let
  user = top.config.flake.meta.username;
in
{
  flake.modules.nixos.${user} = {

    users.users.${user} = {
      isNormalUser = true;
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };

    home-manager.users.${user}.imports = [ inputs.self.modules.homeManager.${user} ];
  };

  flake.modules.homeManager.${user} = {
    imports = with inputs.self.modules.homeManager; [
      desktop
      dotfiles
      spicetify
      zsh
      packages
      neovim
      defaultBrowser 
    ];

    home.stateVersion = "26.05";
  };
}
