# This overlay, when applied to nixpkgs, adds the final neovim derivation to nixpkgs.
{ inputs }:
final: prev:
with final.pkgs.lib;
let
  pkgs = final;

  # Use this to create a plugin from a flake input
  mkNvimPlugin =
    src: pname:
    pkgs.vimUtils.buildVimPlugin {
      inherit pname src;
      version = src.lastModifiedDate;
    };

  # Make sure we use the pinned nixpkgs instance for wrapNeovimUnstable,
  # otherwise it could have an incompatible signature when applying this overlay.
  pkgs-locked = inputs.nixpkgs.legacyPackages.${pkgs.system};

  # This is the helper function that builds the Neovim derivation.
  mkNeovim = pkgs.callPackage ./mkNeovim.nix {
    inherit (pkgs-locked) wrapNeovimUnstable neovimUtils;
  };

  all-plugins = with pkgs.vimPlugins; [
    blink-cmp
    conform-nvim
    indent-blankline-nvim
    gitsigns-nvim
    lz-n
    neo-tree-nvim
    nvchad-ui
    nvim-autopairs
    nvim-lspconfig
    nvim-treesitter-context
    nvim-treesitter-textobjects
    nvim-treesitter.withAllGrammars
    nvim-ts-context-commentstring
    nvim-web-devicons
    nvzone-menu
    nvzone-minty
    nvzone-volt
    plenary-nvim
    which-key-nvim

    # plugins that not in nixpkgs
    (pkgs.vimUtils.buildVimPlugin {
      pname = "nvchad-base46";
      src = pkgs.fetchFromGitHub {
        owner = "NvChad";
        repo = "base46";
        rev = "v3.0";
        sha256 = "sha256-TcRIYwUvkkCvRwegfIdOcLtrZ7Xsk9f1lySdWygSzF8=";
      };
      version = "3.0";
      doCheck = false;
    })
  ];

  extraPackages = with pkgs; [
    # language servers
    lua-language-server
    nil

    # formatters
    nixfmt-rfc-style
    stylua
  ];

  ignoreConfigRegexes = [
    "^ftplugin/.*.lua"
    "^plugin/.*.lua"
    "^plugin/(base46\\.lua)$"
  ];
in
{
  # This is the neovim derivation
  # returned by the overlay
  nvim-pkg = mkNeovim {
    plugins = all-plugins;
    inherit extraPackages;
  };

  # This is meant to be used within a devshell.
  # Instead of loading the lua Neovim configuration from
  # the Nix store, it is loaded from $XDG_CONFIG_HOME/nvim-dev
  nvim-dev = mkNeovim {
    plugins = all-plugins;
    inherit extraPackages;
    appName = "nvim-dev";
    wrapRc = false;
  };

  # This can be symlinked in the devShell's shellHook
  nvim-luarc-json = final.mk-luarc-json {
    plugins = all-plugins;
  };

  # You can add as many derivations as you like.
  # Use `ignoreConfigRegexes` to filter out config
  # files you would not like to include.
  #
  # For example:
  #
  # nvim-pkg-no-telescope = mkNeovim {
  #   plugins = [];
  #   ignoreConfigRegexes = [
  #     "^plugin/telescope.lua"
  #     "^ftplugin/.*.lua"
  #   ];
  #   inherit extraPackages;
  # };
}
