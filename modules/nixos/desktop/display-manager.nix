{
  config,
  lib,
  pkgs,
  frostix,
  ...
}: let
  cfg = config.desktop;

  # Hack to make the theme work.
  # Since frostix uses nixpkgs-unstable, we can't mix QT versions.
  # The solution is to override it so it pulls in the same QT version
  # as the system (stable).
  sddmSilentTheme = frostix.sddm-silent-theme.override {
    pkgs = pkgs;
  };
in {
  config = lib.mkMerge [
    (lib.mkIf (cfg.displayManager == "sddm") {
      environment.systemPackages = [sddmSilentTheme];

      services.displayManager.sddm = {
        enable = true;
        wayland.enable = true;
        theme = "silent";
        extraPackages = sddmSilentTheme.propagatedBuildInputs;
        settings = {
          General = {
            GreeterEnvironment = "QML2_IMPORT_PATH=${sddmSilentTheme}/share/sddm/themes/silent/components/,QT_IM_MODULE=qtvirtualkeyboard";
            InputMethod = "qtvirtualkeyboard";
          };
        };
      };
    })

    (lib.mkIf (cfg.displayManager == "gdm") {
      services.displayManager.gdm.enable = true;
    })
  ];
}
