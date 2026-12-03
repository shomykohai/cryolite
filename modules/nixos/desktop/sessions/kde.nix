{
  config,
  lib,
  pkgs,
  ...
}: {
  config = lib.mkIf (config.desktop.environment == "kde") {
    services.desktopManager.plasma6.enable = lib.mkDefault true;

    xdg.portal.extraPortals = [pkgs.xdg-desktop-portal-gtk];
  };
}
