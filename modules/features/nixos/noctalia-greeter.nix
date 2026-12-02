{inputs, ...}: {
  services.greetd.enable = true;
  services.displayManager.noctalia-greeter.enable = true;
  security.polkit.enable = true;
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (
        action.id.indexOf("org.noctalia.") == 0
      ) 
        { return polkit.Result.YES; }
    });
  '';
}
