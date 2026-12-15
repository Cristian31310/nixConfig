{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  # Incluir aquí waybar
  options = {
    noctalia = {
      enable = lib.mkEnableOption "Enable noctalia";
    };
  };

  config = lib.mkIf config.noctalia.enable {
    environment.systemPackages = [
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
