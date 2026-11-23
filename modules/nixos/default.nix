{ inputs, ... }:

{
  _class = "nixos";

  imports = [
    # keep-sorted start prefix_order=../,../../,./
    ../generic
    ../../home
    ./boot
    ./desktop
    ./environment
    ./hardware
    ./programs
    ./secrets.nix
    ./security
    ./services
    ./system
    ./users
    (inputs.vice + "/nix/module.nix") # manually importing bc vice's flake's nixosModule sets nixpkgs.overlays
    inputs.home-manager.nixosModules.default
    inputs.nix-flatpak.nixosModules.nix-flatpak
    # keep-sorted end
  ];
}
