{
  description = "Server config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-25.11";
    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    { nixpkgs, disko, ... }@inputs:
    let
      hostname = "server";
      system = "x86_64-linux";
      stateVersion = "25.11";
      pkgs = import nixpkgs { inherit system; };
      shellApps = import ./devshell/shell-apps.nix { inherit pkgs; };

    in
    {
      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit
            hostname
            inputs
            stateVersion
            system
            ;
        };
        modules = [
          disko.nixosModules.disko
          ./hardware-configuration.nix
          ./disko.nix
          ./modules
          ./services
        ];
      };

      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          shellApps.deploySwitch
          fish
          shellApps.genHardwareConfig
          git
          nixos-anywhere
          openssh
        ];

        shellHook = ''
          if [ -z "''${IN_NIX_FISH_SHELL:-}" ]; then
            export IN_NIX_FISH_SHELL=1
            exec fish
          fi

          echo "nixos-anywhere shell is ready"
          echo "example: nixos-anywhere --flake .#${hostname} root@<host>"
        '';
      };
    };
}
