{ pkgs-latest, ... }:
{
	home.packages = with pkgs-latest; [ me3 ];
}
