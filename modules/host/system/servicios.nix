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

    # DisplayManager, Session Manager

    openssh.enable = true;

    # Discos, CDs, cds
    udisks2.enable = true;
  };
}
