{pkgs,...}:{
  environment.systemPackages = with pkgs; [
    ayugram-desktop
    gparted
    vesktop
    mpvpaper
    bibata-cursors
    yazi
    fastfetch
    libreoffice-qt-stable
    vlc
    qbittorrent
    devenv
    python3
  ];
    programs.niri.enable = true;
    programs.kdeconnect.enable = true;
    programs.firefox.enable = true;
    programs.neovim = {
      enable = true;
      vimAlias = true;
    };
    programs.amnezia-vpn.enable = true;
}
