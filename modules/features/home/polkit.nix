{pkgs,...}:{
#systemd.user.services.lxqt-policykit-agent = {
#  Unit = {
#    Description = "LXQt Polkit Authentication Agent";
#    After = [ "graphical-session-pre.target" ];
#    PartOf = [ "graphical-session.target" ];
#  };
#  Install.WantedBy = [ "graphical-session.target" ];
#  Service = {
#    Type = "simple";
#    ExecStart = "${pkgs.lxqt.lxqt-policykit}/bin/lxqt-policykit-agent";
#    Restart = "on-failure";
#  };
#};
}
