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
        biome = {
          enable = true;
          formatCommand = "format";
          includes = ["*.json"];
          settings.formatter = {
            indentStyle = "space";
            indentWidth = 2;
          };
        };
        deadnix.enable = true;
        keep-sorted.enable = true;
        nixf-diagnose.enable = true;
        ruff-check.enable = true;
        ruff-format.enable = true;
        rumdl-format.enable = true;
        shellcheck = {
          enable = true;
          severity = "style";
        };
        shfmt.enable = true;
        statix.enable = true;
        tombi.enable = true;
        xmllint = {
          enable = true;
          includes = ["*.xml"];
        };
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
          svgo = {
            command = getExe pkgs.svgo;
            options = ["--multipass" "--quiet"];
            includes = ["*.svg"];
          };
          # keep-sorted end
        };

        global.excludes = [
          # keep-sorted start
          "*.py[cod]"
          ".tack/*"
          "__pycache__/*"
          "bin/*"
          "bitmaps/*"
          "dist/*"
          "hyprcursor-build/*"
          "node_modules/*"
          "result*"
          # keep-sorted end
        ];
      };
    };
  };
}
