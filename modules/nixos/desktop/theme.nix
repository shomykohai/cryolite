{
  config,
  lib,
  ...
}: let
  cfg = config.desktop;

  theme = cfg.theme;
in {
  config = lib.mkIf cfg.active {
    programs.dconf.enable = true;

    programs.dconf.profiles.user.databases = [
      {
        settings."org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
          gtk-theme = theme.gtkTheme;
          icon-theme = theme.iconTheme;
          cursor-theme = theme.cursorTheme;
          cursor-size = lib.gvariant.mkInt32 theme.cursorSize;
          font-name = theme.font;
          monospace-font-name = theme.monospaceFont;
          enable-animations = true;
        };
      }
    ];

    environment.etc = {
      "xdg/gtk-3.0/settings.ini".text = theme.gtkSettingsIni;
      "xdg/gtk-4.0/settings.ini".text = theme.gtkSettingsIni;
    };

    environment.sessionVariables = {
      XCURSOR_THEME = theme.cursorTheme;
      XCURSOR_SIZE = toString theme.cursorSize;
    };
  };
}
