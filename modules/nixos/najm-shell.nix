{ pkgs, inputs, ... }:

{
  fonts.packages = with pkgs; [
    inter
    material-symbols
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
  ];

  environment.systemPackages = [ pkgs.qt6.qtmultimedia ];

  environment.variables.QML2_IMPORT_PATH = [
    "${pkgs.qt6.qtmultimedia}/lib/qt-6/qml"
    "${inputs.m3shapes.packages.${pkgs.stdenv.hostPlatform.system}.default}/lib/qt-6/qml"
  ];
}
