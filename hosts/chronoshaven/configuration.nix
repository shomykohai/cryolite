{
  config,
  pkgs,
  lib,
  inputs,
  ...
}: {
  imports = [
    # Import default configuration first
    inputs.self.nixosModules.default
    ./hardware-configuration.nix
    ./touchpad.nix

    # Host specific packages
    ./packages.nix

    # Users
    inputs.self.nixosModules.shomy
  ];

  networking.hostName = "chronoshaven";

  system.flakePath = "/etc/cryolite/cryolite";

  zramSwap = {
    memoryPercent = 1024 * 6; # 6GB
  };

  # nvidia drivers fail to build with a kernel newer than 6.12
  # so, force it back just for this host (I should get a better unit)
  boot.kernelPackages = lib.mkForce pkgs.linuxPackages_6_12;
  desktop.environment = "kde";
  services.qemu.enable = true;

  ## TODO: Put in a more secure place
  secrets.ageKeyPath = "/home/shomy/.config/sops/age/keys.txt";
}
