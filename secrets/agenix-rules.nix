let
  luana = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIT91LhiZJ40NAbgE/QATjPQ3Fu+ABN5L6VBgL7avFFp luana@nixos";

  desktop = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINVuH/pfVg2JlLJzhKzRDJr+Ykgv4Xwg4mqduYcYi+h8 root@nixos";
in
{
  "rootCA-key.age".publicKeys = [
    luana
    desktop
  ];
}
