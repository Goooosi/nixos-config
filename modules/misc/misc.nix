{ ... }:
{
  flake.modules.nixos.misc = { pkgs, ... }: {
    # Set your time zone.
    time.timeZone = "America/New_York";



    # swaylock pam
    security.pam.services.swaylock = { };

    programs.gpu-screen-recorder = {
      enable = true;
      ui.enable = true;
    };
  };
}
