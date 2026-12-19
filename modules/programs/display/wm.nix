{ ... }:
{
  flake.modules.nixos.wm = { pkgs, ... }: {
    programs.niri.enable = true;
    environment.systemPackages = with pkgs; [
      brightnessctl
      playerctl
    ];
  };
}
