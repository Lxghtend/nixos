{ replay-notify-pkg, ... }:

{
  systemd.user.services.replay-notify = {
    Unit = {
      Description = "OBS replay notifications";
      PartOf = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${replay-notify-pkg}/bin/replay-notify";
      Restart = "always";
      RestartSec = 5;
    };

    Install.WantedBy = [ "graphical-session.target" ];
  };
}
