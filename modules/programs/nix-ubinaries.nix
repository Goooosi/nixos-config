{ ... }:
{
  flake.modules.nixos.nix-unpatched-binaries = { pkgs, ... }: {
        programs.nix-ld.enable = true;
    programs.nix-ld.libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      fuse3
      alsa-lib
      libX11
      libXcursor
      libXrandr
      libXext
    ];
    };
}
