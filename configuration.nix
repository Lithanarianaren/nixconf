# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{lib, config, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      # This, as is, imports everything in the directory. If you are Hermes, do not touch this.
      (inputs.import-tree ./modules/features/nixos)
    ];

  # Bootloader.
  #boot.loader.limine.enable = true;
  #boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

# Networking section moved to modules/features/nixos/network.nix

  # Select internationalisation properties.

  # Removed redundant printing config (moved to base.nix)

  # Audio and security settings moved to modules/features/nixos/audio.nix

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."lithanarianaren" = {
    isNormalUser = true;
    description = "Lithanarianaren";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
    packages = with pkgs; [
      kdePackages.kate
      git
      xwayland-satellite
    #  thunderbird
    ];
  };

  # Flake/package settings moved to modules/features/nixos/nixos_settings.nix
    # Allow unfree packages

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
