# dec/01/2026 21:20:18 by RouterOS 6.49.23
# software id = LJWB-M54K
#
# model = CRS112-8P-4S
# serial number = F1510ECB1063
/interface bridge
add name=bridge
/interface ethernet
set [ find default-name=ether1 ] comment=Jen-PC
set [ find default-name=ether2 ] comment=Den-PC
set [ find default-name=ether3 ] comment=HV-01
set [ find default-name=ether4 ] comment=NAS
set [ find default-name=ether5 ] comment="Access Point"
set [ find default-name=ether6 ] comment=HV-02 poe-out=off
set [ find default-name=ether7 ] comment=Pi-Hole
set [ find default-name=ether8 ] comment=Uplink
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip hotspot profile
set [ find default=yes ] html-directory=hotspot
/interface bridge port
add bridge=bridge comment=Jen-PC interface=ether1
add bridge=bridge comment=Den-PC interface=ether2
add bridge=bridge comment=HV-01 interface=ether3
add bridge=bridge comment=NAS interface=ether4
add bridge=bridge comment="Access Point" interface=ether5
add bridge=bridge comment=HV-02 interface=ether6
add bridge=bridge comment=Pi-Hole interface=ether7
add bridge=bridge comment="Uplink to OPNsense" interface=ether8
add bridge=bridge interface=sfp9
add bridge=bridge interface=sfp10
add bridge=bridge interface=sfp11
add bridge=bridge interface=sfp12
/interface ethernet switch egress-vlan-tag
add comment=MGMT tagged-ports=ether8 vlan-id=10
add comment=PVT tagged-ports=ether8 vlan-id=20
add comment=LAB tagged-ports=ether5,ether8 vlan-id=30
add comment=IoT tagged-ports=ether5,ether8 vlan-id=40
/interface ethernet switch ingress-vlan-translation
add comment=Management new-customer-vid=10 ports=ether7,switch1-cpu
add comment=Private new-customer-vid=20 ports=\
    ether1,ether2,ether3,ether4,ether5,switch1-cpu
add comment=Lab new-customer-vid=30 ports=ether6
/interface ethernet switch vlan
add comment=Management ports=switch1-cpu,ether7,ether8 vlan-id=10
add comment=Private ports=\
    switch1-cpu,ether1,ether2,ether3,ether4,ether5,ether8 vlan-id=20
add comment=Lab ports=ether5,ether6,ether8 vlan-id=30
add comment=IoT ports=ether5,ether8 vlan-id=40
/ip address
add address=172.16.10.2/24 interface=bridge network=172.16.10.0
/ip dhcp-client
add comment=defconf disabled=no
/ip dns
set servers=1.1.1.1,8.8.8.8
/ip route
add distance=1 gateway=172.16.10.1
/system clock
set time-zone-name=Europe/London
/system identity
set name=SW-01
