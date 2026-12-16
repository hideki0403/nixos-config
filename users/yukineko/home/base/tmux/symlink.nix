{ mkSymlink, ... }:
{
  xdg.configFile."tmux/tmux.conf" = {
    source = mkSymlink ./tmux.conf;
  };
}
