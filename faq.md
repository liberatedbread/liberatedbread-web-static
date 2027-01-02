---
layout: default
title: FAQ
description: Frequently asked questions about Liberated Bread — local device liberation, Home Assistant integration, and community contributions.
permalink: /faq/
---

## What is Liberated Bread?

Liberated Bread is a free, open-source [app](/app/) that finds the smart devices around you and controls them, locally whenever it can. When a company shuts down its cloud, "smart" devices become paperweights, and we want yours to keep working. For some devices we also publish [step-by-step guides](/devices/).

## Is there an app?

Yes. The free, open-source [Liberated Bread app](/app/) is [on Google Play]({{ site.app.play_url }}) for Android 7.0 and newer. The iPhone version isn't in the App Store yet.

## Is this legal?

**It depends, and we can't answer that for you.** We're not lawyers, and nothing here is legal advice. The laws involved are complex: copyright, rules against bypassing digital locks, terms of service, and radio and safety regulations can all apply. They vary by country, and sometimes by state or province, and they change. Something that's fine for one device in one place may not be for another device, or somewhere else.

**Always check your local laws and regulations with a lawyer before you start.** That matters most for anything that involves [jailbreaking, rooting](#does-this-require-jailbreaking-or-rooting) or replacing firmware.

What we can tell you is how we work. These guides are for hardware **you own**, and most of them talk to it over your own network or Bluetooth. We do not distribute proprietary code or copyrighted firmware. None of that guarantees a given guide is legal where you live. See [the disclaimer](/disclaimer/) for the rest.

## Can I use this for anything medical or safety-critical?

**Carefully — and for anything safety-critical, no.** Everything here — the guides, the specs, the app, the Home Assistant integration — is reverse-engineered from the outside, mostly unverified on hardware, and maintained in spare time, so treat every reading and control with caution. Where being wrong could hurt someone, don't rely on it at all.

Reading your glucose meter's history to see which breakfast spikes you? Go for it — dealer's choice, with the usual caution that a number may be off. Using that same number to decide an insulin dose? Absolutely not: use the meter's own display and whatever your care team told you. The same goes for blood-pressure cuffs and oximeters (a personal log, not a clinical reading), gas alarms (the buzzer is the safety device, not a notification), motorised doors and gates, and anything on wheels. See [the disclaimer](/disclaimer/#safety-and-device-control).

## Do I need to be technical?

Not to use the app: install it and scan for what's nearby. Our device guides range from difficulty level 1 (🍞 — basic router config and copy-paste YAML) to level 3 (🍞🍞🍞 — command-line tools, custom firmware, hardware mods). Start with a level-1 guide like the WeMo switch liberation and work up.

## What devices are supported?

See the [device catalogue](/devices/) for currently-documented devices. We also publish **[{{ site.data.device_specs | size }} protocol specs]({{ '/device-specs/' | relative_url }})** covering sensors, lights, climate devices, locks, vehicles, printers, and more. The [app](/app/) and the [Home Assistant integration](/ha-plugins/) are built on them. A spec means the protocol is written down, not that every device in it can be controlled yet.

## My device isn't listed. Can you add it?

Probably! If your device has an Android companion app, we can decompile it to extract the Bluetooth or WiFi protocol. [Open a GitHub Discussion](https://github.com/liberatedbread/liberatedbread-web-static/discussions) with the device name and model number. If you're technical, see the [contribution guide](/contribute/).

Another thing you can do is grab a Bluetooth (BTLE) capture of the companion app talking to the device and send it along — often that trace is enough to work out the protocol. You can capture on [Android](https://source.android.com/docs/core/connect/bluetooth/verifying_debugging) (turn on the Bluetooth HCI snoop log in Developer Options), on [iOS](https://developer.apple.com/bug-reporting/profiles-and-logs/) (install Apple's Bluetooth logging profile and use PacketLogger), or with a dedicated sniffer like Nordic's [nRF Sniffer for Bluetooth LE](https://www.nordicsemi.com/Products/Development-tools/nRF-Sniffer-for-Bluetooth-LE).

> **Strip out accounts and private info first.** A Bluetooth capture can contain account credentials, tokens, email addresses, location, or other personal data. Scrub anything sensitive before you share it — and if the device or app requires an account, we recommend creating a temporary account with non-private info and pairing with that, so nothing personal ends up in the trace to begin with.

## Does this require jailbreaking or rooting?

**Mostly no, but some devices do.** For most devices, we connect over your local WiFi network or Bluetooth and leave the device's own software alone: no custom firmware, no rooting. For WiFi devices, the only change is usually a firewall rule on your router to block cloud access — see [Keep It Off the Internet](/firewall/) for how to write that rule on UniFi, MikroTik, OPNsense, OpenWrt and the rest.

Some devices are locked down enough that there's no other way in. Rescuing an old Echo Dot is a good example: you have to jailbreak it before it will run anything other than Amazon's software. Jailbreaking can brick a device or void its warranty, and it raises more legal questions than talking to a device over your own network, so read [Is this legal?](#is-this-legal) first.

## Why block a device from the internet at all?

Because an over-the-air firmware update is the most likely way local control disappears. It has already happened: TP-Link closed port 9999 on newer Kasa hardware, and iRobot's 2025 Roombas ship without the local control that older ones have. A device that can't reach the vendor keeps the protocol it shipped with. [Keep It Off the Internet](/firewall/) walks through doing that without breaking discovery or local control.

## Will my device lose features without the cloud?

Sometimes. Cloud-dependent features (voice assistants, remote-from-anywhere access, manufacturer analytics) won't work. But the core functionality — turning switches on/off, reading sensors, changing colors — works locally and usually faster without the cloud round-trip.

You can get remote access back without the vendor's cloud. [Tailscale](https://tailscale.com/) on a computer that stays on at home can help: set it up as a [subnet router](https://tailscale.com/docs/features/subnet-routers) and your phone can reach the Wi-Fi devices on your home network from anywhere. Make it an [exit node](https://tailscale.com/docs/features/exit-nodes) too if you want the rest of your phone's internet traffic to go through home. An exit node alone won't reach your devices. Bluetooth devices still need you nearby, and automatic discovery usually won't work from away.

## How do I access my devices away from home?

Use Home Assistant's [remote access](https://www.home-assistant.io/docs/configuration/remote/) (Nabu Casa, a VPN such as [Tailscale](#will-my-device-lose-features-without-the-cloud), or a reverse proxy). Liberated Bread devices are regular Home Assistant entities, so they work with whatever remote access solution you already use.

## Can I help?

Absolutely. We need:
- **Device testing** — run a guide on your physical device and report back
- **New guides** — see the [contribution guide](/contribute/)
- **Protocol specs** — help reverse-engineer device protocols
- **Code** — improve the [mobile app](https://github.com/liberatedbread/liberatedbread-mobile) or the [Home Assistant integration](https://github.com/liberatedbread/ha-plugins)

Join the `#liberated-bread` channel on the [Pigs Can Fly Labs Discord](https://www.pigscanfly.ca/discord).

## Is Liberated Bread free?

Yes. The guides are free to read and share, and the app, the protocol specs and the Home Assistant integration are open source under the Apache 2.0 licence. Liberated Bread is a project of Pigs Can Fly Labs LLC — a small business, not a non-profit. We publish free content because we believe you should own your devices.

## What's with the name?

*Liberated Bread* is an homage to Cory Doctorow's novella [*Unauthorized Bread*](https://craphound.com/unauthorizedbread/), about refugees who jailbreak locked-down appliances. The ethos: you own your devices, not the manufacturer's cloud.

## Is this connected to the bread price-fixing case?

No. Liberated Bread is not affiliated with, party to, or in any way involved in the [Canadian bread price-fixing scandal](https://en.wikipedia.org/wiki/Bread_price-fixing_in_Canada) — the arrangement to inflate the price of packaged bread from roughly 2001 to 2015. We fix toasters, not prices.

We do think it rhymes, though. Canada Bread [pleaded guilty and was fined $50 million](https://www.ppsc-sppc.gc.ca/eng/nws-nvs/2023/21_06_23.html); Loblaw and George Weston admitted participating, got immunity for reporting it, and later agreed to a $500-million class-action settlement; the other companies named have denied wrongdoing, and those allegations remain allegations. Allegedly, then, that is how far companies will go to keep you from enjoying toast at a reasonable price — with no internet required. Add the internet and you get our beat instead: a working appliance bricked because a vendor turned off a server. See [About](/about/#not-that-bread-thing).
