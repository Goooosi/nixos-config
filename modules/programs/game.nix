{ inputs, ... }:
{
  flake.modules.nixos.game = { pkgs, ... }: {
    imports = [ inputs.self.modules.nixos.flatpak ];
    programs.steam.enable = true;
    services.flatpak.packages = [ "org.vinegarhq.Sober" ];
    services.flatpak.overrides."org.vinegarhq.Sober".Environment = {
      "__NV_PRIME_RENDER_OFFLOAD" = "1";
      "__GLX_VENDOR_LIBRARY_NAME" = "nvidia";
      "__VK_LAYER_NV_optimus" = "NVIDIA_only";
    };
  };
  flake.modules.homeManager.game = { pkgs, ... }: {
    home.packages = with pkgs; [ prismlauncher ];
  };
}
