{ ... }:

{
  users.users.anas = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "input" "ydotool" "gamemode" "lp" "scanner" "i2c" ];
  };

  environment.localBinInPath = true;
}
