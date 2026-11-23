# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  pkgs,
  ...
}:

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

  networking.hostName = "nixos"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Disable the X11 windowing system (I'm using wayland).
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

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  programs.droidcam.enable = false;

  programs.steam.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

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

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  services.vice.enable = true;

  services.lerd = {
    enable = true;
    user = "luana";
    useHostPHP = true;
  };

  age.secrets.rootCA-key.enable = true;
}
