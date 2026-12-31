{inputs, ...}: {
  imports = [inputs.treefmt-nix.flakeModule];

  perSystem = {
    # keep-sorted start
    lib,
    pkgs,
    # keep-sorted end
    ...
  }: let
    inherit (lib) getExe;
  in {
    treefmt = {
      projectRootFile = "flake.nix";

      programs = {
        # keep-sorted start block=yes
        alejandra.enable = true;
        deadnix.enable = true;
        keep-sorted.enable = true;
        nixf-diagnose.enable = true;
        rumdl-format.enable = true;
        statix.enable = true;
        tombi.enable = true;
        yamlfmt = {
          enable = true;
          settings.formatter.include_document_start = true;
        };
        yamllint.enable = true;
        # keep-sorted end
      };

      settings = {
        formatter = {
          # keep-sorted start block=yes newline_separated=yes
          oxfmt = {
            command = getExe pkgs.oxfmt;
            options = ["--write"];
            includes = ["*.css" "*.json" "*.less" "*.ts"];
          };
          # keep-sorted end
        };

        global.excludes = [
          # keep-sorted start
          ".tack/*"
          ".test-output/**"
          "node_modules/**"
          "tests/fixtures/**"
          # keep-sorted end
        ];
      };
    };
  };
}
