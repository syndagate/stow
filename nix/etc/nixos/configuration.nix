{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  boot.loader.grub.useOSProber = true;

  networking.hostName = "dwlap";
  # networking.wireless.enable = true;

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Berlin";

  i18n.defaultLocale = "de_DE.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  console.keyMap = "de";

  users.users.dw = {
    isNormalUser = true;
    description = "dw";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };
  users.defaultUserShell = pkgs.zsh;

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # editor
    neovim

    # hyprland
    kitty
    hyprland
    hyprlock
    hyprpaper
    hypridle
    hyprshot
    hyprcursor
    waybar
    wofi
    swaynotificationcenter
    libnotify

    # browser
    librewolf

    # filebrowser
    mc

    # utilities
    stow
    git
    wget
    curl
    tmux
    starship
    rose-pine-hyprcursor
  ];

  environment.shells = with pkgs; [ bash zsh ];

  programs.hyprland.enable = true;
  programs.regreet.enable = true;
  programs.direnv.enable = true;
  programs.zsh = {
    enable = true;
    syntaxHighlighting.enable = true; 
    enableCompletion = true;
    autosuggestions.enable = true;
    histSize = 15000;
    shellAliases = {
      l = "ls";
      ll = "ls -l";
      la = "ls -la";
    };
  };

  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.KbdInteractiveAuthentication = false;

  fonts.packages = with pkgs; [
    font-awesome
    cascadia-code
  ];

  networking.firewall.enable = false;

  system.stateVersion = "25.11";

}

