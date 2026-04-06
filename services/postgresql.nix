{ lib, pkgs, ... }:

{
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql;
    settings = {
      listen_addresses = lib.mkForce "127.0.0.1";
    };
  };
}
