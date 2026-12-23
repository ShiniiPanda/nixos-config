{ pkgs, ... }:
{
	programs.nix-ld = {
		enable = true;
		libraries = with pkgs; [
			libpulseaudio
			pipewire
			alsa-lib
		];
	};
}
