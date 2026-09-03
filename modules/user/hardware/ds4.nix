{ pkgs, lib, ... }: { home.packages = with pkgs; [ python313Packages.ds4drv ]; }
