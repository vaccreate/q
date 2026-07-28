{ config, lib, pkgs, ... }:

{
  # ==================== ЗАГРУЗКА ====================
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ==================== ПРОИЗВОДИТЕЛЬНОСТЬ ====================
  powerManagement.cpuFreqGovernor = "performance";
  services.thermald.enable = false;

  # ==================== ГРАФИКА ====================
  services.xserver.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.displayManager.lightdm.enable = true;

  hardware.opengl.enable = true;
  services.xserver.videoDrivers = [ "radeon" ];

  # ==================== КЛАВИАТУРА И МЫШЬ ====================
  services.xserver.layout = "us,ru";
  services.xserver.xkbOptions = "grp:win_space_toggle";
  services.xserver.libinput.enable = true;

  # ==================== BLUETOOTH ====================
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # ==================== ЗВУК ====================
  sound.enable = true;
  hardware.pulseaudio.enable = true;

  # ==================== СЕТЬ ====================
  networking.networkmanager.enable = true;
  networking.hostName = "nixos-pc";
  networking.nftables.enable = true;

  # ==================== ZAPRET ====================
  services.zapret = {
    enable = true;
    params = [
      "--dpi-desync=fake,disorder2"
      "--dpi-desync-ttl=1"
      "--dpi-desync-autottl=2"
    ];
  };

  # ==================== ПОЛЬЗОВАТЕЛЬ ====================
  users.users.chbp = {
    isNormalUser = true;
    initialPassword = "qwe123";
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "input" "bluetooth" ];
  };

  security.sudo.extraRules = [
    {
      users = [ "chbp" ];
      commands = [
        {
          command = "ALL";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  # ==================== ПРОГРАММЫ ====================
  environment.systemPackages = with pkgs; [
    firefox
    vlc
    obs-studio
    qbittorrent
    sl
    cmatrix
    cmus
    cava
    fish
    thefuck
    geany
    nano
    git
    wget
    curl
    steam
    wine
    winetricks
    bluez-alsa
    pulseaudio
    pavucontrol
    neofetch
    htop
    lm_sensors
    xfce4-terminal
    xfce4-whiskermenu-plugin
    networkmanagerapplet
  ];

  # ==================== НЕ ДАЁМ ПК ЗАСЫПАТЬ ====================
  systemd.targets.sleep.enable = false;
  systemd.targets.suspend.enable = false;
  systemd.targets.hibernate.enable = false;

  # ==================== ВЕРСИЯ ====================
  system.stateVersion = "24.11";
}
