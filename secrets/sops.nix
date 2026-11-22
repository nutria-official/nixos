{
  sops = {
    defaultSopsFile = ./secrets.yaml;
    defaultSopsFormat = "yaml";
    age = {
      keyFile = "/etc/sops/age/keys.txt";
    };
    secrets = {
      "hashedPassword/root" = {
        neededForUsers = true;
      };
      "hashedPassword/jonathan" = {
        neededForUsers = true;
      };
      "searxng_secret_key" = {};
      "wireguard/private_key" = {};
      "wireguard/preshared_key" = {};
      "holesail" = {};
    };
  };
}
