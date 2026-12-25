{ config, pkgs, lib, ... }: {
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;
    withNodeJs = false;
    withRuby = false;
    withPython3 = false;
    initLua = builtins.readFile ./init.lua;
    plugins = with pkgs.vimPlugins; [
      # UI
      gruvbox-nvim
      lualine-nvim

      # Syntax highlighting
      (nvim-treesitter.withPlugins (p: [
        p.bash
        p.go
        p.graphql
        p.hcl
        p.java
        p.javascript
        p.jsonnet
        p.lua
        p.markdown
        p.nix
        p.python
        p.rust
        p.scala
        p.svelte
        p.toml
        p.typescript
      ]))
      nvim-treesitter-context

      # Lint & format
      nvim-lint
      conform-nvim

      # LSP
      nvim-lspconfig
      fidget-nvim

      # Auto completion
      blink-cmp

      # Misc
      which-key-nvim
      nvim-surround
      snacks-nvim
      vim-easy-align
      live-preview-nvim
      vim-sleuth
      vim-fugitive
    ];
  };
}
