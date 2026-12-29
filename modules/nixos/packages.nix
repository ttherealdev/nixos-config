{ pkgs, inputs, ... }:

{
 # Kiri
  
  programs.yazi.enable = true;
  programs.ydotool.enable = true;
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    gh
    kitty
    fuzzel
    claude-code

    vesktop
    discord
    zoom-us
    brave
    telegram-desktop
    zed-editor
    bun
    rustup
    pnpm
    nodejs
    openrgb-with-all-plugins
    quickshell

    (python3.withPackages (ps: [ ps.pillow ps.materialyoucolor ]))
    cliphist
    wl-clipboard
    grim
    swappy
    gpu-screen-recorder
    ffmpeg
    libnotify
    brightnessctl
    playerctl
    hyprsunset
    hyprpicker
    gammastep
    pulseaudio
    hyprlock
    hypridle
    swaylock
    xwayland-satellite
    pwvucontrol
    cava

    swayimg
    pkgs.codex
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.strata.packages.${pkgs.stdenv.hostPlatform.system}.default
    whatsie
  ];
}
