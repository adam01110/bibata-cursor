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

        # JSON.
        biome = {
          enable = true;
          formatCommand = "format";
          includes = ["*.json"];
          settings.formatter = {
            indentStyle = "space";
            indentWidth = 2;
          };
        };

        # Markdown.
        rumdl-format.enable = true;

        # Python.
        # keep-sorted start
        ruff-check.enable = true;
        ruff-format.enable = true;
        # keep-sorted end

        # Shell.
        # keep-sorted start block=yes
        shellcheck = {
          enable = true;
          severity = "style";
        };
        shfmt.enable = true;
        # keep-sorted end

        # TOML.
        tombi.enable = true;

        # XML.
        xmllint = {
          enable = true;
          includes = ["*.xml"];
        };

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
