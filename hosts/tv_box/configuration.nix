{ pkgs, lib, ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];

  users.users = {
    tv_box = {
      isNormalUser = true;
      description = "tv_box";
      hashedPassword = "!";
      extraGroups = [ "video" "render" "audio" "input" ];
    };
  };

  services.desktopManager.plasma6.enable = true;

  security.pam.services = {
    login.kwallet.enable = lib.mkForce false;
    kde.kwallet.enable = lib.mkForce false;
  };
  services.displayManager = {
    autoLogin = {
      enable = true;
      user = "tv_box";
    };
    sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
    defaultSession = "plasma-bigscreen-wayland";
    sddm = {
      enable = true;
      wayland.enable = true;
    };
  };

  networking.hostName = "tvbox";

  programs = {
   kde-pim.enable = false;  
  };

  xdg.portal.configPackages = [ pkgs.kdePackages.plasma-bigscreen ];

  environment.systemPackages = with pkgs; [
    kdePackages.plasma-workspace
    kdePackages.plasma-bigscreen
    kdePackages.kwin
    kdePackages.kdeconnect-kde
    vacuum-tube
    moonlight-qt
    jellyfin-desktop
    brave-origin
    proton-vpn
  ];

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    elisa
    ark
    discover
    dolphin
    kate
    gwenview
    kmail
    okular
    qrca
  ];

  networking.firewall = rec {
    allowedTCPPortRanges = [ { from = 1714; to = 1764; } ]; #KDEconnect port ranges.
    allowedUDPPortRanges = allowedTCPPortRanges;
  };
}
