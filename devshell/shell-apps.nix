{ pkgs }:

{
  genHardwareConfig = pkgs.writeShellApplication {
    name = "gen-hw-config";
    runtimeInputs = with pkgs; [
      nixos-anywhere
    ];
    text = builtins.readFile ./scripts/gen-hw-config.sh;
  };

  deploySwitch = pkgs.writeShellApplication {
    name = "deploy-switch";
    runtimeInputs = with pkgs; [
      nixos-rebuild
    ];
    text = builtins.readFile ./scripts/deploy-switch.sh;
  };
}
