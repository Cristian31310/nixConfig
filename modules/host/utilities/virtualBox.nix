{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    vbox = {
      enable = lib.mkEnableOption "Enable VirtualBox";
      # Hacer una función que añada nuevos usuarios en miembros de vboxusers
    };
  };

  config = lib.mkIf config.vbox.enable {
    virtualisation.virtualbox = {
      host = {
        enable = true;
        # enableExtensionPack = true;
      };
      guest = {
        enable = true;
        dragAndDrop = true;
        clipboard = true;
      };
    };
    users.extraGroups.vboxusers.members = ["ea-nasir" "root"];
  };
}
