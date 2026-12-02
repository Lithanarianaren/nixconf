let
aliases = {
  v = "nvim";
  "~" = "cd ~";
  ".." = "cd ..";
  ls = "ls -la";
  sv = "sudo nvim";
  svim = "sudo nvim";
};
in
{
  programs.fish = {
    enable = true;
  };
}
