# Mikrotik - CRS112-8P-4S-IN

## Intro

After further review of the Cisco Switch I decided that a change was needed. Although the Cisco 3750 was great value for money (picked it up for £30.00) it was simply too loud and only had FastEthernet ports capped at 100Mbps.

## Hardware

I'm writing this part a little bit from a future perspective. As I started a new role back in May of 2026 at a local MSP I got introduced by my new job to Mikrotik networking gear with the promise that it does everything Cisco does but miles cheaper.

This lead me to look further into Mikrotik networking gear as it's really affordable and it would give me an opportunity to get familiar with the kit we use at work.  After some further research I landed on the CRS112-8P-4S-IN.

![Switch Image](https://help.mikrotik.com/docs/download/attachments/17498209/crs112.png?version=1&modificationDate=1774873753399&api=v2)

The reason why I went with this switch would be the following:

- **RouterOS** - RouterOS is extremely customizable and flexible and is basically giving you the bang for your buck. Not only does this allow the switch to switch but it can also function as a Firewall, VPN host, Router and much more.
- **PoE **- For the low price of the Switch it comes with PoE which is a must-have considering the Ubiquiti access points I want to implement in the future as well as the Raspberry Pi having a PoE hat.
- **VLAN** - Full VLAN support on every port
- **Gigabit Ethernet** - Every port is a Gigabit Ethernet port.
- **Linux CLI** - As the device has a Linux base it makes doing advanced tasks on it a lot more straightforward + allow scripting.
- **Noise** - Virtually no noise which is a relief after the Cisco 3750 switch.

## Installation

Now this was the hard part as it took me quite some time to understand how the Mikrotik is configured also considering there's a major difference between the 100 and 300 series. I've been provided with setup scripts from work which taught and helped me to figure out what actually needed configuring.

First we needed to assign all the interfaces to a `Bridge`. The `Bridge` is a mechanism within Mikrotik devices that allows you to separate ports via the built-in software. This would allow you to airgap 2 `Bridges` via the software without the need for a second switch. In our use case this wasn't needed and we were fine to assign all the ports to the single main `Bridge` and name all the ports.

To set up VLAN's on a Mikrotik 100 series you would need to take the following 2 steps.

  1. Assign the port to the respective VLAN - In Winbox under `Switch` -> `VLAN` -> `VLAN` (tab) you would need to set up the VLAN ID's and assign the ports that are going to be a member of this VLAN.
  2. Set the Egress VLAN Tag - In Winbox under `Switch` -> `VLAN` -> `Eg. VLAN Tag` you will need to set what ports need their traffic tagging with a VLAN tag. This is mainly for access points and trunk/uplink ports.

The one thing I needed to keep in mind here as well is that the CRS112 uses a switch chip for hardware switching and a CPU for RouterOS processing. You need to assign the switch CPU to the VLAN's you want to manage the switch from to allow layer 3 discovery.

One of the next steps is that we will need to set the IP address of the switch to one on the management VLAN. We do this in Winbox via `IP` -> `Addresses`. We create a new address here with the below details

```
Enabled: ✅
Comment:
Address: 172.16.10.2/24
Network: 172.16.10.0
Interface: bridge
```
We also need to set a route to tell the switch to send any traffic to the OpnSense for further router. We do this via `IP` -> `Routes` where we set the following settings:

```
Enabled: ✅
Comment:
Dst. Address: 0.0.0.0/0
Gateway: 172.16.10.1 - Reachable Bridge
```
The next step would be to set the DNS servers for the switch. This is mainly needed so the switch can get upgrades from the Mikrotik servers and actually get to them. I wanted this to not rely on the Pi-Hole and set this to `1.1.1.1` and `8.8.8.8`.

That pretty much sums it up. If you want the exact details of the config you can find this in the link below.

**[Config Link](https://github.com/Andur1n/Homelab/blob/main/Switch/Mikrotik%20CRS112-8P-4S-IN/currentconfig.rsc)**

## RouterOS 6 vs 7 - Side Note

I was considering to upgrade the switch from RouterOS 6 to 7 as a good habit would be to always run this on the latest version. I couldn't have been farther from the truth here.

As the CRS112 is quite a lightweight switch it's generally recommended to keep the switch running on RouterOS 6 as this is currently still on longterm support with Mikrotik with no EOL date.

## 🏁 Conclusion

Mikrotik's are definitely harder initially to setup than a regular Cisco switch however once you get the logic and understanding they're amazing bang for your buck. 

I've currently already got all the ports (excluding the SFP ports) in use so might very shortly even need to look at either a second CRS112 or a 16 port alternative.

Genuinely I've been impressed by the device and it's definitely become one of my favorite parts of the home lab to work with as well as being a great aid to help me at work.

---
```
  MMM      MMM       KKK                          TTTTTTTTTTT      KKK
  MMMM    MMMM       KKK                          TTTTTTTTTTT      KKK
  MMM MMMM MMM  III  KKK  KKK  RRRRRR     OOOOOO      TTT     III  KKK  KKK
  MMM  MM  MMM  III  KKKKK     RRR  RRR  OOO  OOO     TTT     III  KKKKK
  MMM      MMM  III  KKK KKK   RRRRRR    OOO  OOO     TTT     III  KKK KKK
  MMM      MMM  III  KKK  KKK  RRR  RRR   OOOOOO      TTT     III  KKK  KKK

  MikroTik RouterOS 6.49.23 (c) 1999-2026       http://www.mikrotik.com/

```

