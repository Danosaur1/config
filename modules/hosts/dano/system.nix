{...}: {
  flake.nixosModules.system = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      python3
    ];

    imports = [
      ../hardware-configuration.nix
    ];
  };
}
