{ ... }:

{
  networking = {
    networkmanager.enable = false;
    wireless.enable = false;
    useDHCP = false;
    useNetworkd = true;
    firewall.enable = true;

    wireless.iwd = {
      enable = true;
      settings = {
        Network.EnableIPv6 = true;
        Settings.AutoConnect = true;
      };
    };
  };

  systemd.network = {
    enable = true;
    wait-online.enable = false;

    networks."10-wired" = {
      matchConfig.Name = "en* eth*";
      networkConfig = {
        DHCP = "yes";
        IPv6AcceptRA = true;
      };
      dhcpV4Config.RouteMetric = 100;
      linkConfig.RequiredForOnline = "no";
    };

    networks."20-wireless" = {
      matchConfig.Name = "wl*";
      networkConfig = {
        DHCP = "yes";
        IPv6AcceptRA = true;
      };
      dhcpV4Config.RouteMetric = 600;
      linkConfig.RequiredForOnline = "no";
    };
  };

  services.resolved = {
    enable = true;
    dnssec = "allow-downgrade";
    fallbackDns = [
      "1.1.1.1"
      "9.9.9.9"
    ];
  };
}
