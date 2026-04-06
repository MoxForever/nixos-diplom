{ ... }:

let
  sshPort = 34667;
in

{
  services.openssh = {
    enable = true;
    ports = [ sshPort ];
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
    };
  };

  networking.firewall.allowedTCPPorts = [ sshPort ];
}
