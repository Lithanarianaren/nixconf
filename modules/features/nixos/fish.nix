{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    eza
  ];
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set -g fish_greeting
    '';

    shellAbbrs = {
      sodu = "sudo";
      update = "cd ~/nixos && nix flake update && sudo nixos-rebuild switch --flake ~/nixos#nixos-vivobook";
      rebuild = "sudo nixos-rebuild switch --flake ~/nixos#nixos-vivobook";
    };
    
    shellAliases = {
      vi = "vim";
      svi = "sudo vim";
      svim = "sudo vim";
      v = "vim";
      sv = "sudo vim";
      please = "sudo";
      ls = "eza";

    };

    shellFunctions = {
      y.body = ''
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
	command yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
		builtin cd -- "$cwd"
	end
	command rm -f -- "$tmp"
      '';
    };
  };
}
