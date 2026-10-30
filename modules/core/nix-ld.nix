{ pkgs, ... }:
{
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc.lib
    zlib
    libpng
    libjpeg
    libwebp

    # X11 & Display Libraries
    xorg.libX11
    xorg.libXext
    xorg.libXrender
    xorg.libXcursor
    xorg.libXfixes
    xorg.libXi
    xorg.libXrandr
    xorg.libXinerama
    xorg.libXxf86vm # Often used by games for fullscreen mode switches

    # XCB Libraries
    libxcb
    xorg.libXau
    xorg.libXdmcp
    xcbutil
    xcbutilcursor
    xcbutilkeysyms
    xcbutilrenderutil
    xcbutilwm

    # Wayland & Windowing
    wayland
    libxkbcommon

    # Graphics & Rendering (Vulkan/OpenGL/EGL)
    libGL
    libglvnd
    mesa
    vulkan-loader
    vulkan-validation-layers

    # Audio & Multimedia
    libpulseaudio
    alsa-lib
    pipewire
    openal

    # GTK / Pango / Font / Misc Dependencies
    glib
    cairo
    pango
    fontconfig
    freetype
    udev
  ];
}
