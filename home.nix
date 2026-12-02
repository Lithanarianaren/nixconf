{pkgs, inputs, ...}:

{
  imports = [
    (inputs.import-tree ./modules/features/home)
  ];
  home.username = "lithanarianaren";
  home.homeDirectory = "/home/lithanarianaren";
  home.packages = with pkgs; [

  ];

  home.stateVersion = "26.05";

}
