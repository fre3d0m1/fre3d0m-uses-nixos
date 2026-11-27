{ pkgs, ... }:
{
  home.packages = with pkgs; [
    osu-lazer-bin
    easyeffects
    affine
    protontricks
    p7zip
    sgdboop
    jetbrains.idea
    jetbrains.webstorm
    unzip
    fastfetch
    vlc
    pureref
    pavucontrol
    imv
    unrar
    anki
    efibootmgr
    protonup-qt
    appimage-run
  ];
}
