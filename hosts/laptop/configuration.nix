{ ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];
  networking.firewall = rec {
    allowedTCPPortRanges = [ { from = 1714; to = 1764; } ]; #KDEconnect port ranges.
    allowedUDPPortRanges = allowedTCPPortRanges;
  };
}
