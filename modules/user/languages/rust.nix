{ pkgs, inputs, lib, ... }:
{

  home.packages = with pkgs; [
    gcc
    rustc
    cargo
  ];

}
