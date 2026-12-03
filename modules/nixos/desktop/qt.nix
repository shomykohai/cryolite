{
  config,
  lib,
  ...
}: let
  cfg = config.desktop;
in {
  config = lib.mkIf cfg.active {
    qt = {
      enable = true;
      platformTheme = cfg.qt.platformTheme;
      style = cfg.qt.style;
    };
  };
}
