{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  users.users.moxforever.extraGroups = [ "docker" ];

  environment.systemPackages = [
    (pkgs.writeShellApplication {
      name = "upsert-container";
      runtimeInputs = with pkgs; [
        git
        docker
      ];
      text = builtins.readFile ./upsert-container.sh;
    })
  ];
}
