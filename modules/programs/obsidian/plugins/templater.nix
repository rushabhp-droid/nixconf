{self, ...}: {
  flake.modules.homeManager.obsidian = {pkgs, ...}: {
    programs.obsidian.defaultSettings.communityPlugins = [
      {
        pkg = pkgs.callPackage (self + "/packages/obsidian/plugins/templater") {};
        settings = {
          data_version = 2;
          command_timeout = 5;
          templates_folder = "1 - Templates";
          templates_pairs = [];
          trigger_on_file_creation_mode = "none";
          only_trigger_for_matching_files = false;
          auto_jump_to_cursor = false;
          jump_to_cursor_after_file_name = false;
          shell_path = "";
          user_scripts_folder = "4 - Templater User Scripts";
          folder_templates = [];
          file_templates = [];
          syntax_highlighting = true;
          syntax_highlighting_mobile = false;
          enabled_templates_hotkeys = [];
          startup_templates = [];
          intellisense_render = "1";
          ignore_folders_on_creation = [];
        };
      }
    ];
  };
}
