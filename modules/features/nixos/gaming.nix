{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    prismlauncher
    steam-run
    steamtinkerlaunch
    winetricks
    (heroic.override {
      extraPkgs = pkgs': with pkgs'; [
        gamescope
        gamemode
      ];
    })
  ];

  nixpkgs.overlays = [
    (final: prev: {
      steam = prev.steam.override {
        extraArgs = "-cef-disable-gpu-compositing";
      };
    })
  ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs = {
    steam = {
      enable = true;
      protontricks.enable = true;
    };
    gamemode.enable = true;
    gamescope.enable = true;
  };
}
