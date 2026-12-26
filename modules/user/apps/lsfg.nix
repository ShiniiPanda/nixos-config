{ pkgs-latest, inputs, ... }:
{
  home.packages = with pkgs-latest; [
    lsfg-vk
    lsfg-vk-ui
  ];
}
