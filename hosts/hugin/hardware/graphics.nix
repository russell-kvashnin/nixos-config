{pkgs, ...}: {
  boot.kernelPackages = pkgs.linuxPackages_latest;

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-compute-runtime
      intel-media-driver
      libva-vdpau-driver
      libvdpau-va-gl
    ];
  };

  # Force iHD (Intel Media Driver) for Ice Lake — avoids conflict with legacy i965 driver
  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";
}
