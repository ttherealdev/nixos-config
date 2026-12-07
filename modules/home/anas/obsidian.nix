{ pkgs, ... }:

{
  programs.obsidian = {
    enable = true;

    # Obsidian 1.15.1 crashes on Electron 44/45; nixpkgs fixed it by pinning Electron 43
    # (NixOS/nixpkgs#595024). Same pin here until the locked nixpkgs includes it, then remove.
    package = pkgs.obsidian.override { electron = pkgs.electron_43; };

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
