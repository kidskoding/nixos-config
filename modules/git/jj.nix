{...}: {
  flake.homeModules.base = {
    programs.jujutsu = {
      enable = true;
      settings = {
        user = {
          email = "anirudhkonidala@gmail.com";
          name = "Anirudh Konidala";
        };
      };
    };

    programs.jjui.enable = true;
  };
}
