{
  config,
  pkgs,
  ...
}:

let
  skipMetaCheck = drv: drv.overridePythonAttrs (_: {
    dontCheckPythonMetadata = true;
  });
in

{
  nixpkgs.overlays = [
    (final: prev: {
      proton-vpn = skipMetaCheck prev.proton-vpn;
      nitrokey-app2 = skipMetaCheck prev.nitrokey-app2;
    })
  ];

  imports = [
    ./boot.nix
    ./systemSettings.nix
    ../../secrets/sops.nix
  ];

  users.mutableUsers = false; # So sops can generate userpasswords.

  users.users = {
    root.hashedPasswordFile = config.sops.secrets."hashedPassword/root".path;
    jonathan = {
      group = "wheel";
      hashedPasswordFile = config.sops.secrets."hashedPassword/jonathan".path;
      isNormalUser = true;
      shell = pkgs.zsh;
      extraGroups = [
        "libvirtd"
        "docker"
        "dialout"
        "networkmanager"
        "wireshark"
      ];
    };
  };
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
  };

  virtualisation = {
    podman = {
      enable = true;
    };
    containers = {
      enable = true;
    };
  };

  programs = {
    steam = {
      enable = true;
    };
    wireshark = {
      enable = true;
    };
    zsh = {
      enable = true;
    };
    seahorse = {
      enable = true;
    };
    dconf = {
      enable = true; # for easyeffects
    };
  };

  hardware = {
    opentabletdriver = {
      enable = true;
      daemon = {
        enable = true;
      };
    };
    bluetooth = {
      enable = true;
    };
  };

  services = {
    tuned.enable = true;
    upower.enable = true;
    keyd = {
      enable = true;
      keyboards = import ../../modules/nixos/keyd.nix;
    };
  };

  environment = {
    systemPackages = with pkgs; [
      sops
      neovim
    ];
    variables = {
      EDITOR = "nvim";
    };
  };
  fonts = {
    packages = with pkgs; [
      comic-mono
      corefonts
      nerd-fonts.symbols-only
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
    ];
    fontconfig.defaultFonts.emoji = [
    "Noto Color Emoji"
  ];

  };
  xdg = {
    portal = {
      enable = true;
      wlr.enable = true;
      config.common.default = "*";
    };
  };
  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  networking.networkmanager.enable = true;

  system.stateVersion = "25.05"; # Did you read the comment? DO NOT CHANGE THIS VALUE.
}
