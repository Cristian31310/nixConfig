{
  inputs,
  lib,
  config,
  ...
}: {
  imports = [
    ./displayManagers.nix
    ./DM.nix
    ./networking.nix
    ./security.nix
    ./servicios.nix
    ./users.nix
    ./conf.nix
    ./ssh.nix
    ./noctalia.nix
  ];
}
