{ pkgs, ... }:
{
  home.packages = with pkgs; [
    kdePackages.kdenlive
    handbrake
  ];
}
