---
layout: default
title: Privacy
description: How the Liberated Bread website, mobile app, and Home Assistant integration handle data.
permalink: /privacy/
---

## Our Policy in One Sentence

**Liberated Bread does not run analytics, advertising trackers, or a telemetry service.** The mobile app sends us nothing about your devices unless you tap to send a report, and never your precise location. Every connection it can make beyond your own devices is listed below.

## What We Don't Do

- **No analytics.** No Google Analytics, no Plausible, no server-side analytics. We don't know how many people visit the site, which pages they read, or where they come from.
- **No cookies.** We don't set any cookies. There's nothing to consent to because there's nothing being tracked.
- **No third-party scripts.** Every script on this site is our own, served from our domain, and only exists to make the site work (mobile navigation menu, device catalogue filter).
- **No telemetry.** The [mobile app](/app/) and [Home Assistant integration](/ha-plugins/) never send us device data, usage statistics, or error reports on their own. The app can send a [device report](#device-reports), only when you tap to send it.

## What the Mobile App Does

The Liberated Bread mobile app needs no Liberated Bread account and has no analytics or advertising SDK. When we can, we route commands locally, over Bluetooth or your local network. We prioritize compatibility, though, so in some cases the app may use a device maker's cloud. With the eufyMake E1 printer, for example, we try to use local control but may use eufyMake's cloud. Commands never go through a Liberated Bread server. Device settings and credentials stay on your phone, using the platform's secure storage where available.

The app is not offline-only. It makes these connections beyond your own devices, each optional or anonymous:

- An **anonymous request to liberatedbread.com** for the promotional banner configuration. Like this website, that file is served by GitHub Pages (see [Hosting](#hosting)). The banner links to our shop page, which carries affiliate links; it is not an advertising or tracking SDK.
- A **device-profile pack download**, only if you install one, from GitHub or a URL you enter.
- A connection to **your own Home Assistant server**, only if you configure it.
- A **one-time sign-in to a device maker's cloud**, only if you choose that route. Some devices only accept a password or key that their maker holds. The app can sign in to iRobot, Casambi or eufyMake to fetch it, along with details such as device names, and saves them on your phone. Your sign-in details go to that company, never to Liberated Bread, and the app does not keep your password.
- A **connection to eufyMake's cloud while a eufyMake E1 printer is open in the app**, only if you have signed in. We try to control this printer locally, but the app may use eufyMake's cloud, for example when you're away from home or your app version can't control it locally yet. When it does, your account ID and email, the printer's status and the commands you send pass through their service.
- A **repeater search you start** on the Radio tab. The app reads your location once in the foreground and works out the US state or states in range on your phone. Only those state codes go to the directories you have enabled: myGMRS anonymously, and RepeaterBook with your own access token if you supplied one. Saving a RepeaterBook token also checks it with RepeaterBook once. Precise coordinates never leave your phone. The last position is stored only on your phone, rounded to about 1 km, until you tap **Forget location**.
- A **device report you choose to send** to us. See [Device reports](#device-reports).

These third-party services have their own privacy policies, which apply when you use them. Apart from the eufyMake connection above, the app does not send them what you do with your devices.

### Device reports

When a device or radio does something its profile doesn't describe, the app shows a banner offering to report it, so we can fix the profile. **Nothing is sent unless you tap.** **What's sent?** shows you the exact contents first. A report can reach us through our server or by email:

- **Send report** sends it to our server, `svc-reports.liberatedbread.com`. Depending on your app version, your mail app may also open with the same report, or the app may offer email if our server can't be reached.
- **Email only** skips the server and opens your mail app with the report addressed to `svc-reports@liberatedbread.com`. You press send there.

A report contains:

- which device profile was matched, and the services it didn't expect
- the shape of any reply the app couldn't read: the field names of a Wi-Fi reply but not their values, a setting value the profile doesn't list, or up to 32 bytes of a Bluetooth value
- for Bluetooth, the name the device itself advertises
- for a handheld radio, its programming profile and what it answered, never its ID, name or stored channels
- the app version and your platform (Android, iOS and so on)
- anything you type in the optional details box

It does not contain Bluetooth or IP addresses, hostnames, or any name you gave the device in the app. Our server does not store your IP address. If you send the email, we receive your email address, as with any email.

### Camera and microphone

The app uses your phone's camera and microphone only when you ask it to, and never in the background.

- **Camera:** opens when you tap **Take a photo**, to print the picture or show it on an LED panel. You can choose an existing photo or file instead. The app uses only the pictures you take or choose.
- **Microphone:** listens while **Follow music with this phone** is switched on, so your lights can follow the music. It stops when you switch it off, leave that screen or leave the app. The sound is turned into brightness and colour on your phone as it arrives. It is never recorded, and only the resulting light settings go to your lights.

Your photos and sound are never sent to us and never part of a device report. If you say no when your phone asks for access, the rest of the app keeps working.

### Health readings

Blood-pressure readings and pulse-oximeter sessions are saved on your phone so you can see them next time. They are never sent to us and never part of a device report. If your phone's own backups are on, they include these readings. **Clear saved** on the device's screen deletes them from the app.

## What the Home Assistant Integration Does

The Liberated Bread custom integration for Home Assistant (`liberated_bread`):

- Communicates **only with devices on your local network** via BLE, WiFi (SSDP/mDNS), or serial
- Does **not** connect to any external server, cloud service, or telemetry endpoint
- Does **not** send device data, usage statistics, or error reports anywhere

## Hosting

This website is hosted on **GitHub Pages**. GitHub may collect [technical visitor data](https://docs.github.com/en/pages/getting-started-with-github-pages/about-github-pages#data-collection) as part of serving the site. We don't have access to that data and don't want it.

## Mailing List

If you subscribe to the mailing list via [pcfweb](https://www.pigscanfly.ca/), your email address is stored by Pigs Can Fly Labs LLC. See the [pcfweb privacy policy](https://www.pigscanfly.ca/privacy) for details. Unsubscribe any time.

## Changes

**2026-12-30:** added how the app uses the camera and microphone, said that device reports can go through our server or by email, and that the app tries to control a eufyMake E1 locally but may use eufyMake's cloud. Following music with the microphone and local control of the E1 come with the app version after 0.0.4.

**2026-12-22:** added the Casambi and eufyMake sign-ins, and the connection a eufyMake E1 printer needs, and said when the app may use a device maker's cloud. The eufyMake connections come with app version 0.0.4, and Casambi with the one after it.

**2026-12-21:** added device reports and saved health readings, which the app has had since its first release and this page had left out.

If this policy ever changes, we'll announce it. The point of Liberated Bread remains local-first control without a required cloud account.

*Last updated: 2026-12-30*
