{
  config,
  lib,
  pkgs,
  frostix,
  ...
}: {
  config = lib.mkIf (config.desktop.environment == "kde") {
    users.users.shomy.packages = builtins.attrValues {
      inherit
        (pkgs.kdePackages)
        plasma-integration # Needed for some KDE apps to use Darkly correctly
        bluez-qt
        kde-gtk-config
        krfb # KDE Remote Desktop
        plasma-thunderbolt
        ;

      inherit
        (pkgs)
        plasma-panel-colorizer
        kde-rounded-corners
        ;

      inherit
        (frostix)
        kde-plasma-control-hub
        ;
    };
  };
}
