---
layout: default
title: Block the Cloud, Keep the Device
heading: Keep It Off the Internet
description: How to stop a smart device phoning home — and taking a firmware update that removes local control — without breaking it on your own network. UniFi, MikroTik, OPNsense, OpenWrt, Firewalla, DNS sinkholes and TV ads, with a Roomba worked example.
permalink: /firewall/
---

Most of the guides on this site end up in the same place: the device speaks a
perfectly good local protocol, and the only thing that can take it away is a
firmware update pushed from a server you don't control.

So don't let it reach the server.

This page is the shared how-to. Every device guide links here instead of
re-explaining it, and the worked example at the bottom is the
[Roomba](/devices/roomba/), because it's the case where getting the order
wrong actually costs you something.

## What you're blocking, and what you're not

You are blocking one thing: **the device's ability to open connections to the
internet.** That's what carries over-the-air firmware updates, telemetry, and
the vendor's remote-access path.

You are *not* blocking your own LAN. Local control — the whole point — is your
phone or your Home Assistant box talking to the device across your own network.
None of that leaves the house, and none of it should be touched.

Three things have to keep working:

| Keep working | Why |
|---|---|
| **Unicast traffic on your LAN** | The actual control channel. HTTP, MQTT, whatever the device speaks. |
| **Multicast and broadcast on the device's subnet** | mDNS (5353), SSDP (1900) and vendor discovery probes are how anything finds the device in the first place. |
| **DHCP, and often DNS** | A device that can't get a lease falls off the network entirely. Let it resolve names; it just won't be able to connect to them. |

> **The honest limit of DNS-only blocking.** Sinkholing hostnames in Pi-hole is
> the easiest thing on this page and the weakest. A device that ignores your
> DHCP-supplied resolver, hardcodes `8.8.8.8`, or uses DNS-over-HTTPS walks
> straight past it. It's a fine belt; the firewall rule is the braces.

### Blocking "just the update server" mostly doesn't work

The tempting version of this is to block one hostname and leave everything else
alone, so the vendor app keeps working from outside the house. In practice:

- Vendors move update traffic between hosts and CDNs without telling you.
- Most of these devices fetch updates from the *same* endpoint they use for
  everything else.
- A blocklist that's one host short is a firmware update that arrives anyway,
  and you find out when local control stops.

Block outbound wholesale. Then decide, per device, whether you actually miss
anything.

## Pick a lever

| Lever | Strength | Cost |
|---|---|---|
| **Block one device** | Strong. The device simply can't route out. | A rule for every device. |
| **A separate network for all of them** (a VLAN) | The gold standard. One rule covers every device on it, including the ones you buy next year. | Real work, and your devices [stop showing up in scans](#a-separate-network-the-gold-standard). |
| **A different DNS server for one device** | Weak against a device that wants out, but the right tool for [a TV's ads](#ads-on-a-tv). | Easy. Often a setting on the device itself. |
| **DNS sinkhole** | Weak on its own. | Trivial. Good as a second layer or a first experiment. |

If you have one Roomba, block the Roomba. If you have a house full of this
stuff, build the separate network — you'll do it once instead of thirty times.

If you block devices one at a time, three things decide whether the block holds:

- **Match the MAC address, not the IP.** If your internet provider gives you
  IPv6, a device can use that too. It picks its own IPv6 addresses and changes
  them, so a rule for `192.168.1.50` never sees that traffic. The recipes below
  match the MAC address wherever the router can.
- **Restart the device afterwards.** Most routers apply a new rule only to new
  connections. One that was already open carries on, and an update can arrive
  through it.
- **Give it a fixed address as well.** A DHCP reservation is fine. You'll need
  the address if you ever have to add the device by hand, and any rule that can
  only match an IP depends on it.

---

## A separate network: the gold standard

Put your smart devices on a network of their own, usually with its own Wi-Fi
name, and set three rules:

1. **From that network to the internet:** block.
2. **From that network to your main one:** block. A hijacked light bulb then
   can't reach your computers.
3. **From your main network to that one:** allow. Replies come back without a
   rule of their own, so your phone and Home Assistant can still control
   everything.

> **The catch: your devices stop showing up in scans.** They announce themselves
> with mDNS, SSDP or a broadcast, and none of those leave the network they were
> sent on. The Liberated Bread app, Home Assistant and the vendor's app all stop
> finding them at once. Nothing is broken: a device whose address you know still
> does what you tell it.

There are two ways around that.

**Add devices by address.** Give each one a fixed address, then type that
address into Home Assistant. Our app will take one too, with **Add by address**
on the Wi-Fi scan screen, but only in versions after 0.0.4.

**Have the router pass the announcements on.** An mDNS repeater covers about six
in ten of the network devices we know how to find. The rest, Roombas and Kasa
plugs among them, use SSDP or some kind of broadcast, and those need a broadcast
relay.

- *mDNS:* the **Multicast DNS** switch on UniFi, the `mdns-repeater` package on
  OpenWrt, `os-mdns-repeater` on OPNsense, Avahi on pfSense, and a built-in
  setting on MikroTik ([below](#mikrotik-routeros-7)).
- *SSDP and broadcasts:* `os-udpbroadcastrelay` on OPNsense, and the UDP
  Broadcast Relay package on pfSense.

One exception: **Samsung's TVs refuse connections from another network**,
whatever your router allows. Keep those on the same network as the phone or the
Home Assistant box that controls them, and deal with them one at a time.

---

## Let a script do it (OpenWrt and MikroTik)

On these two you don't have to write the rules by hand. Our
[router setup script](https://liberatedbread.github.io/liberatedbread-protocol-specs/router-setup/)
lists the devices on your network and asks about each one: block its internet
access, block only its updates, filter its ads, or give it a DNS server you
choose. It shows you what will change, makes the changes when you say yes, and
can take them out again. It can also ask your iRobot account which Roombas you
have, because some can't do without iRobot's cloud.

So far it has only run on virtual routers, not real ones, and nobody has tried
the iRobot sign-in with a real account yet. Read what it prints before you say
yes, and please
[tell us how it went](https://github.com/liberatedbread/liberatedbread-protocol-specs/issues).

---

## UniFi (Cloud Gateway, Dream Machine, UXG)

UniFi has moved this UI around repeatedly across Network 7, 8 and 9 releases,
so what follows describes **what the rule has to say**, with the current
setting names. If a menu has moved, you're looking for the rule, not the path.

### 1. Pin the address

Find the device under **Client Devices**, open it, and set a **Fixed IP
Address**. UniFi writes a DHCP reservation.

### 2a. The simple version — one client, one rule

**Settings → Security → Traffic & Firewall Rules → Traffic Rules → Create
Entry**

- **Action**: Block
- **Category / Target Type**: Internet — not "Local Network", which would break
  the thing you're trying to keep
- **Source / Target**: the specific client (or its IP)

That's it. The device keeps its lease, keeps answering on the LAN, and gets
nothing out of the WAN.

### 2b. The scalable version — a zone

UniFi Network 9 replaced the old rule list with **zone-based firewalling**:
interfaces get grouped into zones and you write policies between zones.

1. **Settings → Networks** — create an IoT VLAN and put the device on it.
2. **Settings → Security → Zone-Based Firewall** — create an **IoT** zone and
   assign that network to it.
3. Policy: **Source** IoT zone → **Destination** External (WAN) → **Block**.
4. Policy: **Source** your trusted/internal zone → **Destination** IoT zone →
   **Allow**. This is stateful, so replies come back without a second rule —
   your phone and Home Assistant can reach in, the IoT zone can't reach out.

New zones block everything between themselves by default, so expect to add
allows rather than blocks once you're in this mode.

> **The gotcha that catches everyone.** Putting devices on their own VLAN
> stops discovery dead. Turn on **Multicast DNS** for the IoT network
> (**Settings → Networks →** *your IoT network* **→ Advanced**) so mDNS crosses
> the boundary.
>
> That fixes mDNS and *only* mDNS. UniFi's reflector does not relay plain UDP
> broadcast, so a device found by a broadcast probe — a Roomba on UDP 5678, a
> TP-Link Kasa plug on 9999 — will not be discovered from another VLAN no
> matter what you enable. Either keep the controller on the same VLAN as the
> device, or skip discovery and configure it by its fixed IP.

---

## MikroTik (RouterOS 7)

One rule for IPv4, and the same one again for IPv6.

```
# 1. Pin the address the device has now
/ip dhcp-server lease
make-static [find where mac-address=AC:F4:73:AA:BB:CC]

# 2. Refuse whatever it sends anywhere but your LAN, and put that rule first
/ip firewall filter
add chain=forward action=reject reject-with=icmp-admin-prohibited \
    src-mac-address=AC:F4:73:AA:BB:CC out-interface-list=!LAN \
    comment="no internet: Roomba"
move [find where comment="no internet: Roomba"] [:pick [find where !dynamic] 0]

# 3. The same for IPv6
/ipv6 firewall filter
add chain=forward action=reject reject-with=icmp-admin-prohibited \
    src-mac-address=AC:F4:73:AA:BB:CC out-interface-list=!LAN \
    comment="no internet: Roomba"
move [find where comment="no internet: Roomba"] [:pick [find where !dynamic] 0]
```

If `move` answers that it can't move a rule before itself, the rule is already
first.

Three things to check:

- **`LAN` must be a real interface list** containing your bridge. RouterOS's
  default configuration ships one; if you built the config by hand, confirm
  with `/interface list member print`. The rule refuses whatever leaves by an
  interface outside that list, so a VPN isn't a way out either. If you control
  the device from another network of yours, say a Home Assistant on its own
  VLAN, add that network to the list too, or the device's answers are refused.
- **Rule order.** The stock rules let any connection that is already open carry
  on, and an `accept` rule of your own may let more through, so this rule goes
  above them. Restart the device all the same: MikroTik's fasttrack lets an open
  connection skip the firewall altogether.
- **The chain.** Use `chain=forward`, not `chain=input`. `input` is traffic to
  the router itself, and refusing that takes away the device's DHCP and DNS.

If your devices are on a VLAN, this repeats their mDNS announcements to your
main network (RouterOS 7.16 or newer, with your own interface names). It needs
the firewall rule too, because the stock firewall drops the announcements before
the repeater sees them:

```
/ip dns set mdns-repeat-ifaces=bridge,vlan-iot
/ip firewall filter
add chain=input action=accept protocol=udp dst-port=5353 \
    in-interface=vlan-iot comment="mDNS from the IoT network"
move [find where comment="mDNS from the IoT network"] [:pick [find where !dynamic] 0]
```

Sinkholing a hostname as a second layer:

```
/ip dns static
add name=download.tplinkcloud.com address=127.0.0.1 type=A
```

That one is where TP-Link Kasa devices fetch firmware images. There are
ready-made lists for more devices under
[DNS sinkholing](#dns-sinkholing-pi-hole-adguard-home).

---

## OPNsense and pfSense

Same shape on both. Order matters — firewall rules are evaluated top down and
the first match wins, so the allow has to come first.

1. **Services → DHCPv4 →** *your LAN* — add a static mapping.
2. **Firewall → Aliases** — make an alias, e.g. `roomba`. On OPNsense, give it
   the type **MAC addresses** and the device's MAC, which follows the device's
   IPv6 addresses too. On pfSense, make a Host alias holding that IP. (Do this
   even for one device. When there are five, you edit the alias instead of the
   rules.)
3. **Firewall → Rules → LAN**, in this order:
   - **Pass** — Source `roomba`, Destination `LAN net`. Keeps local control.
   - **Block** — Source `roomba`, Destination `any`. Everything else, including
     the internet.

On OPNsense, set both rules to **IPv4+IPv6**.

**pfSense and IPv6:** its ordinary rules can't match a MAC address, so the ones
above only cover IPv4. If your network has IPv6, put the device on
[a separate network](#a-separate-network-the-gold-standard) with no way out.

If you have several internal subnets, use an RFC1918 alias as the pass
destination instead of `LAN net`.

---

## OpenWrt

```sh
uci add firewall rule
uci set firewall.@rule[-1].name='No internet: Roomba'
uci set firewall.@rule[-1].src='lan'
uci set firewall.@rule[-1].dest='wan'
uci set firewall.@rule[-1].src_mac='AC:F4:73:AA:BB:CC'
uci set firewall.@rule[-1].proto='all'
uci set firewall.@rule[-1].target='REJECT'
uci commit firewall
service firewall reload
```

This covers IPv4 and IPv6. If you have a VPN in a firewall zone of its own, add
the rule again with that zone as `dest`, or the device can leave that way. Then
restart the device: OpenWrt lets its open connections carry on.

`REJECT` rather than `DROP` on purpose: the device gets an immediate refusal
instead of retrying a dead connection for minutes on end, which is easier on
its battery and much easier to read in a packet capture.

Pin the lease in **Network → DHCP and DNS → Static Leases**, or in
`/etc/config/dhcp`.

---

## Firewalla

Open the device in the app, then **Rules → Block → Internet**. Firewalla
understands the difference between internet and LAN traffic natively, so
there's nothing else to get right.

---

## A generic consumer router

Look for **Access Control**, **Parental Controls**, or **Device Blocking**.
Most will block a device by MAC address.

Two caveats worth knowing before you rely on it:

- Some of these only block on a *schedule*. "All day, every day" is usually
  available but you may have to set it explicitly.
- A few block the device from the network entirely rather than from the
  internet, which takes local control with it. If the device disappears from
  Home Assistant the moment you enable the rule, that's what happened — and
  this router can't do what you need.

If neither works, the DNS sinkhole below is your remaining option on that
hardware.

---

## DNS sinkholing (Pi-hole, AdGuard Home)

Add the vendor's hostnames to a blocklist and they resolve to nothing.

You don't have to work the names out yourself. The protocol docs publish
[per-device blocklists](https://liberatedbread.github.io/liberatedbread-protocol-specs/blocking-vendor-updates/)
for Pi-hole, AdGuard Home, dnsmasq, Unbound, RouterOS and others, for the
devices whose hostnames we know. There is one that stops only firmware updates
and one that cuts the device off. They leave out names that would break the
device, such as the one an LG TV gets its clock from.

This is a fine second layer and a bad only layer, for the reason in the box
near the top: it works exactly as long as the device uses the resolver you gave
it. To make it harder to escape:

- **Redirect port 53** at the router — NAT any outbound TCP/UDP 53 back to your
  own resolver, so a hardcoded `8.8.8.8` lands on Pi-hole anyway.
- **Block 853** (DNS-over-TLS) outbound.
- DNS-over-HTTPS is port 443 and indistinguishable from ordinary traffic
  without deep inspection. If a device does that, only a firewall rule stops
  it.

---

## Ads on a TV

A TV needs the internet for streaming, so cutting it off isn't an option. What
you can do is give the TV, and only the TV, a DNS server that doesn't answer for
ad and tracking hosts.

**Which server.** Your own Pi-hole or AdGuard Home, if you run one. If not,
[AdGuard has a public one](https://adguard-dns.io/en/public-dns.html):
`94.140.14.14`, with `94.140.15.15` as the second. AdGuard then sees the names
your TV looks up.

**Where to set it.** On the TV itself is easiest, and works with any router.
Menus move between model years, but look for:

- *Samsung:* **Settings → Network → Network Status → IP Settings → DNS setting →
  Enter manually**
- *LG:* **Settings → All Settings → Network**, pick your connection, then
  **Advanced Wi-Fi Settings → Edit** and untick **Set automatically**

If your TV has no such setting, the router can hand it a different DNS server.
[Our script](#let-a-script-do-it-openwrt-and-mikrotik) does that on OpenWrt and
MikroTik. On Firewalla, turn on **Ad Block** and apply it to the TV.

**What to expect.** Fewer ads and less tracking in the TV's own menus. It can't
remove YouTube's ads, or any others that come from the same servers as the
video. It won't stop the TV's updates either. For an LG, the
[blocklists above](#dns-sinkholing-pi-hole-adguard-home) cover those.

---

## Check that it worked

**Watch the drops.** Every platform above logs them: UniFi under Insights,
MikroTik with `/log print` if you add `log=yes` to the rules, OPNsense/pfSense
under Firewall → Log Files. Seeing the device try and fail is the confirmation.

**Watch the wire — from the router, not from your laptop.** Run this as root
*on* the router or AP, or on a machine fed by a mirrored/SPAN switch port:

```bash
# Everything the device exchanges with the outside, over IPv4 and IPv6.
# br-lan is OpenWrt's name for the LAN side. Use your own router's.
tcpdump -ni br-lan 'ether host ac:f4:73:aa:bb:cc and (ip or ip6)
  and not (src net 192.168.1.0/24 and dst net 192.168.1.0/24)
  and not ether multicast and not net fe80::/10'
```

A working block shows attempts that go nowhere: a `[S]` with no answer, or one
met at once by a refusal (`[R.]` or `unreachable`), which comes from your own
router. A longer exchange means the device is getting out.

The location matters more than the filter. On switched Ethernet or Wi-Fi, an
ordinary machine on the same subnet never receives traffic between the device
and the gateway — the switch forwards those frames only to the port they are
addressed to, and promiscuous mode does not change what the switch sends you.
Capturing from your laptop therefore shows silence whether the block works or
not, so silence there tells you *nothing*. Only the drop log above and a
capture at the gateway can distinguish "blocked" from "not seen".

**Then use the thing.** Open Home Assistant, or the Liberated Bread app, and
send a command. If it works, you're done: the device is alive, local, and can't
be updated out from under you.

---

## Worked example: an iRobot Roomba

Wi-Fi Roombas from 2024 or earlier run an MQTT broker on the robot itself, which
keeps working with no internet at all. The 2025 line has none you can rely on —
which is a fairly direct demonstration of why you'd want to freeze the firmware
on an older one. [Check which one you
have](/devices/roomba/#check-which-robot-you-have-first) before you block it:
some of the new ones can't be controlled without iRobot's cloud.

> **Do this in the right order.** Get the robot's password *first*, block it
> *second*. One of the two ways to get that password goes through iRobot's
> servers, and a firewall rule added first turns a five-minute job into
> temporarily undoing your own work. The [Roomba
> guide](/devices/roomba/) walks through both routes.

### What the robot talks to

| Port / protocol | Where | Blocking it |
|---|---|---|
| TCP 8883 (MQTT over TLS) | **The robot, on your LAN** | **Leave alone.** This is local control. |
| UDP 5678 (broadcast) | Your LAN | **Leave alone.** Discovery. |
| TCP 443 | iRobot / AWS IoT | Block. Cloud control, telemetry, firmware. |
| UDP 123 (NTP) | Time servers | See below. |

**Don't use a DNS blocklist for this one.** The iRobot hostnames you'll find
published, `disc-prod.iot.irobotapi.com` and `unauth3.prod.iot.irobotapi.com`
among them, belong to the account sign-in that apps use to fetch the robot's
password. Nothing public shows the robot itself calling them, so blocking them
breaks that route and leaves the robot untouched. The robot's own link goes to
an AWS IoT endpoint nobody has published. Block the robot itself, which needs
no hostname at all. The details are in our
[protocol spec](https://github.com/liberatedbread/liberatedbread-protocol-specs/blob/main/device-specs/devices/irobot-roomba.yaml).

### What you keep

- Start, pause, stop, dock and locate
- Battery level, mission phase, bin-full
- Discovery on your own network
- Everything in the Liberated Bread app and Home Assistant's `roomba`
  integration

### What you lose

- The iRobot app from outside the house (it still works on your Wi-Fi)
- Cloud-stored schedules
- Map sync on the i / j / s series
- Firmware updates — the point

### Two Roomba-specific notes

**Time.** iRobot lists NTP among the ports the robot uses, and local commands
carry a timestamp from the *sender*. We haven't tested what a robot with no
time source does. If yours starts behaving oddly after you block it, allow
outbound UDP 123, or hand it your gateway's own NTP server via DHCP option 42,
before you go looking for anything more exotic.

**One client at a time.** This isn't about the firewall, but it's the next
thing that will confuse you: the robot accepts a single local connection, and a
new one evicts the old. If the iRobot app stops working locally the moment
Home Assistant connects, that's why — and it's why Home Assistant polls rather
than holding the socket open.

---

*The advice to firewall a Roomba so an over-the-air update can't take the local
API away is [koalazak](https://github.com/koalazak)'s, from
[dorita980](https://github.com/koalazak/dorita980) — as is the local protocol
that makes it worth doing. This page generalises it to the rest of the devices
we cover.*

*Router UIs change. If a menu path here is wrong, the rule description above it
still tells you what to build — and please [open an
issue](https://github.com/liberatedbread/liberatedbread-web-static/issues).*
