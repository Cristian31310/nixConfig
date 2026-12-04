{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    audio = {
      enable = lib.mkEnableOption "Enable Audio";
      pulseaudio.enable = lib.mkEnableOption "Enable Pulseaudio";
      pipewire.enable = lib.mkEnableOption "Enable Pipewire";
    };
  };

  config = lib.mkIf config.audio.enable {
    services = {
      pipewire = {
        enable = config.audio.pipewire.enable;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        wireplumber.enable = true;
        jack.enable = true;
      };

      pulseaudio.enable = config.audio.pulseaudio.enable; # Use Pipewire, the modern sound subsystem
    };
  };
}
