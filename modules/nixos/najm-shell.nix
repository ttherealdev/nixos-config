{ pkgs, inputs, ... }:

{
  fonts.packages = with pkgs; [
    inter
    material-symbols
    noto-fonts
    noto-fonts-color-emoji
    twitter-color-emoji     # Twemoji, like Discord
    whatsapp-emoji-font     # WhatsApp's, close to Apple's
    openmoji-color          # OpenMoji, hand-drawn and open
    noto-fonts-emoji-blob-bin  # Google's old blobs
    serenityos-emoji-font   # pixel art
    nerd-fonts.jetbrains-mono
  ];

  environment.systemPackages = with pkgs; [
    qt6.qtmultimedia
    ddcutil   # > DDC/CI 
    fd        # launcher file search package
  ];

  # ddcutil talks to monitors over I2C; the user needs the i2c group (users.nix)
  hardware.i2c.enable = true;

  # Sunshine
  services.sunshine = {
    enable = true;
    autoStart = false;
    openFirewall = true;  # Moonlight's ports (47984-48010)
    capSysAdmin = false;  
  };

  environment.variables.QML2_IMPORT_PATH = [
    "${pkgs.qt6.qtmultimedia}/lib/qt-6/qml"
    "${inputs.m3shapes.packages.${pkgs.stdenv.hostPlatform.system}.default}/lib/qt-6/qml"
  ];
}
