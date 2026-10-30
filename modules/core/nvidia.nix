{ config, pkgs, ... }:
{
  # Allow unfree drivers
  nixpkgs.config.allowUnfree = true;

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false; # Keep false on desktop to prevent suspend state drifts
    nvidiaSettings = true;

    # Track the latest available Nvidia driver package on your channel
    # Optional: if you want absolute bleeding-edge beta features, use:
    # package = config.boot.kernelPackages.nvidiaPackages.beta;

    package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
      version = "615.78.08";
      sha256_64bit = "sha256-Pj9t3cLudnoIGFMAr3vjyyhuznZpjS3eNSRZl4LQf/4=";
      sha256_aarch64 = "sha256-UHYBE1AYHoGgMfD9AS/jX+S+N8eCDWUft6qolK9Eejc=";
      openSha256 = "sha256-HBINiOjL0ZJLIAJeNIBYHBnwgUXtNwPPtnFpAI1YwF4=";
      settingsSha256 = "sha256-inDRpG02sdDgHmlqgu/DsgK8OFdOt1fZIYyXdhlGC/c=";
      persistencedSha256 = "sha256-RzeR6Ldct6MUxjnXRyThdh5Y3jjMehTVg85MtwuWNX4=";
    };

    open = true; # Open-source kernel modules (recommended for RTX 20-series and newer)
  };

  # Make sure OpenGL/Vulkan 32-bit and 64-bit drivers are fully exposed to Steam
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
