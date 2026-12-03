{
  lib,
  config,
  ...
}:
lib.mkIf (config.desktop.environment == "kde") {
  homix = {
    ".config/kcminputrc" = {
      text = ''
        [Libinput][1267][5][Elan Touchpad]
        DisableWhileTyping=true
        Enabled=true
        LeftHanded=false
        MiddleButtonEmulation=true
        NaturalScroll=true
        PointerAcceleration=0
        TapToClick=true
      '';
      copy = true;
    };
  };
}
