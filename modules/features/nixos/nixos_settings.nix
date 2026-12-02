# General NixOS configuration settings and overrides
{pkgs, inputs, ...}: {
  nix.settings.substituters = [ "https://cache.nixos.org" ];
  # Allow unfree packages for proprietary software (e.g., certain drivers)
  nixpkgs.config.allowUnfree = true;

  # Enable flake features in the system config
  nix.settings.extra-experimental-features = [ "nix-command" "flakes" ];
}
