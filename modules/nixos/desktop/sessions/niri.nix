{
  config,
  lib,
  pkgs,
  pkgsUnstable,
  ...
}: {
  config = lib.mkIf (config.desktop.environment == "niri") {
    programs.niri.enable = lib.mkDefault true;
    programs.niri.package = pkgsUnstable.niri;

    xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.kdePackages.xdg-desktop-portal-kde pkgs.xdg-desktop-portal-gnome ];
      config.niri.default = lib.mkForce [ "gnome" ];
      config.niri."org.freedesktop.impl.portal.FileChooser" = [ "kde" ];
    };

    systemd.user.services.polkit-gnome-authentication-agent-1 = {
      description = "PolicyKit authentication agent";
      partOf = ["graphical-session.target"];
      after = ["graphical-session.target"];
      wantedBy = ["graphical-session.target"];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };
  };
}
