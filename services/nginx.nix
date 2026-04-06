{ ... }:

{
  security.acme = {
    acceptTerms = true;
    defaults.email = "moxforever10@gmail.com";
  };

  services.nginx = {
    enable = true;
    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;

    virtualHosts."_" = {
      default = true;
      locations."/".return = "301 https://$host$request_uri";
    };

    virtualHosts."api.blinkpass.app" = {
      enableACME = true;
      forceSSL = true;

      locations."/".return = "";
    };

    streamConfig = ''
      map $ssl_preread_server_name $backend_name {
        default 127.0.0.1:8443;
      }

      server {
        listen 443;
        proxy_pass $backend_name;
        ssl_preread on;
      }
    '';
  };

  networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
