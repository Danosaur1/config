{...}: {
  flake.nixosModules.user = {...}: {
    users.users.danosaur = {
      isNormalUser = true;
      initialPassword = "password";
      extraGroups = [
        "wheel"
        "networkmanager"
      ];
    };
  };
}
