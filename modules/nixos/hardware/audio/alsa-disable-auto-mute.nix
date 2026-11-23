{
  lib,
  config,
  pkgs,
  ...
}:

let
  cfg = config.hardware.alsa;
in
{
  options.hardware.alsa = {
    autoMuteDisabledCards = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      example = [
        "PCH"
        "Generic"
      ];
      description = "ALSA card IDs (the name in brackets in /proc/asound/cards to disable Auto-Mute on.";
    };
  };

  config = lib.mkIf (cfg.autoMuteDisabledCards != [ ]) {
    systemd.services.disable-alsa-auto-mute = {
      description = "Disable ALSA Auto-Mute";
      wantedBy = [
        "sound.target"
        "post-resume.target"
      ];
      after = [
        "sound.target"
        "post-resume.target"
      ];

      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStart = lib.getExe (
          pkgs.writeShellApplication {
            name = "alsa-disable-auto-mute";
            runtimeInputs = [ pkgs.alsa-utils ];
            text = ''
              cards=(${lib.escapeShellArgs cfg.autoMuteDisabledCards})

              for card in "''${cards[@]}"; do
                if amixer -qc "$card" sset 'Auto-Mute Mode' Disabled; then
                  echo "Disabled Auto-Mute for card $card."
                else
                  echo "Failed to disable for card $card." >&2
                fi
              done
            '';
          }
        );
      };
    };
  };
}
