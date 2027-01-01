{ ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];
  networking.networkmanager.connectionConfig = {
    "ipv4.dhcp-send-hostname" = false;
    "ipv6.dhcp-send-hostname" = false;
};
  networking.firewall = rec {
    allowedTCPPortRanges = [ { from = 1714; to = 1764; } ]; #KDEconnect port ranges.
    allowedUDPPortRanges = allowedTCPPortRanges;
  };
}
