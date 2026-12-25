
{ config, pkgs, pkgs-unstable, clip-organizer-pkg, clip-organizer-niri-pkg, /* niri-scratchpad-pkg, */  waybar-mic-monitor-pkg, replay-notify-pkg, tsugi-pkg, ... }: {
  home.username = "ethan";
  home.homeDirectory = "/home/ethan";
  home.stateVersion = "26.05";

  imports = [
    #./modules/hyprland.nix
    ./modules/kitty.nix
    ./modules/bash.nix
    ./modules/wofi.nix
    ./modules/git.nix
    ./modules/nvim
    ./modules/fuzzel.nix
    ./modules/services.nix
  ];

  xdg.configFile = {
    "hypr/hyprland.lua".source = ./hypr/hyprland.lua;
    "pypr/config.toml".source = ./hypr/pyprland.toml;

    "niri/config.kdl".source = ./niri/config.kdl;
    "tsugi/config.toml".source = ./niri/tsugi/config.toml;
    "tsugi/profiles/startup.toml".source = ./niri/tsugi/profiles/startup.toml;

    "waybar/hypr/config".source = ./waybar/hypr/config;
    "waybar/hypr/style.css".source = ./waybar/hypr/style.css;
    "waybar/hypr/scripts".source = ./waybar/hypr/scripts;
    "waybar/hypr/assets".source = ./waybar/hypr/assets;
    "waybar/hypr/themes".source = ./waybar/hypr/themes;

    "waybar/niri/config".source = ./waybar/niri/config;
    "waybar/niri/style.css".source = ./waybar/niri/style.css;
    "waybar/niri/scripts".source = ./waybar/niri/scripts;
    "waybar/niri/assets".source = ./waybar/niri/assets;
    "waybar/niri/themes".source = ./waybar/niri/themes;

    "swaync/config.json".source = ./swaync/config.json;
    "swaync/style.css".source = ./swaync/style.css;
  };

  programs.starship = {
    enable = true;
    enableBashIntegration = true;
  };

  services.easyeffects.enable = true;

  home.packages = with pkgs; [
    # Coding
    #neovim
    cmake
    gcc
    gnumake
    go
    # Desktop
    hyprshot
    pyprland
    pulsemixer
    htop
    waybar
    swaynotificationcenter
    libnotify
    #kdePackages.dolphin
    awww
    fuzzel
    tsugi-pkg
    # Misc
    clip-organizer-pkg
    clip-organizer-niri-pkg
    #niri-scratchpad-pkg
    waybar-mic-monitor-pkg
    replay-notify-pkg
    playerctl
    ffmpeg
    mpv
    imv
    sox
    celluloid
    evtest
    xwayland-satellite
    tigervnc
    # Apps
    discord
    pkgs-unstable.vesktop
    xournalpp
    zed-editor
    obs-studio
    obs-cmd
    bitwarden-desktop
    easyeffects
    fastfetch
    nerdfetch
    kdePackages.kdenlive
    krita
    obsidian
    # Fonts
    nerd-fonts.hurmit
    nerd-fonts.code-new-roman
    # Gaming
    #steam
    millennium-steam
    r2modman
    prismlauncher
    ryubing
    dolphin-emu 
  ];
}
