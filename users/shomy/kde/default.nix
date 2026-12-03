{
  lib,
  config,
  ...
}: let
  basePath = "${config.system.flakePath}/users/shomy/kde/config";
in {
  imports = [
    ./kdePackages.nix
  ];

  config = lib.mkIf (config.desktop.environment == "kde") {
    homix = {
      ".config/ksmserverrc".symlink = "${basePath}/ksmserverrc";

      # Ensure that Alt+Tab works as expected, since it broke lol
      ".config/kglobalshortcutsrc" = {
        text = ''
          [kwin]
          Walk Through Windows=Alt+Tab,Alt+Tab,Walk Through Windows
          Walk Through Windows (Reverse)=Alt+Shift+Tab,Alt+Shift+Tab,Walk Through Windows (Reverse)
        '';
        copy = true;
      };

      ".config/kcminputrc" = {
        text = ''
          [Mouse]
          cursorTheme=${config.desktop.theme.cursorTheme}
        '';
        copy = true;
      };

      ".config/plasmarc" = {
        text = ''
          [Theme]
          name=rose-pine-moonlight
        '';
        copy = true;
      };

      ".config/kwinrc" = {
        text = ''
          [NightColor]
          Active=true
          DayTemperature=6500
          Mode=Constant
          NightTemperature=3500
          TransitionTime=1000

          [Plugins]
          translucencyEnabled=true
          wobblywindowsEnabled=true
          kwin4_effect_shapecornersEnabled=true
          screenedgeEnabled=false

          [Round-Corners]
          InactiveOutlineThickness=0
          InactiveSecondOutlineThickness=0
          OutlineThickness=0
          SecondOutlineThickness=0

          [org.kde.kdecoration2]
          library[$i]=org.kde.darkly
          theme[$i]=Darkly
        '';
        copy = true;
      };
    };
  };
}
