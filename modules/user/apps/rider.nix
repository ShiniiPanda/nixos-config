{ config, lib, pkgs-stable, ... }:
let
  cfg = config.localModules.jetbrains.rider.enable;
in
{
  options.localModules.jetbrains.rider.enable = lib.mkEnableOption "Enable Rider IDE";
  config = lib.mkIf cfg {  
    home.packages = with pkgs-stable.jetbrains; [
      rider
    ];
  };
}
