---
layout: default
title: The App
description: Liberated Bread is a free, open-source app that finds and controls smart devices, locally over Bluetooth and Wi-Fi when it can, with no Liberated Bread account. On Google Play for Android 7.0 and newer.
heading: The Liberated Bread App
permalink: /app/
---

A free, open-source app that finds the smart devices around you and controls
them. There's no Liberated Bread account, and your commands never go through a
server of ours.

{% include play-button.html %}

For Android 7.0 or newer. The iPhone version isn't in the App Store yet. The app
also builds for Linux desktops from
[source](https://github.com/liberatedbread/liberatedbread-mobile).

{% include beta-links.html %}

{% include app-screenshots.html shots="devices,controls,device-details,spec-packs,home-assistant,raw-gatt" %}

*Screenshots show the app's demo mode.*

## Local when it can be

When we can, we route commands locally, over Bluetooth and your own Wi-Fi. We
prioritize compatibility, though, so in some cases the app may use a device
maker's cloud. With the eufyMake E1 printer, for example, we try to use
local control but may use eufyMake's cloud.

## What it does

- **Finds devices** over Bluetooth and on your local network, and tells you
  what each one probably is.
- **Controls them** with switches, sliders and colours built from our open
  [protocol specs]({{ '/device-specs/' | relative_url }}).
- **Reads sensors**, and can forward Bluetooth readings to your own Home
  Assistant server.
- **Controls groups** of devices together, across Bluetooth and Wi-Fi.
- **Prints labels and draws on LED panels**, on the models it supports.
- **Programs some handheld radios**, with channel plans built from repeaters
  near you.
- **Adds devices without an app update**, by downloading a newer pack of specs.
- **Shows you the raw Bluetooth services** of anything it doesn't recognise.

## What to expect

There are {{ site.data.device_specs | size }} specs in the catalogue, but a spec
is not a promise of control. Some devices get full controls, some are read-only,
and some the app can only identify. Much of it was built from the spec and has
never been tried on the real device. If yours does something unexpected, the app
offers to send us a report, and shows you what's in it first.

Use it with caution, and **not for anything safety-critical**. A reading can be
wrong, late or missing. See
[the disclaimer]({{ '/disclaimer/#safety-and-device-control' | relative_url }}).

The app shows a small banner that links to our [shop]({{ '/shop/' | relative_url }}),
which has affiliate links. There are no trackers or analytics. The
[privacy page]({{ '/privacy/#what-the-mobile-app-does' | relative_url }}) lists
every connection the app can make.

## What's new in 0.0.3

Tagged on 18 December 2026. Stores can lag behind: on 21 December, Google Play
still had 0.0.1.

- **38 more devices in the catalogue**, among them EcoFlow and DJI power
  stations, Neato Botvac, Anki Cozmo, Slingbox, Awair, and the Oura and Galaxy
  rings. How much the app can do with each one varies.
- **Roomba fixes.** Signing in with an iRobot account to fetch your robot's
  password works again, and the app reconnects after something else takes the
  robot's one connection. See the [Roomba guide]({{ '/devices/roomba/' | relative_url }}).
- **Turning on heat takes an extra step** for the Anova Precision Cooker and
  Hotwired heated gear. Turning it off is still one tap.
- **QardioArm** blood-pressure cuffs get a proper readings panel.

The [full changelog](https://github.com/liberatedbread/liberatedbread-mobile/blob/main/CHANGELOG.md)
is on GitHub, and so is the place to
[report a bug](https://github.com/liberatedbread/liberatedbread-mobile/issues).
