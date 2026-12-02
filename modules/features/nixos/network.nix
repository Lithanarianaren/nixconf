# Networking module settings
{pkgs, inputs, ...}: {
  networking.hostName = "nixos-vivobook"; # Define your hostname.
  networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Enable networking
  networking.networkmanager.enable = true;
  networking.nameservers = ["1.1.1.1" "8.8.8.8"];
  
  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };
}
