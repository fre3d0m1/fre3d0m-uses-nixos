{ pkgs, ... }:
{
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc.lib
    zlib
    libpng
    libjpeg
    libwebp

    libx11
    libxext
    libxrender
    libxcursor
    libxfixes
    libxi
    libxrandr
    libxinerama
    libxxf86vm

    libxcb
    libxau
    libxdmcp
    xcbutil
    xcbutilcursor
    xcbutilkeysyms
    xcbutilrenderutil
    xcbutilwm

    wayland
    libxkbcommon

    libGL
    libglvnd
    mesa
    vulkan-loader
    vulkan-validation-layers

    libpulseaudio
    alsa-lib
    pipewire
    openal

    glib
    cairo
    pango
    fontconfig
    freetype
    udev
  ];
}
