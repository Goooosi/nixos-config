{ ... }:
{
  flake.modules.nixos.appImage = { pkgs, ... }: {
    programs.appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override {
        extraPkgs = pkgs: [
          pkgs.python312
        ];
      };
    };

  };
}
