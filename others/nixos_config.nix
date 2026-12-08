
# ============================================================
# RAIYAN // NIXOS CONFIGURATION
# Desktop : Hyprland
# Display : SilentSDDM + SDDM
# Shell   : Zsh + Starship
# ============================================================

{ config, lib, pkgs, ... }:

{
  # ----------------------------------------------------------
  # IMPORTS
  # ----------------------------------------------------------

  imports = [
    ./hardware-configuration.nix
  ];

  # ----------------------------------------------------------
  # BOOTLOADER & KERNEL
  # ----------------------------------------------------------

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # ----------------------------------------------------------
  # SYSTEM & NETWORK
  # ----------------------------------------------------------

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Dhaka";

  # ----------------------------------------------------------
  # INTERNATIONALIZATION
  # ----------------------------------------------------------

  i18n.defaultLocale = "en_US.UTF-8";

  # ----------------------------------------------------------
  # FONTS
  # ----------------------------------------------------------

  fonts.fontconfig.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # ----------------------------------------------------------
  # DISPLAY MANAGER: SDDM
  # ----------------------------------------------------------

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  # ----------------------------------------------------------
  # SILENT SDDM THEME
  # ----------------------------------------------------------

  programs.silentSDDM = {
    enable = true;

    theme = "default";

    wayland = {
      enable = true;
      compositor = "kwin";
    };

    backgrounds = {
      mountain = ./wallpapers/login.png;
      };

    settings = {
      "General" = {
        "background-fill-mode" = "fill";
        "enable-animations" = true;
      };

      "LoginScreen" = {
        background = "${./wallpapers/login.png}";
	brightness = -0.14;
        saturation = -0.10;
        blur = 0;
      };

      "LoginScreen.LoginArea" = {
        position = "center";
        margin = -1;
      };

      "LoginScreen.LoginArea.Avatar" = {
        shape = "circle";
        active-size = 76;
        active-border-size = 2;
        active-border-color = "#B9A7F5";
      };

      "LoginScreen.LoginArea.Username" = {
        font-family = "JetBrainsMono Nerd Font";
        font-size = 18;
        font-weight = 700;
        color = "#F4F1FA";
      };

      "LoginScreen.LoginArea.PasswordInput" = {
        width = 280;
        height = 42;
        font-family = "JetBrainsMono Nerd Font";
        font-size = 13;
        content-color = "#F4F1FA";
        background-color = "#171923";
        background-opacity = 0.82;
        border-size = 1;
        border-color = "#6D6682";
        border-radius-left = 12;
        border-radius-right = 12;
      };

      "LoginScreen.LoginArea.LoginButton" = {
        background-color = "#B9A7F5";
        background-opacity = 1.0;
        active-background-color = "#C9BBFA";
        active-background-opacity = 1.0;
        content-color = "#17131F";
        active-content-color = "#17131F";
        border-radius-left = 12;
        border-radius-right = 12;
        font-size = 13;
        font-weight = 700;
      };
    };
  };

  # ----------------------------------------------------------
  # HYPRLAND
  # ----------------------------------------------------------

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # ----------------------------------------------------------
  # SESSION VARIABLES
  # ----------------------------------------------------------

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";

    HYPRCURSOR_THEME = "Bibata-Modern-Classic";
    HYPRCURSOR_SIZE = "24";
  };

  # ----------------------------------------------------------
  # AUDIO
  # ----------------------------------------------------------

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  # ----------------------------------------------------------
  # USER ACCOUNT
  # ----------------------------------------------------------

  users.users.raiyan = {
    isNormalUser = true;
    description = "Raiyan";

    extraGroups = [
      "wheel"
      "networkmanager"
    ];

    packages = with pkgs; [
      tree
    ];
  };

  users.defaultUserShell = pkgs.zsh;

  # ----------------------------------------------------------
  # ZSH
  # ----------------------------------------------------------

  programs.zsh = {
    enable = true;
    enableCompletion = true;

    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ll = "ls -lah";
      cls = "clear";
      update = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
    };

    histSize = 10000;
    histFile = "$HOME/.zsh_history";
  };

  # ----------------------------------------------------------
  # STARSHIP
  # ----------------------------------------------------------

  programs.starship.enable = true;

  # ----------------------------------------------------------
  # BROWSER
  # ----------------------------------------------------------

  programs.firefox.enable = true;

  # ----------------------------------------------------------
  # APPIMAGE
  # ----------------------------------------------------------

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # ----------------------------------------------------------
  # GAMING: STEAM
  # ----------------------------------------------------------

  programs.steam = {
    enable = true;

    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  programs.gamemode.enable = true;

  # ----------------------------------------------------------
  # NIX-LD
  # For running some precompiled Linux applications
  # ----------------------------------------------------------

  programs.nix-ld = {
    enable = true;

    libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      glib
      expat

      # GTK / Browser
      nspr
      nss
      atk
      at-spi2-atk
      at-spi2-core
      cups
      dbus
      cairo
      gtk3
      pango
      fontconfig
      freetype

      # Audio
      alsa-lib

      # Desktop
      libsecret
      libnotify
      udev

      # Graphics
      mesa
      libgbm
      libdrm
      libGL
      libglvnd

      # X11
      xorg.libX11
      xorg.libXcursor
      xorg.libXi
      xorg.libXcomposite
      xorg.libXdamage
      xorg.libXext
      xorg.libXfixes
      xorg.libXrandr
      xorg.libXinerama
      xorg.libxcb
      xorg.libxkbfile

      # Wayland
      wayland
      libxkbcommon
    ];
  };

  # ----------------------------------------------------------
  # FLATPAK
  # ----------------------------------------------------------

  services.flatpak.enable = true;

  # ----------------------------------------------------------
  # DESKTOP SERVICES
  # ----------------------------------------------------------

  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # ----------------------------------------------------------
  # SYSTEM PACKAGES
  # ----------------------------------------------------------

  environment.systemPackages = with pkgs; [

    # Editors
    vim
    neovim
    vscode

    # Programming
    python3

    # C / C++
    gcc
    clang
    gdb
    gnumake
    cmake
    ninja
    binutils
    gnum4
    autoconf
    automake
    libtool

    # GTK development
    glib
    pkg-config
    gtk4
    pango
    cairo
    gdk-pixbuf
    graphene

    # Shell
    zsh
    starship
    cmatrix

    # Monitoring
    btop
    htop
    fastfetch

    # Hyprland utilities
    waybar
    wofi
    kitty
    nautilus
    hyprpaper
    hyprlock
    hypridle
    desktop-file-utils
    bibata-cursors

    # Gaming
    steam-run
    mangohud

    # Network / Downloads
    git
    wget
    curl
    unzip
    zip
  ];

  # ----------------------------------------------------------
  # NIX SETTINGS
  # ----------------------------------------------------------

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;

  # ----------------------------------------------------------
  # SYSTEM VERSION
  # ----------------------------------------------------------

  system.stateVersion = "26.05";
}
