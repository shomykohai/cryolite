{
  config,
  lib,
  ...
}: {
  config = lib.mkIf (config.desktop.environment == "gnome") {
    services.desktopManager.gnome.enable = lib.mkDefault true;
  };
}
