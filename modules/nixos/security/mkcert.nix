{ lib, config, ... }:

let
  cfg = config.security.mkcert;
in
{
  options.security.mkcert = {
    enable = lib.mkEnableOption "mkcert local CA";

    caRoot = lib.mkOption {
      type = lib.types.path;
      default = "/var/lib/mkcert";
      description = "Directory exported as CAROOT.";
    };

    group = lib.mkOption {
      type = lib.types.str;
      default = "mkcert";
      description = "Group allowed to read the CA key and issue certificates.";
    };

    users = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = ''
        Users added to the mkcert group. Anyone in this group can read the
        CA key, i.e. can mint certificates the hosts trust.
      '';
    };

    rootCA = {
      certFile = lib.mkOption {
        type = lib.types.path;
        description = "Public root CA certificate (copied to the store).";
      };

      keyFile = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        example = "/run/agenix/rootCA-key";
        description = ''
          Runtime path of the root CA private key. If null, only the CA
          is trusted and no certificates can be issued.
        '';
      };

      trustSystemWide = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Add the root CA to the system trust store.";
      };
    };
  };

  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = cfg.rootCA.keyFile == null || !lib.hasPrefix builtins.storeDir cfg.rootCA.keyFile;
        message = "security.mkcert.rootCA.keyFile must not live in the Nix store.";
      }
    ];

    environment.sessionVariables.CAROOT = toString cfg.caRoot;

    users.groups.${cfg.group} = { };
    users.users = lib.genAttrs cfg.users (_: {
      extraGroups = [ cfg.group ];
    });

    security.pki.certificateFiles = lib.mkIf cfg.rootCA.trustSystemWide [ cfg.rootCA.certFile ];

    systemd.tmpfiles.rules = [
      "d ${cfg.caRoot} 0755 root root - -"
      "L+ ${cfg.caRoot}/rootCA.pem - - - - ${cfg.rootCA.certFile}"
    ]
    ++ lib.optionals (cfg.rootCA.keyFile != null) [
      "L+ ${cfg.caRoot}/rootCA-key.pem - - - - ${cfg.rootCA.keyFile}"
    ];
  };
}
