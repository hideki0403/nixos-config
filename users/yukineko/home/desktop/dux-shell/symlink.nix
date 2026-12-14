{ mkSymlink, ... }:
{
  xdg.configFile."dms/settings.json" = {
    source = mkSymlink ./settings.json;
  };
}
