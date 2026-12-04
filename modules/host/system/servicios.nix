{
  config,
  pkgs,
  inputs,
  ...
}: {
  services = {
    # Keyboard
    xserver = {
      xkb = {
        layout = "es";
        variant = "dvorak";
      };
    };

    #Flatpack
    flatpak.enable = true;

    # DisplayManager, Session Manager
    displayManager.lemurs.enable = true;

    # Discos, CDs, cds
    udisks2.enable = true;
    udev.enable = true;
    udev.extraRules = ''
      # Optical Drive access for K3b
      KERNEL=="sr[0-9]*", GROUP="cdrom", MODE="0660"
    '';
  };
}
