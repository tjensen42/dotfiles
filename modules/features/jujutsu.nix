{ self, inputs, ... }:
{
  flake.nixosModules.jujutsu =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.jujutsu
      ];
    };

  perSystem =
    { pkgs, lib, ... }:
    {
      packages.jujutsu = inputs.wrapper-modules.wrappers.jujutsu.wrap {
        inherit pkgs;
        settings = {
          user = {
            name = lib.mkDefault "Tim Jensen";
            email = lib.mkDefault "tim.jensen@vector.com";
          };
          ui = {
            pager = ":builtin";
            default-command = "status";
            streampager.interface = "quit-quickly-or-clear-output";
            merge-editor = "vimdiff";
          };
        };
      };
    };
}
