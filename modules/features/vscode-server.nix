{ inputs, ... }:
{
  flake.nixosModules.vscode-server =
    { pkgs, lib, ... }:
    {
      imports = [ inputs.vscode-server.nixosModules.default ];

      services.vscode-server = {
        enable = true;
        settings = {
          # "editor.fontSize" = 14;
          # "editor.fontFamily" = "'JetBrains Mono'";
          # "editor.fontLigatures" = true;
          # "terminal.integrated.fontSize" = 13;
        };
      };
    };
}
