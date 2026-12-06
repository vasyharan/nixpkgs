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
    starship-jj = {
      source = ../../dotfiles/starship-jj;
      recursive = true;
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
        format = "$directory \${custom.jj}$cmd_duration$line_break$character";
        right_format = "$battery $all$time";

        aws.disabled = true;
        package.disabled = true;

        time = {
          disabled = false;
          style = "bright-black";
          time_format = "%R";
          format = " [\\[$time\\]]($style)";
        };

        battery = {
          disabled = true;
          format = "[$symbol]($style)";
          unknown_symbol = "";
        };

        battery.display = [
          {
            threshold = 30;
            style = "bright-yellow";
            discharging_symbol = "";
            charging_symbol = "";
          }
          {
            threshold = 10;
            style = "bright-red";
            discharging_symbol = "";
            charging_symbol = "";
          }
        ];

        character = {
          success_symbol = "[;](green)";
          error_symbol = "[;](red)";
          vimcmd_symbol = "[;](purple)";
        };

        directory = {
          format = "[$path]($style)[$read_only]($read_only_style)";
          style = "cyan";
        };

        cmd_duration = {
          format = "[$duration]($style)";
          style = "yellow";
        };

        nix_shell = {
          symbol = "";
          format = " [$symbol](#73b1e0)";
          impure_msg = "";
          pure_msg = "";
          style = "bright-black";
        };

        buf = {
          symbol = "󰿘";
          format = " [$symbol](#54d7ff)[( $version)]($style)";
          style = "bright-black";
        };

        golang = {
          symbol = "󰟓";
          format = " [$symbol](#6ecefd)[( $version)]($style)";
          style = "bright-black";
        };

        nodejs = {
          symbol = "󰎙";
          format = " [$symbol](#4f9e3d)[( $version)]($style)";
          version_format = "v$major";
          style = "bright-black";
          not_capable_style = "bright-red";
        };

        python = {
          symbol = "";
          # format = " [$symbol](#2d6291)[( $virtualenv)]($style)";
          format = "( [$symbol](#2d6291)[$pyenv_prefix( $version)( \\($virtualenv\\))]($style))";
          style = "bright-black";
        };

        java = {
          symbol = "";
          format = "( [$symbol](#3a75b0)[( $version)]($style))";
          version_format = "v$major";
          style = "bright-black";
        };

        rust = {
          symbol = "";
          format = "( [$symbol](#0e6756)[( $version)]($style))";
          style = "bright-black";
        };

        terraform = {
          symbol = "";
          format = "( [$symbol](#5245e1)[ $version](bright-black))";
          style = "";
          version_format = "v$major.$minor";
        };

        git_branch = {
          disabled = true;
          format = "[$branch]($style)";
          style = "bright-black";
        };

        git_status = {
          disabled = true;
          format = "[[(*$conflicted$untracked$modified$staged$renamed$deleted)](218)( $ahead_behind$stashed)]($style)";
          style = "cyan";
          conflicted = "";
          untracked = "";
          modified = "";
          staged = "";
          renamed = "";
          deleted = "";
          stashed = "≡";
        };

        git_commit = {
          disabled = true;
          format = "[\($hash$tag\)]($style)";
          style = "bright-black";
        };

        git_state = {
          disabled = true;
          format = "\([$state( $progress_current/$progress_total)]($style)\)";
          style = "bright-black";
        };

        custom = {
          jj = {
            when = "jj-starship detect";
            shell = [ "jj-starship" ];
            format = "$output ";
          };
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
