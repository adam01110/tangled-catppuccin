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
        # Nix.
        # keep-sorted start
        alejandra.enable = true;
        deadnix.enable = true;
        nixf-diagnose.enable = true;
        statix.enable = true;
        # keep-sorted end

        # Markdown.
        rumdl-format.enable = true;

        # TOML.
        tombi.enable = true;

        # YAML.
        # keep-sorted start block=yes
        yamlfmt = {
          enable = true;
          settings.formatter.include_document_start = true;
        };
        yamllint.enable = true;
        # keep-sorted end

        # Any language.
        keep-sorted.enable = true;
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
