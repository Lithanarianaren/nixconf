{
  programs.kitty = {
    enable = true;
    settings = {
      confirm_os_window_close = 0;
      background_opacity = "0.9";
      font_family = "SpaceMono Nerd Font Mono";
      # Space Mono's italic face ships real fi/fl ligatures via the liga
      # feature; kitty enables liga/dlig by default. Kill them on all faces.
      font_features = "SpaceMono Nerd Font Mono -liga -dlig";
    };
    extraConfig = ''
      modify_font cell_height -4px
      modify_font baseline 2
    '';
  };
}
