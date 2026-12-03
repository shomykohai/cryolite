{
  pkgs,
  pkgsUnstable,
  frostix,
  ...
}: let
  # Stable packages
  stablePackages = [
    frostix.dex2jar
    pkgs.jadx
    pkgs.musescore
    # UART!!
    pkgs.tio
    # MediaTek stuff!!
    frostix.antumbra

    # SBC
    pkgs.sbctl
    pkgs.scrcpy
  ];

  # Up to date packages
  unstablePackages = [
    pkgsUnstable.ghidra
  ];
in {
  environment.systemPackages = stablePackages ++ unstablePackages;
}
