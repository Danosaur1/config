{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.dano = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      system
      user
      networking
      bootloader
    ];

  };
}
