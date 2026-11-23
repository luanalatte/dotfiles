{
  lib,
  config,
  inputs,
  ...
}:

{
  imports = [ inputs.agenix.nixosModules.default ];

  # setting it manually because I don't always have sshd enabled
  age.identityPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

  age.secrets = {
    rootCA-key = {
      enable = lib.mkDefault false;
      file = ../../secrets/rootCA-key.age;
      owner = "root";
      group = config.security.mkcert.group;
      mode = "0440";
    };
  };

  security.mkcert =
    let
      secrets = config.age.secrets;
    in
    {
      rootCA = {
        certFile = ../../secrets/rootCA.pem;
        keyFile = lib.mkIf secrets.rootCA-key.enable secrets.rootCA-key.path;
      };
    };
}
