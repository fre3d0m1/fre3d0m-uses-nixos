{ pkgs, ... }:
{
  programs.dconf.enable = true;

  xdg.portal = {
    enable = true;

    config = {
      common.default = [ "gtk" ];
    };

    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  environment.sessionVariables = {

    SGDBOOP_DEBUG = "1";
    WLR_RENDERER = "vulkan";

    NIXOS_OZONE_WL = "1";

    LIBVA_DRIVER_NAME = "nvidia";
    XDG_SESSION_TYPE = "wayland";
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";

    # Prevents crash/invisible cursor issues on NVIDIA
    # WLR_NO_HARDWARE_CURSORS = "1";

    XCURSOR_THEME = "catppuccin-mocha-dark-cursors";
    XCURSOR_SIZE = "24";

    GTK_IM_MODULE = "wayland";
    QT_IM_MODULE = "fcitx";
    XMODIFIERS = "@im=fcitx";
  };
}
