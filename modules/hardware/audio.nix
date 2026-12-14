{ ... }:
{
  flake.modules.nixos.audio = { pkgs, ... }: {
    security.rtkit.enable = true;

    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;

      extraConfig.pipewire."99-echo-cancel"."context.modules" = [
        {
          name = "libpipewire-module-echo-cancel";
          args = {
            "library.name" = "aec/libspa-aec-webrtc";
            "node.latency" = "960/48000";
            "capture.props" = {
              "node.name" = "Echo Cancellation Capture";
              "target.object" = "alsa_input.pci-0000_34_00.6.analog-stereo";
            };
            "source.props" = {
              "node.name" = "Echo Cancellation Source";
              "priority.session" = 3000;
            };
            "sink.props" = {
              "node.name" = "Echo Cancellation Sink";
              "priority.session" = 3000;
            };
            "playback.props" = {
              "node.name" = "Echo Cancellation Playback";
              "target.object" = "alsa_output.pci-0000_34_00.6.analog-stereo";
            };
            "aec.args" = {
              "webrtc.gain_control" = true;
            };
          };
        }
      ];
    };

    systemd.user.services.internal-mic-port = {
      description = "Force internal mic port";
      wantedBy = [ "default.target" ];
      after = [
        "wireplumber.service"
        "pipewire-pulse.service"
      ];
      serviceConfig = {
        Type = "oneshot";
        ExecStartPre = "${pkgs.coreutils}/bin/sleep 3";
        ExecStart = "${pkgs.pulseaudio}/bin/pactl set-source-port alsa_input.pci-0000_34_00.6.analog-stereo analog-input-internal-mic";
      };
    };
  };
  flake.modules.nixos.guitar = { ... }: {
    security.rtkit.enable = true;

    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      # jack.enable = true;

      extraConfig.pipewire."99-latency"."context.properties" = {
        "default.clock.quantum" = 256;
        "default.clock.min-quantum" = 64;
        "default.clock.max-quantum" = 2048;
      };
    };

    environment.variables = {
      LV2_PATH = "/run/current-system/sw/lib/lv2:/etc/profiles/per-user/$USER/lib/lv2:$HOME/.lv2";
      VST3_PATH = "/run/current-system/sw/lib/vst3:/etc/profiles/per-user/$USER/lib/vst3:$HOME/.vst3";
    };

    security.pam.loginLimits = [
      {
        domain = "@audio";
        item = "memlock";
        type = "-";
        value = "unlimited";
      }
      {
        domain = "@audio";
        item = "rtprio";
        type = "-";
        value = "99";
      }
    ];
  };
}
