{ self, inputs, ... }:
{
  flake.nixosConfigurations.heatwave = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.heatwave
    ];
  };
}
