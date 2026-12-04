{
  inputs,
  lib,
  config,
  ...
}: {
  imports = [
    ./app/app-module.nix
    ./hardware/hardware-modules.nix
    ./system/system-module.nix
    ./utilities/utils-modules.nix
    ./terminal/terminal-module.nix
  ];
}
