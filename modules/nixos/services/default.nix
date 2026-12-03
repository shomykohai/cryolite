{
  lib,
  config,
  pkgsUnstable,
  ...
}: {
  imports = [
    ./binary-cache.nix
    ./syncthing.nix
    ./upower.nix
    ./udev.nix
    ./qemu.nix
  ];

  services.envfs.enable = true;
  services.envfs.package = pkgsUnstable.envfs;
  services.btrfs.autoScrub.enable = true;
  services.btrfs.autoScrub.interval = "weekly";

  services.speechd.enable = false;
  services.orca.enable = false;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable CUPS to print documents.
  services.printing.enable = false;
  services.journald = {
    storage = "persistent";
  };

  services.gnome.gnome-keyring.enable = lib.mkIf (config.desktop.environment != "kde") true;
}
