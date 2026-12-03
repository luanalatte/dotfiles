{
  self,
  self',
  lib,
  config,
  inputs,
  inputs',
  ...
}:

let
  cfg = config.latte.system.home-manager;
in
{
  config = lib.mkIf cfg.enable {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      extraSpecialArgs = {
        inherit
          self
          self'
          inputs
          inputs'
          ;
      };
      backupFileExtension = "bak";

      users = lib.genAttrs config.latte.system.users (name: {
        imports = [ ./${name} ];
      });

      sharedModules = [
        (self + /modules/home/default.nix)
        {
          latte.desktop = config.latte.desktop;
          latte.profiles = config.latte.profiles;
        }
      ];
    };
  };
}
