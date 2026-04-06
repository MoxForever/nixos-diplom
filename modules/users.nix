{ pkgs, ... }:

{
  programs.fish.enable = true;

  users.users.moxforever = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [ "wheel" ];
    hashedPassword = "$y$j9T$xQy.b3rcVOAxkm68IpaWa0$l3tcdFvgTY90cbUBMjPofUt8BVAl2jmD1ErjlIDHeV3";
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIRPy9efkFf2nsGF84bfWjQwUpAU8WTMqrB7Y0+N04lj moxforever@desktop"
    ];
  };
}
