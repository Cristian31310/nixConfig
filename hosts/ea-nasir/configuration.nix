{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../../modules/host/modules.nix
  ];

  # Gaming
  nvidia = {
    enable = true;
    open = false;
  };

  gaming = {
    enable = true;
    steam.enable = true;
    gamemode.enable = true;
  };

  # Bluetooth
  bluetooth.enable = true;

  # Nvim, Neovim
  neovim.enable = true;

  # VirtualBox
  vbox.enable = true;

  # Audio
  audio = {
    enable = true;
    pipewire.enable = true;
  };

  cds.enable = true;

  desktopsManagers = {
    enable = true;
    hyprland.enable = true;
    niri.enable = true;
  };

  displayManagers = {
    enable = true;
    lemurs.enable = true;
  };

  networking.enable = true;

  ssh.enable = true;
  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.enable = false;
  noctalia.enable = true;
  # Home Manager
  home-manager = {
    useGlobalPkgs = true;
    backupFileExtension = "backup";
    extraSpecialArgs = {inherit inputs;};
    users = {
      "eanasir" = import ./home.nix;
    };
  };

  # Docker
  virtualisation.docker = {
    enable = true;
  };

  hardware.enableAllFirmware = true;

  nix.settings.experimental-features = ["nix-command" "flakes"];
  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).

  system.stateVersion = "25.11"; # Did you read the comment?
}
