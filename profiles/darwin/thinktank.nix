{ pkgs, ... }: {
  user.name = "haran";
  home = {
    imports = [
      ../home/modules/git.personal.nix
    ];
    xdg.configFile = {
      # karabiner = {
      #   source = ../../dotfiles/karabiner;
      #   recursive = true;
      # };
    };
  };

  services = {
    karabiner-elements.enable = false;
  };
  environment = {
    systemPackages = with pkgs; [
      claude-code
      claude-agent-acp
      # colima
      # k9s
      # kubectl
      # (google-cloud-sdk.withExtraComponents ([ google-cloud-sdk.components.gke-gcloud-auth-plugin ]))

      # eza
      # bat
      # tree
      # fd
      jq
    ];
  };

  home.programs.zsh = {
    shellAliases = {
      dc = "docker compose";
      # cat = "bat";
      # ls = "exa";
      # k = "kubectl";
      # gc = "gcloud";
    };
  };
}
