{ pkgs, ... }:

{
  programs.obsidian = {
    enable = true;

    package = pkgs.obsidian.overrideAttrs (old: {
      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.asar ];
      installPhase = old.installPhase + ''
        a=$out/share/obsidian/obsidian.asar
        asar extract $a obs-src
        grep -q 'C=d.origin' obs-src/main.js
        sed -i 's/C=d\.origin/C=d?.origin/' obs-src/main.js
        chmod u+w $a
        asar pack obs-src $a
        chmod 444 $a
      '';
    });

    vaults.brain.target = "Documents/Brain";

    defaultSettings = {
      app = {
        alwaysUpdateLinks = true;
        spellcheck = true;
        newFileLocation = "folder";
        newFileFolderPath = "Inbox";
        attachmentFolderPath = "Attachments";
        showLineNumber = true;
        readableLineLength = true;
        promptDelete = false;
      };

      appearance = {
        cssTheme = "Minimal";
        theme = "obsidian";
        enabledCssSnippets = [ "najm" ];
        interfaceFontFamily = "Inter";
        textFontFamily = "Inter";
        monospaceFontFamily = "JetBrainsMono Nerd Font";
        baseFontSize = 16;
        translucency = true;
      };

      communityPlugins = with pkgs.obsidianPlugins; [

        calendar
        periodic-notes
        obsidian-tasks-plugin
        obsidian-day-planner
        obsidian-full-calendar
        obsidian-kanban
        dataview
        templater-obsidian
        quickadd
        homepage
        obsidian-outliner
        obsidian-excalidraw-plugin
        obsidian-spaced-repetition
        omnisearch
        recent-files-obsidian
        obsidian-style-settings
        obsidian-icon-folder
      ];

      themes = with pkgs.obsidianThemes; [
        minimal
      ];
    };
  };
}
