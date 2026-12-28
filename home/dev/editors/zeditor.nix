{pkgs-unstable, ...}: {
  programs.zed-editor = {
    enable = true;
    package = pkgs-unstable.zed-editor;

    extensions = [
      "java"
      "leptos"
      "lua"
      "nix"
      "nu"
      "prisma"
      "slint"
      "sql"

      "csv"
      "emmet"
      "rainbow-csv"
      "harper"
      "html"
      "markdownlint"
      "toml"
      "xml"

      "ansible"
      "dockerfile"
      "git-firefly"
      "live-server"
      "pyrefly"

      "env"
      "just"
      "make"

      "catppuccin-icons"
      "discord-presence"
    ];

    themes = {
      monochrome-blue-blurred = ./zed/themes/monochrome-blue-blurred.json;
    };

    userSettings = {
      disable_ai = true;
      languages = {
        Nix = {
          language_servers = ["nixd" "!nil" "..."];
          format_on_save = "on";
          formatter = {
            external = {
              command = "alejandra";
              arguments = ["--quiet" "--"];
            };
          };
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        Rust = {
          language_servers = ["rust-analyzer" "..."];
          format_on_save = "on";
          formatter = "language_server";
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        "HTML" = {
          language_servers = ["vscode-html-language-server" "..."];
          format_on_save = "on";
          formatter = "language_server";
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        JavaScript = {
          language_servers = ["vtsls" "..."];
          format_on_save = "on";
          formatter = {
            language_server = {
              name = "vtsls";
            };
          };
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        TypeScript = {
          language_servers = ["vtsls" "eslint" "!typescript-language-server" "..."];
          format_on_save = "on";
          formatter = [
            {code_action = "source.fixAll.eslint";}
            "prettier"
          ];
          prettier = {
            allowed = true;
          };
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        C = {
          language_servers = ["clangd" "..."];
          format_on_save = "on";
          formatter = "language_server";
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        "C++" = {
          language_servers = ["clangd" "..."];
          format_on_save = "on";
          formatter = "language_server";
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        Java = {
          language_servers = ["jdtls" "..."];
          format_on_save = "on";
          formatter = "language_server";
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        Just = {
          language_servers = ["just-lsp" "..."];
          format_on_save = "on";
          formatter = "language_server";
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        Slint = {
          language_servers = ["slint" "..."];
          format_on_save = "on";
          formatter = "language_server";
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        Lua = {
          language_servers = ["lua-language-server" "..."];
          format_on_save = "on";
          formatter = "language_server";
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
        Markdown = {
          language_servers = ["harper-ls" "..."];
          format_on_save = "on";
          formatter = "language_server";
          soft_wrap = "bounded";
          ensure_final_newline_on_save = true;
        };
      };
      cursor_animation = {
        enabled = true;
      };

      theme = {
        mode = "dark";
        dark = "Monochrome Blue Blurred";
        light = "Monochrome Blue Blurred";
      };

      icon_theme = "Catppuccin Mocha";
      minimap = {
        show = "never";
      };

      ui_font_family = "JetBrainsMono Nerd Font";
      ui_font_size = 15;
      buffer_font_family = "JetBrainsMono Nerd Font";
      allow_rewrap = "in_comments";
      auto_indent_on_paste = true;
      autosave = "on_focus_change";
      confirm_quit = false;
      diagnostics_max_severity = "all";
      code_lens = "on";
      current_line_highlight = "all";
      selection_highlight = true;
      rounded_selection = true;
      hide_mouse = "never";
      enable_language_server = true;
      show_completions_on_input = true;
      show_completion_documentation = true;
      load_direnv = "direct";
      format_on_save = "on";
      colorize_brackets = true;
      show_wrap_guides = true;
      preferred_line_length = 90;

      title_bar = {
        show_branch_status_icon = true;
      };
      search = {
        include_ignored = true;
      };

      prettier = {
        allowed = false;
      };

      scrollbar = {
        diagnostics = "all";
      };

      edit_predictions = {
        provider = "none";
      };

      tabs = {
        close_position = "right";
        file_icons = true;
        git_status = true;
      };

      active_pane_modifiers = {
        border_size = 0.1;
      };

      git = {
        branch_picker = {
          show_author_name = true;
        };
      };

      project_panel = {
        hide_hidden = false;
        hide_gitignore = false;
        button = true;
        dock = "left";
        file_icons = true;
        drag_and_drop = true;
        hide_root = true;
      };

      session = {
        restore_unsaved_buffers = true;
        trust_all_worktrees = true;
      };

      drag_and_drop_selection = {
        enabled = true;
        delay = 300;
      };

      toolbar = {
        quick_actions = false;
        agent_review = false;
        code_actions = true;
      };

      inlay_hints = {
        enabled = true;
        show_type_hints = true;
        show_parameter_hints = true;
        show_other_hints = true;
        show_background = false;
      };

      lsp = {
        vtsls = {
          settings = {
            javascript = {
              inlayHints = {
                parameterNames = {
                  enabled = "all";
                  suppressWhenArgumentMatchesName = false;
                };
                parameterTypes = {
                  enabled = false;
                };
                variableTypes = {
                  enabled = false;
                  suppressWhenTypeMatchesName = true;
                };
                propertyDeclarationTypes = {
                  enabled = false;
                };
                functionLikeReturnTypes = {
                  enabled = false;
                };
                enumMemberValues = {
                  enabled = true;
                };
              };
            };
            typescript = {
              inlayHints = {
                parameterNames = {
                  enabled = "all";
                  suppressWhenArgumentMatchesName = false;
                };
                parameterTypes = {
                  enabled = false;
                };
                variableTypes = {
                  enabled = false;
                  suppressWhenTypeMatchesName = true;
                };
                propertyDeclarationTypes = {
                  enabled = false;
                };
                functionLikeReturnTypes = {
                  enabled = false;
                };
                enumMemberValues = {
                  enabled = true;
                };
              };
            };
          };
        };
      };

      terminal = {
        copy_on_select = true;
        font_size = 14;
        font_family = "JetBrainsMono Nerd Font";
      };

      file_scan_exclusions = [
        "**/.git"
        "**/target"
        "**/.direnv"
        "**/node_modules"
      ];
    };
  };
}
