{pkgs, config, ...}: {
  environment.systemPackages = [pkgs.ghostty];

  homix.".config/ghostty/config" = {
    text = ''
      theme = "${if config.desktop.environment == "niri" then "noctalia" else "Rose Pine Moon"}"
      shell-integration = fish

      bold-is-bright = "true"

      keybind = ctrl+shift+r=reload_config
    '';
    copy = true;
  };
}
