{
  lib,
  config,
  ...
}:

let
  cfg = config.hardware.nvidia;
in
{
  options.hardware.nvidia = {
    disableHdmiAudio = lib.mkEnableOption "NVIDIA HDMI/DisplayPort audio";
  };

  config = lib.mkIf cfg.enabled {
    hardware.nvidia.nvidiaSettings = lib.mkDefault false;

    services.udev.extraRules = lib.mkIf cfg.disableHdmiAudio ''
      ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{remove}="1"
    ''; # NVIDIA HDMI audio device
  };
}
