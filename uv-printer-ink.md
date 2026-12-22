---
layout: default
title: UV printer ink and cleaning supplies
description: >-
  Third-party inks, refill shells, cleaning fluid and filters for the eufyMake
  E1 and other desktop UV printers, and what to know before you use them.
heading: UV printer ink, without the maker's cartridges
permalink: /shop/uv-printer-ink/
---

A desktop UV printer like the **eufyMake E1** sells you ink 100 ml at a time.
UV ink also comes in bottles, for far less per millilitre. This page collects
third-party alternatives for the ink, the cleaning supplies and the parts that
wear out.

**We haven't tested any of these, and refilling an E1 is still an experiment.**
Read the next section before you spend money.

**Affiliate disclosure:** the Amazon links below are affiliate links. If you buy
through them, Pigs Can Fly Labs LLC may earn a small commission at no extra cost
to you.

## Before you buy anything for an E1

- **The printer may refuse a refill.** E1 cartridges are chipped, and eufyMake
  says third-party ink can't be used. People have worked out how to
  [get ink into the cartridges](https://hackaday.com/2026/03/31/refill-uv-printer-ink-cartridges-like-its-the-late-90s/),
  but the
  [person who took them apart](https://charliex2.wordpress.com/2026/03/29/eufy-e1-ink-refilling/)
  warned that the printer may ignore the new ink. We haven't found a confirmed
  way around that.
- **The printer keeps its own tally.** The ink level it shows is a software
  estimate, so a refilled cartridge may still read as empty. It also tracks an
  expiry date for each cartridge. The printer has a setting to use expired ink,
  but old UV ink can clog the printhead.
- **It can cost you the warranty.** eufyMake's
  [warranty policy](https://www.swingdesign.com/pages/eufymake-warranty-policy)
  excludes damage from unauthorized third-party parts and consumables. The
  printhead is only covered for three months to begin with.
- **Match the ink to the printer.** The E1's lamp peaks at 395 nm. eufyMake
  doesn't say which printhead it uses.
  [One write-up](https://wiki.nadinmacht.de/en/uv-printing/printers/eufymake-e1/),
  citing a teardown, says it's probably a version of the Epson XP600.
- **There's no drop-in third-party cleaning cartridge** that we could find. The
  original holds 255 ml of cleaning fluid and 125 ml of moisturizing fluid in
  separate tanks, and collects waste ink. If you refill one, never swap or mix
  the two fluids.

Start with the smallest bottle you can get. Don't buy a set of six until one
cartridge has worked.

Got a different UV printer? The inks, cleaner and wipes below aren't specific to
the E1. Check the ink against your printer's lamp wavelength and printhead.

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

If you've refilled an E1 and it printed,
[tell us how]({{ '/contribute/' | relative_url }}). A confirmed method would be
worth a proper guide. The [disclaimer]({{ '/disclaimer/' | relative_url }})
applies here too.
