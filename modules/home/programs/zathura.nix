{ ... }:

{
  flake.modules.homeManager.zathura =
    { font, ... }:

    {
      programs.zathura = {
        enable = true;
        options = {
          synctex-editor-command = ''
            nvim --headless -c "VimtexInverseSearch %l '%f'"
          ''; # include ${theme}
          synctex = true;
          font = "${font.name} ${toString font.size}";
        };
      };
    };
}
