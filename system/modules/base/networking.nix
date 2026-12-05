{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    networkmanagerapplet
    networkmanager
  ];

  networking.networkmanager.enable = true;
  networking.nftables.enable = true;

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [];
    allowedUDPPorts = [];
    rejectPackets = true;

    trustedInterfaces = ["Mihomo"];
    extraReversePathFilterRules = ''
      iifname { "Mihomo" } accept comment "trusted interface"
    '';
  };
}
