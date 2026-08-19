{pkgs, ...}: {
  virtualisation.podman = {
    enable = true;

    # Provides a `docker` CLI shim so existing scripts keep working
    dockerCompat = true;

    defaultNetwork.settings.dns_enabled = true;
  };

  environment.systemPackages = [pkgs.podman-compose];
}
