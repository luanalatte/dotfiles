{ config, ... }:

{
  _class = "homeManager";

  imports = [
    # keep-sorted start
    ../generic
    ./desktop
    ./programs
    # keep-sorted end
  ];

  programs.home-manager.enable = true;

  home.stateVersion = config.latte.system.stateVersion;
}
