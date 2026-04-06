{ hostname, stateVersion, ... }:

{
  networking.hostName = hostname;
  system.stateVersion = stateVersion;
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = [
      "root"
      "moxforever"
    ];
  };
}
