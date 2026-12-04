{
  inputs,
  lib,
  config,
  ...
}: {
  imports = [
    ./audio.nix
    ./bluetooth.nix
    # ./cds.nix
    ./nvidia.nix
  ];
}
