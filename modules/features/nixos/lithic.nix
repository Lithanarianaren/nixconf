{inputs, pkgs, ...}: let
  lithicPkg = inputs.lithic.packages.${pkgs.stdenv.hostPlatform.system}.lithic;
in {
  environment.systemPackages = [
    lithicPkg
    pkgs.cairo
    pkgs.dotnetCorePackages.runtime_10_0-bin
    pkgs.gtk3
    pkgs.mesa
    pkgs.libglvnd
    pkgs.libX11
    pkgs.libXcursor
    pkgs.libXi
    pkgs.libXrandr
    pkgs.libXinerama
  ];

  environment.sessionVariables = {
    DOTNET_ROOT = "${pkgs.dotnetCorePackages.runtime_10_0-bin}/share/dotnet";
    LIBGL_DRIVERS_PATH = "/run/opengl-driver/lib/dri";
    LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
      pkgs.libglvnd
      pkgs.cairo
      pkgs.mesa
      pkgs.gtk3
      pkgs.libX11
      pkgs.libXcursor
      pkgs.libXi
      pkgs.libXrandr
      pkgs.libXinerama
    ];
  };


  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = [
    pkgs.gtk3
    pkgs.cairo
    pkgs.mesa
    pkgs.libglvnd
    pkgs.libX11
    pkgs.libXcursor
    pkgs.libXi
    pkgs.libXrandr
    pkgs.libXinerama
    pkgs.pipewire
    pkgs.pulseaudio
    pkgs.alsa-lib
  ];
}

