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

    # Discos, CDs, cds
    udisks2.enable = true;
  };
}
