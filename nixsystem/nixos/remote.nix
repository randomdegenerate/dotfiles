{ pkgs, ... }:
{
  # Reachable from anywhere through an encrypted Tailscale tailnet.
  services.tailscale = {
    enable = true;
    openFirewall = true; # opens UDP 41641 for direct Tailscale connections
  };

  # VNC server for the running Hyprland session.
  programs.wayvnc.enable = true;

  systemd.user.services.wayvnc = {
    description = "WayVNC server for the Hyprland session";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    serviceConfig = {
      Type = "exec";
      # localhost only: access goes through the SSH tunnel.
      # DP-1 is the primary monitor in hyprland.lua.
      ExecStart = "${pkgs.wayvnc}/bin/wayvnc --render-cursor --disable-resizing --output DP-1 127.0.0.1:5900";
      Restart = "on-failure";
      RestartSec = 2;
    };
  };

  # Auto-login so WayVNC survives reboots without a physical login.
  services.greetd.settings.initial_session = {
    command = "${pkgs.uwsm}/bin/uwsm start hyprland-uwsm.desktop";
    user = "sandil";
  };
}
