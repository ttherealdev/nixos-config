{ ... }:

{
  users.users.anas = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "input" "ydotool" "gamemode" "lp" "scanner" ];
  };

  environment.localBinInPath = true;
}
