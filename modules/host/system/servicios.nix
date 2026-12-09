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

    # Discos, CDs, cds
    udisks2.enable = true;
  };
}
