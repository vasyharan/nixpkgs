{ ... }: {
  programs.git = {
    settings = {
      user = {
        name = "Thirukumaran Vaseeharan";
        email = "haran@metronome.com";
      };
    };
    ignores = [ ".zed/debug.json" ".envrc" ];
  };
  programs.jujutsu = {
    settings = {
      user = {
        name = "Thirukumaran Vaseeharan";
        email = "haran@metronome.com";
      };

      aliases = {
        "fetch" = [ "git" "fetch" "-b" "main" "-b" "glob:haran/*" ];
      };
    };
  };
}
