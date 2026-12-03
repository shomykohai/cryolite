{
  config,
  lib,
  pkgs,
  pkgsUnstable,
  ...
}: let
  basePath = "${config.system.flakePath}/users/shomy/kde/config";
in {
  config = lib.mkIf config.desktop.active {
    environment.variables = {
      QT_STYLE_OVERRIDE = "darkly";
    };

    users.users.shomy.packages = [
      (pkgsUnstable.darkly.override {
        kdePackages = pkgs.kdePackages;
      })
    ];

    # Qt/KDE applications read their palette and icon theme from these two files
    # regardless of which session is running, so they are not Plasma-specific.
    homix = {
      ".config/kdeglobals".symlink = "${basePath}/kdeglobals";
      ".config/darklyrc".symlink = "${basePath}/darklyrc";
    };
  };
}
