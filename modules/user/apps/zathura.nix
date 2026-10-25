{ pkgs-stable, ... }:

{
  
  programs.zathura = {
    enable = true;
    package = pkgs-stable.zathura;
  };

}
