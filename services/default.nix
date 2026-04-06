{ ... }:

{
  imports = [
    ./docker
    ./nginx.nix
    ./postgresql.nix
    ./redis.nix
  ];
}
