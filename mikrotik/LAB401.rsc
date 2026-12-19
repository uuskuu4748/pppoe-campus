/system identity set name=LAB401
/ip dhcp-client remove [find]
/ipv6 settings set disable-ipv6=yes
/interface pppoe-client add name=pppoe-out interface=ether1 user=lab401 password=LAB401_PASS allow=chap,mschap2 add-default-route=yes use-peer-dns=yes max-mtu=1492 max-mru=1492 keepalive-timeout=30 disabled=no
/interface bridge add name=br-lan
/interface bridge port add bridge=br-lan interface=ether2
/ip address add address=172.16.41.1/24 interface=br-lan
/ip pool add name=lan-pool ranges=172.16.41.100-172.16.41.200
/ip dhcp-server network add address=172.16.41.0/24 gateway=172.16.41.1 dns-server=172.16.41.1
/ip dhcp-server add name=lan-dhcp interface=br-lan address-pool=lan-pool disabled=no
/ip dns set allow-remote-requests=yes
/interface list add name=LAN
/interface list add name=WAN
/interface list member add list=LAN interface=br-lan
/interface list member add list=WAN interface=ether1
/interface list member add list=WAN interface=pppoe-out
/ip firewall nat add chain=srcnat out-interface=pppoe-out action=masquerade
/ip firewall filter add chain=input connection-state=established,related action=accept
/ip firewall filter add chain=input connection-state=invalid action=drop
/ip firewall filter add chain=input protocol=icmp action=accept
/ip firewall filter add chain=input in-interface-list=WAN action=drop
/ip firewall filter add chain=forward connection-state=established,related action=accept
/ip firewall filter add chain=forward connection-state=invalid action=drop
/ip firewall filter add chain=forward in-interface-list=WAN action=drop
/ip neighbor discovery-settings set discover-interface-list=LAN
/tool mac-server set allowed-interface-list=LAN
/tool mac-server mac-winbox set allowed-interface-list=LAN
/tool bandwidth-server set enabled=no
