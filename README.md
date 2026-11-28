# dotfiles
This is my dendritic nix config on nixos

## templates

- Create a module
```
{...}: {
  flake.nixosModules._module_ = {pkgs, ...}: {
    stuff...
  };
}
```

- Add it to default.nix
```
flake.nixosConfigurations.host = inputs.nixpkgs.lib.nixosSystem {
modules = with self.nixosModules; [
  system
  user
  _module_
];
```


