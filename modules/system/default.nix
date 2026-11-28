{self, ...}: {
  flake.nixoxModules.system = {pkgs, ...}: let
  modules = with self.nixoxModules; [
    user
    networking
    bootloader
    imports
  ]
  in {
    imports = modules;
  };
}
