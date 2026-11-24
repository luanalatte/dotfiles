{ inputs, ... }:

{
  imports = [ inputs.agenix.nixosModules.default ];

  # setting it manually because I don't always have sshd enabled
  age.identityPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

  age.secrets = { };
}
