{ pkgs, ... }:

{
  imports = [
    ./hardware.nix
    ./users.nix
  ];

  latte = {
    hardware = {
      printers.epsonL3150.enable = true;
    };

    profiles = {
      graphical.enable = true;
      workstation.enable = true;
      gaming.enable = true;
    };

    desktop.gnome.enable = true;
  };

  hardware.alsa.autoMuteDisabledCards = [ "PCH" ];

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = false;
    branch = "legacy_580";
    disableHdmiAudio = true;
  };
  environment.sessionVariables.LIBVA_DRIVER_NAME = "nvidia";

  hardware.opentabletdriver = {
    enable = true;
    daemon.autoStart = false;
  };

  # This machine has issues with power management due to nvidia.
  services.power-profiles-daemon.enable = false;

  # This machine has issues with suspend due to nvidia.
  systemd.targets.suspend.enable = false;
  systemd.targets.hibernate.enable = false;
  systemd.targets.hybrid-sleep.enable = false;

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 4096;
    }
  ];

  networking.networkmanager.enable = true;

  services.xserver.enable = false;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "altgr-intl";
  };

  programs.zsh.enable = true;
  programs.starship.enable = true;

  programs.neovim.enable = true;

  latte.packages = {
    inherit (pkgs)
      easyeffects
      ;
  };

  programs.droidcam.enable = false;

  programs.steam.enable = true;

  programs.appimage.enable = true;

  services.flatpak = {
    enable = true;
    packages = [
      # keep-sorted start
      "app.zen_browser.zen"
      "com.bitwarden.desktop"
      "com.brave.Browser"
      "com.github.tchx84.Flatseal"
      "com.usebottles.bottles"
      "io.dbeaver.DBeaverCommunity"
      "io.github.flattool.Warehouse"
      "org.telegram.desktop"
      # keep-sorted end
    ];
  };

  services.syncthing = {
    enable = true;
    user = "luana";
    dataDir = "/home/luana";
    openDefaultPorts = true;
    # settings.options = {
    #   globalAnnounceEnabled = false;
    # };
  };

  services.mysql = {
    enable = true;
    autoStart = false;
  };

  virtualisation.podman.enable = true;

  services.vice.enable = true;

  services.lerd = {
    enable = true;
    user = "luana";
    useHostPHP = true;
  };

  age.secrets.rootCA-key.enable = true;
}
