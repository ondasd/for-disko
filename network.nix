{ config, pkgs, inputs, ... }:

{
 # Network 
 networking = {
  networkmanager.enable = true;
  nftables.enable = true;
 };
 # Zapret
  services.zapret2 = {
   enable = true;
    firewall = {
     configureAutomatically = true;
      tcpPorts = [ 80 443 5222 ];
      udpPorts = [ 443 ];
    };
    files = [
     "zapret-lib"
     "zapret-antidpi"
     "zapret-auto"
    ];
    profiles = {
     web_tls = {
      hosts.autodetect.enable = true;
       parameters = [
        "--filter-tcp=80,443"
        "--filter-l7=http,tls"
        "--lua-desync=fake:blob=fake_default_tls:tcp_md5:tls_mod=rnd,rndsni,dupsid"
        "--lua-desync=multisplit:pos=1,midsld:seqovl=5"
       ];
      };
      quic_udp = {
       hosts.autodetect.enable = true;
       parameters = [
        "--filter-udp=443"
        "--filter-l7=quic"
        "--payload=quic_initial"
        "--lua-desync=fake:blob=fake_default_quic:repeats=6"
       ];
      };
      voice_and_warp = {
       parameters = [
        "--filter-udp=500-65535"
        "--filter-l7=discord,stun,wireguard"
        "--payload=discord_ip_discovery,stun,wireguard_initiation,wireguard_cookie"
        "--lua-desync=fake:blob=0x00000000:repeats=6"
       ];
      };
    };
  };
  networking.nftables.tables.zapret2-discord = {
   family = "inet";
   content = ''
    chain postrouting {
     type filter hook postrouting priority mangle; policy accept;
     udp dport 500-65535 mark and 0x40000000 == 0 counter queue num 200 bypass
    }
   '';
 };
  # Dns
 networking.nameservers = [
  "9.9.9.9#dns.quad9.net"
  "149.112.112#dns.quad9.net"
 ];
 services.resolved = {
  enable = true;
  dnssec = "true";
  domains = ["~."];
  fallbackDns = [
   "9.9.9.9#dns.quad9.net"
   "149.112.112.112#dns.quad9.net"
  ];
  dnsovertls = "true";
 }; 
}
