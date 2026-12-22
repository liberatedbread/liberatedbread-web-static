---
layout: default
title: UV printer ink and cleaning supplies
description: >-
  Third-party inks, cleaning fluid and other supplies for desktop UV printers
  like the eufyMake E1 and xTool O1 Omni, and what to know before you use them.
heading: UV printer ink, without the maker's cartridges
permalink: /shop/uv-printer-ink/
---

Desktop UV printers like the **eufyMake E1** and **xTool O1 Omni** take ink in
small cartridges, mostly 100 to 125 ml. UV ink also comes in bottles, for far
less per millilitre. This page collects third-party alternatives for the ink,
the cleaning supplies and the parts that wear out.

Neither maker supports third-party ink, but **both printers can be modified to
take it**. How to do that is below. We haven't tested the products in the list
ourselves.

**Affiliate disclosure:** the Amazon links below are affiliate links. If you buy
through them, Pigs Can Fly Labs LLC may earn a small commission at no extra cost
to you.

## Before you buy anything

- **You'll be modifying the cartridges.** eufyMake says third-party ink can't be
  used in the E1, and xTool
  [says the same](https://www.xtool.com/blogs/xtool-academy/xtool-o1-ink-and-maintenance)
  about the O1. People do it on both by refilling the original cartridges, so
  keep your empties.
- **It can cost you the warranty.** eufyMake's
  [warranty policy](https://www.swingdesign.com/pages/eufymake-warranty-policy)
  excludes damage from unauthorized third-party parts and consumables. xTool
  says other ink may affect cover for printhead problems. The printhead is only
  covered for three months to begin with on the E1, and on the
  [O1 in the US](https://www.swingdesign.com/pages/xtool-o1-omni-uv-printer-frequently-asked-questions).
- **Match the ink to the printhead and the lamp.** Details for each printer are
  below. Ink made for a different head can clog it, and ink made for a different
  lamp may not cure.
- **Colours will shift.** The maker's colour profiles are tuned to its own ink.
- **An update could undo it.** Before you update the printer or its app, check
  that other people's refills still work on the new version.

Start with the smallest bottle you can get. Don't buy a set of six until one
cartridge has worked.

### eufyMake E1

- **Refill it through a new hole.** iMakeStuff
  [drills the cartridge](https://www.hackster.io/news/how-to-use-third-party-ink-in-a-eufymake-e1-uv-printer-c55addf8bf38),
  fits a threaded insert with a plug, and injects the ink with a syringe.
- **Or through the valve.** You can also
  [get ink in without drilling](https://hackaday.com/2026/03/31/refill-uv-printer-ink-cartridges-like-its-the-late-90s/),
  by holding the spring-loaded valve open. The
  [teardown behind that](https://charliex2.wordpress.com/2026/03/29/eufy-e1-ink-refilling/)
  has the details.
- **Pull the trapped air out afterwards**, with a fine needle and a syringe.
  [This refill mod](https://makerworld.com/en/models/2722353-eufymake-e1-ink-cartridge-mod-refilling)
  covers it. Skip it and the nozzles can drip.
- **It will say it's empty, and print anyway.** The level it shows is a software
  estimate that a refill doesn't change. Keep track of what's really in there.
- **It tracks an expiry date for each cartridge.** The printer has a setting to
  use expired ink, but old UV ink can clog the printhead.
- **Printhead and lamp:** the lamp peaks at 395 nm. eufyMake doesn't say which
  printhead it uses.
  [One write-up](https://wiki.nadinmacht.de/en/uv-printing/printers/eufymake-e1/),
  citing a teardown, says it's probably a version of the Epson XP600.
- **There's no drop-in third-party cleaning cartridge** that we could find. The
  original holds 255 ml of cleaning fluid and 125 ml of moisturizing fluid in
  separate tanks, and collects waste ink. It can be refilled and emptied by
  syringe too. Never swap or mix the two fluids.

### xTool O1 Omni

- **Refill the original cartridge.** OMNI Refill has a
  [guide and video](https://omnirefill.com/how-to/): fill it through its port,
  weigh it as you go, reseal it and check for leaks.
- **Then reset the ink level**, so the printer knows there's ink in it.
  [OMNI Refill](https://omnirefill.com/) does that from Windows or macOS, and
  [TechRepairs4U's resetter](https://github.com/TechRepairs4U/xtool-o1-omni-ink-resetter)
  from Windows. Both are unofficial, and we haven't checked either.
- **Expired ink doesn't lock the printer.** A reseller's
  [FAQ](https://www.swingdesign.com/pages/xtool-o1-omni-uv-printer-frequently-asked-questions)
  says the software reminds you when ink passes its 12-month shelf life, and
  the printer carries on.
- **Printhead and lamp:** every edition uses the Epson F1080, also sold as the
  XP600. We couldn't find the lamp's wavelength, so ask xTool before you buy ink.
- **Don't swap ink types.** Fabric ink and UV ink aren't interchangeable, and
  neither are rigid and flexible UV ink.

### Another UV printer

The inks, cleaner and wipes below aren't specific to either printer. Check the
ink against your printer's lamp wavelength and printhead.

## Supplies

{% assign uv = site.data.shop.sections | where: "id", "uv-printer" | first %}
{% include shop-items.html items=uv.items %}

## Handling UV ink

- **Keep it off your skin.** Uncured UV ink can cause an allergy that doesn't go
  away. Wear nitrile gloves and eye protection, and change gloves when you spill
  on them.
- **Open a window.** The ink smells, and so does the cleaner.
- **Never pour ink or used cleaner down the drain.** Take it to your local
  hazardous waste drop-off.
- **Keep bottles out of sunlight.** Daylight has enough UV to set the ink.

If you've refilled one of these and it printed,
[tell us how]({{ '/contribute/' | relative_url }}). We'd like to write a proper
guide. The [disclaimer]({{ '/disclaimer/' | relative_url }})
applies here too.
