{
  pkgs,
  config,
  settings,
  ...
}:
{
  services.dawarich = {
    enable = true;
    # The acmeproxy vhosts (dawarich.local / dawarich.internal /
    # dawarich.<public>) terminate TLS and proxy here on webPort; the
    # module's own nginx vhost is disabled to avoid a duplicate listener.
    configureNginx = false;
    localDomain = "dawarich.${settings.public_hostname2}";
    # Must match the port in local-aliases.nix so acmeproxy reaches us.
    webPort = 9023;
  };
}
