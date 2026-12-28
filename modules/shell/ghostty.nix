{...}: {
  flake.homeModules.base = {
    programs.ghostty = {
      enable = true;
      enableFishIntegration = true;

      settings = {
        term = "xterm-256color";

        font-feature = ["-calt" "-liga" "-dlig"];
        font-codepoint-map = "U+F0C8=JetBrainsMono Nerd Font";

        background-blur = false;

        confirm-close-surface = false;

        window-decoration = false;
        window-padding-x = 3;
        window-padding-balance = true;
        window-padding-color = "background";
        window-width = 100;
        window-height = 30;

        mouse-scroll-multiplier = 3;
        mouse-hide-while-typing = true;

        resize-overlay = "never";

        selection-word-chars = ",│`|:\"' ()[]{}<>\t,";
        copy-on-select = "both";
        app-notifications = false;

        cursor-style = "block";
        cursor-style-blink = false;
        adjust-cursor-thickness = 1;
        shell-integration-features = "no-cursor";

        # ctrl+shift+c/v, ctrl+shift+f, ctrl+0, shift+pageup/down are defaults
        keybind = [
          "ctrl+shift+b=navigate_search:previous"
          "shift+enter=text:\\r"
          "ctrl+enter=unbind"
        ];
      };
    };
  };
}
