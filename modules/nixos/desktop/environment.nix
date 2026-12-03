{
  config,
  lib,
  pkgs,
  pkgsUnstable,
  frostix,
  ...
}: let
  cfg = config.desktop;

  environments = {
    kde = {
      displayManager = "sddm";

      qt = {
        platformTheme = "kde";
        style = null;
      };

      theme = {
        gtkTheme = "Breeze";
      };

      packages = [
        frostix.rose-pine-moonlight-kde
        pkgs.kdePackages.breeze-gtk
        pkgsUnstable.whitesur-kde
      ];
    };

    gnome = {
      displayManager = "gdm";

      qt = {
        platformTheme = "gnome";
        style = "adwaita-dark";
      };

      theme = {};

      packages = [];
    };

    niri = {
      displayManager = "sddm";

      qt = {
        platformTheme = "kde";
        style = null;
      };

      theme = {};

      packages = [
        pkgs.polkit_gnome
        pkgsUnstable.xwayland-satellite
        pkgs.kdePackages.ark
      ];
    };
  };

  defaultPalette = import ./palette.nix;

  sharedPackages = [
    pkgs.glib
    pkgs.qt6.qtsvg
    pkgs.qt6Packages.qtwayland
    pkgs.adwaita-icon-theme
    pkgsUnstable.whitesur-cursors
    frostix.mignon-pastel-icons.dark
  ];

  active = cfg.environment != "none";

  selected = environments.${cfg.environment};

  pick = group: key: fallback:
    if active
    then selected.${group}.${key} or fallback
    else fallback;
in {
  options.desktop = {
    environment = lib.mkOption {
      type = lib.types.enum (["none"] ++ builtins.attrNames environments);
      default = "none";
      example = "niri";
      description = ''
        Desktop environment to configure.
      '';
    };

    active = lib.mkOption {
      type = lib.types.bool;
      internal = true;
      default = active;
      description = "Whether a desktop environment is configured at all.";
    };

    displayManager = lib.mkOption {
      type = lib.types.enum ["none" "sddm" "gdm"];
      default =
        if active
        then selected.displayManager
        else "none";
      description = "Display manager to run for the selected desktop environment.";
    };

    packages = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default =
        if active
        then sharedPackages ++ selected.packages
        else [];
      description = "Packages installed system wide for the selected desktop environment.";
    };

    qt = {
      platformTheme = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = pick "qt" "platformTheme" null;
        description = "Value for `qt.platformTheme`.";
      };

      style = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = pick "qt" "style" null;
        description = "Value for `qt.style`. Null leaves `QT_STYLE_OVERRIDE` to the session.";
      };
    };

    theme = {
      iconTheme = lib.mkOption {
        type = lib.types.str;
        default = pick "theme" "iconTheme" "Mignon-pastel-dark";
        description = "Freedesktop icon theme name shared by GTK, Qt and KDE.";
      };

      gtkTheme = lib.mkOption {
        type = lib.types.str;
        default = pick "theme" "gtkTheme" "Adwaita";
        description = "GTK widget theme name.";
      };

      cursorTheme = lib.mkOption {
        type = lib.types.str;
        default = pick "theme" "cursorTheme" "WhiteSur-cursors";
        description = "XCursor theme name.";
      };

      cursorSize = lib.mkOption {
        type = lib.types.int;
        default = pick "theme" "cursorSize" 24;
        description = "XCursor size in pixels.";
      };

      font = lib.mkOption {
        type = lib.types.str;
        default = pick "theme" "font" "Noto Sans 10";
        description = "Default interface font.";
      };

      monospaceFont = lib.mkOption {
        type = lib.types.str;
        default = pick "theme" "monospaceFont" "Hack 10";
        description = "Default monospace font.";
      };

      paletteName = lib.mkOption {
        type = lib.types.str;
        default = pick "theme" "paletteName" "cryolite";
        description = "Name under which `desktop.theme.colors` is exposed to shells that read named schemes.";
      };

      colors = lib.mkOption {
        type = lib.types.attrs;
        default = pick "theme" "colors" defaultPalette;
        description = ''
          Colour palette, as `dark` and `light` variants.
        '';
      };

      gtkSettingsIni = lib.mkOption {
        type = lib.types.lines;
        internal = true;
        default = ''
          [Settings]
          gtk-application-prefer-dark-theme=true
          gtk-theme-name=${cfg.theme.gtkTheme}
          gtk-icon-theme-name=${cfg.theme.iconTheme}
          gtk-cursor-theme-name=${cfg.theme.cursorTheme}
          gtk-cursor-theme-size=${toString cfg.theme.cursorSize}
          gtk-font-name=${cfg.theme.font}
          gtk-enable-animations=true
          gtk-decoration-layout=icon:minimize,maximize,close
          gtk-primary-button-warps-slider=true
        '';
        description = "Rendered GTK 3/4 settings.ini contents from `desktop.theme`.";
      };
    };
  };

  config = lib.mkIf active {
    environment.systemPackages = cfg.packages;

    services.xserver.enable = false;
  };
}
