{ ... }:
{
  flake.modules.nixos.gtk = {
    security.polkit.enable = true;
    programs.dconf.enable = true;
    services.gvfs.enable = true;
  };
}
