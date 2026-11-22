{ config, ... }:

{
  networking.wg-quick.interfaces.wg0 = {
    listenPort = 51820;
    privateKeyFile = config.sops.secrets."wireguard/private_key".path;
    type = "amneziawg";
    table = "main";
    autostart = true;
    peers = [
      {
        # Laptop
        publicKey = "EVkqvBRG38Kp7VMIbVBfm9IzrJcc3AK73FXzSyMXgzk=";
        presharedKeyFile = config.sops.secrets."wireguard/preshared_key".path;
        persistentKeepalive = 25;
        allowedIPs = [ "192.168.2.2/32" ];
      }
    ];
  };
  networking.firewall.allowedUDPPorts = [ 51820 ];
}

