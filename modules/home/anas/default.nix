{ pkgs, ... }:

{
  imports = [ ./obsidian.nix ];

  home.username = "anas";
  home.homeDirectory = "/home/anas";
  home.stateVersion = "26.05";

  programs.git.enable = true;
  programs.git.settings.credential.helper = "!gh auth git-credential";
  programs.git.settings.user.name = "anas";
  programs.git.settings.user.email = "anasmo.dev@gmail.com";
  programs.yazi = {
    enable = true;
    # colours and layout come from najm (najm setup yazi)
    settings = {
      mgr = {
        show_hidden = true;
        ratio = [ 1 3 3 ];
        sort_by = "natural";
        scrolloff = 8;
      };
      preview = {
        max_width = 1200;
        max_height = 1600;
        image_filter = "lanczos3";
        image_quality = 90;
      };
    };
  };
  # settings and colours come from najm (najm setup mpv)
  programs.mpv = {
    enable = true;
    scripts = with pkgs.mpvScripts; [
      thumbfast # pictures on the seek bar
      mpris # media keys and najm's player
    ];
  };

  home.packages = with pkgs; [
    fish
    starship
    fastfetch
    eza
    bat
    zoxide
    fzf
    neovim
    ripgrep
    fd
    gcc
    gnumake
    unzip
    tree-sitter
    nodejs
    nil
    lua-language-server
    pyright
    typescript-language-server
    bash-language-server
    bibata-cursors
  ];

  programs.home-manager.enable = true;
}
