{
  config,
  lib,
  pkgs,
  ...
}: let
  settingsIni = pkgs.writeText "gtk-settings.ini" config.desktop.theme.gtkSettingsIni;
in {
  config = lib.mkIf config.desktop.active {
    homix = {
      ".config/gtk-3.0/settings.ini".symlink = "${settingsIni}";
      ".config/gtk-4.0/settings.ini".symlink = "${settingsIni}";
    };
  };
}
