{ pkgs, ... }:
{
  home.packages = with pkgs; [
    nemo
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = "dolphin.desktop";
    };
  };
}
