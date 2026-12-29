{ ... }:
{

  flake.modules.nixos.acer-battery =
    { config, lib, ... }:
    {
      options.services.acer-battery.enable = lib.mkEnableOption "Acer 80% Battery Charge Limit Support";

      config = lib.mkIf config.services.acer-battery.enable {
        boot.kernelModules = [ "acer-wmi-battery" ];
        services.upower.enable = true;
      };
    };
  flake.modules.nixos.legion-fan-curve =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      lenovo-legion = pkgs.lenovo-legion.overrideAttrs (_: {
        dontCheckPythonMetadata = true;
      });
      legion_cli = lib.getExe' lenovo-legion "legion_cli";
      curveFile = ./legion-fan-curve.yaml;
    in
    {
      environment.systemPackages = [ lenovo-legion ];
      boot.kernelModules = [ "legion-laptop" ];
      boot.extraModulePackages = [
        (config.boot.kernelPackages.lenovo-legion-module.overrideAttrs (old: {
          postInstall = (old.postInstall or "") + ''
            for ko in $out/lib/modules/*/kernel/drivers/platform/x86/legion-laptop.ko; do
              ${lib.getExe pkgs.kmodigest} "$ko"
            done
          '';
        }))
      ];

      systemd.services.lenovo-legion-fancurve = {
        path = with pkgs; [
          bash
          coreutils
        ];
        description = "Apply custom hardware fan curve for Lenovo Legion";
        wantedBy = [ "multi-user.target" ];
        after = [ "systemd-modules-load.service" ];
        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
        };
        script = ''
          ${legion_cli} lockfancontroller-disable
          ${legion_cli} fan-unlock-enable || true
          ${legion_cli} fancurve-write-file-to-hw ${curveFile}
        '';
      };
    };

}
