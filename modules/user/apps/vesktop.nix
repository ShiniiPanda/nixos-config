{ pkgs, lib, ... }: {
  programs.vesktop = {
    enable = true;
    vencord = { useSystem = true; };
  };
}
