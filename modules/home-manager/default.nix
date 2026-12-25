{ pkgs, config, ... }: {
  imports = [ ./zsh ./vim ./zellij ];

  home = {
    stateVersion = "22.05";
    sessionVariables = {
      EDITOR = "vim";
    };
    packages = with pkgs; [
      ripgrep
      unixtools.watch
      coreutils
      jj-starship
      gh
    ];
  };

  xdg = {
    enable = true;
  };

  xdg.configFile = {
    "ripgrep/ripgreprc" = {
      source = ../../dotfiles/ripgreprc;
    };
  };

  # Requires --impure: resolves against the cwd the flake was invoked from
  # (the checkout root, per README's `--flake .` usage) instead of a guessed path.
  home.file.".claude/CLAUDE.md".source =
    config.lib.file.mkOutOfStoreSymlink (builtins.getEnv "PWD" + "/dotfiles/claude/CLAUDE.md");

  programs = {
    home-manager.enable = true;
    fzf = {
      enable = true;
      enableZshIntegration = true;
    };
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
    zellij = {
      enable = true;
    };
    starship = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        "$schema" = "https://starship.rs/config-schema.json";
        add_newline = true;
        format = "$hostname$directory\${custom.jj}\${git_branch}\${git_commit}$cmd_duration$jobs$line_break$character";
        right_format = "$battery $all$time";
        aws = {
          disabled = true;
        };
        username = {
          disabled = true;
        };
        hostname = {
          ssh_symbol = "";
          format = "[$ssh_symbol]($style) ";
        };
        character = {
          error_symbol = "[;](red)";
          success_symbol = "[;](green)";
          vimcmd_symbol = "[;](purple)";
        };
        cmd_duration = {
          format = "[$duration]($style) ";
          style = "yellow";
        };
        custom = {
          jj = {
            when = "jj-starship detect";
            shell = [ "jj-starship" "--no-jj-prefix" "--no-git-prefix" "--no-jj-id" "--strip-bookmark-prefix" "haran/" ];
            format = "$output ";
            symbol = "";
          };
        };
        directory = {
          format = "([$path]($style)[$read_only]($read_only_style) )";
          style = "cyan";
        };
        git_branch = {
          format = "[\\($branch(:$remote_branch)\\)]($style) ";
          style = "green";
          only_attached = true;
        };
        git_commit = {
          style = "bright-black";
        };
        git_state = {
          style = "bright-black";
          format = " \\([$state( $progress_current/$progress_total)]($style)\\)";
        };
        git_status = {
          format = "( [\\[$all_status$ahead_behind\\]]($style))";
        };
        buf = {
          format = " [$symbol](#54d7ff)[( $version)]($style)";
          style = "bright-black";
          symbol = "󰿘";
        };
        golang = {
          format = " [$symbol](#6ecefd)[( $version)]($style)";
          style = "bright-black";
          version_format = "v\${major}.\${minor}";
          symbol = "󰟓";
        };
        java = {
          format = "( [$symbol](#3a75b0)[( $version)]($style))";
          style = "bright-black";
          symbol = "";
          version_format = "v$major";
        };
        maven = {
          format = "( [$symbol](#bf6444)[( $version)]($style))";
          style = "bright-black";
          version_format = "v$major.$minor";
        };
        nix_shell = {
          format = " [$symbol](#73b1e0)";
          impure_msg = "";
          pure_msg = "";
          style = "bright-black";
          symbol = "";
        };
        nodejs = {
          format = " [$symbol](#4f9e3d)[( $version)]($style)";
          not_capable_style = "bright-red";
          style = "bright-black";
          symbol = "󰎙";
          version_format = "v$major";
        };
        package = {
          format = "( [$symbol](#98971a)[( $version)]($style))";
          style = "bright-black";
          symbol = "";
        };
        python = {
          format = "( [$symbol](#2d6291)[$pyenv_prefix( $version)( \\($virtualenv\\))]($style))";
          style = "bright-black";
          symbol = "";
        };
        ruby = {
          symbol = "";
          format = "( [$symbol](#de2124)[( $version)]($style))";
          style = "bright-black";
          version_format = "v\${major}.\${minor}";
        };
        rust = {
          format = "( [$symbol](#0e6756)[( $version)]($style))";
          style = "bright-black";
          symbol = "";
        };
        scala = {
          format = "( [$symbol](#ce4235)[( $version)]($style))";
          style = "bright-black";
          symbol = "";
        };
        terraform = {
          format = "( [$symbol](#5245e1)[ $version](bright-black))";
          style = "";
          symbol = "";
          version_format = "v$major.$minor";
        };
        time = {
          disabled = false;
          format = " [\\[$time\\]]($style)";
          style = "bright-black";
          time_format = "%R";
        };
      };
    };
    jujutsu = {
      enable = true;
      settings = {
        ui = {
          pager = ":builtin";
        };

        colors = {
          "diff token" = {
            underline = false;
          };
          "diff removed token" = {
            bg = "#cc241d";
            fg = "#ebdbb2";
          };
          "diff added token" = {
            bg = "#98971a";
            fg = "#fbf1c7";
          };
        };

        revset-aliases = {
          "closest_bookmark(to)" = "heads(::to & bookmarks())";
        };

        aliases = {
          "fetch" = [ "git" "fetch" "-b" "main" "-b" "glob:haran/*" ];
          "tug" = [ "bookmark" "move" "--from" "closest_bookmark(@-)" "--to" "@-" ];
        };
      };
    };
    delta = {
      enable = true;
      enableGitIntegration = true;
    };
    git = {
      enable = true;
      signing = {
        format = null;
      };
      settings = {
        aliases = {
          st = "status";
          co = "checkout";
          cb = "checkout -b";
        };
        init = {
          defaultBranch = "main";
        };
        delta = {
          navigate = true;
        };
        help = {
          autocorrect = 1;
        };
      };
      ignores = [ ".DS_Store" "tf.plan" ];
    };
  };
}
