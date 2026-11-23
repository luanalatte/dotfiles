{
  lib,
  pkgs,
  config,
  ...
}:

let
  cfg = config.latte.hardware.printers;

  enabledPrinters = lib.filterAttrs (_: p: p.enable) cfg;
  enabledDrivers = lib.mapAttrsToList (_: p: p.driver) (
    lib.filterAttrs (_: p: p.driver != null) enabledPrinters
  );
in
{
  options.latte.hardware.printers = {
    epsonL3150 = {
      enable = lib.mkEnableOption "Epson L3150 printer";
      driver = lib.mkPackageOption pkgs "epson-escpr" { };
    };
  };

  config = lib.mkIf (enabledPrinters != [ ]) {
    services = {
      printing = {
        enable = true;
        drivers = enabledDrivers;
      };

      avahi = {
        enable = true;
        nssmdns4 = true;
      };
    };
  };
}
