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

**We haven't tested any of these, and refilling these printers is still an
experiment.** Read the next section before you spend money.

**Affiliate disclosure:** the Amazon links below are affiliate links. If you buy
through them, Pigs Can Fly Labs LLC may earn a small commission at no extra cost
to you.

## Before you buy anything

- **The makers don't support it.** eufyMake says third-party ink can't be used
  in the E1. xTool
  [says the same](https://www.xtool.com/blogs/xtool-academy/xtool-o1-ink-and-maintenance)
  about the O1.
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

Start with the smallest bottle you can get. Don't buy a set of six until one
cartridge has worked.

### eufyMake E1

- **The printer may refuse a refill.** Cartridges are chipped. People have
  worked out how to
  [get ink into them](https://hackaday.com/2026/03/31/refill-uv-printer-ink-cartridges-like-its-the-late-90s/),
  but the
  [person who took them apart](https://charliex2.wordpress.com/2026/03/29/eufy-e1-ink-refilling/)
  warned that the printer may ignore the new ink. We haven't found a confirmed
  way around that.
- **The printer keeps its own tally.** The ink level it shows is a software
  estimate, so a refilled cartridge may still read as empty. It also tracks an
  expiry date for each cartridge. The printer has a setting to use expired ink,
  but old UV ink can clog the printhead.
- **Printhead and lamp:** the lamp peaks at 395 nm. eufyMake doesn't say which
  printhead it uses.
  [One write-up](https://wiki.nadinmacht.de/en/uv-printing/printers/eufymake-e1/),
  citing a teardown, says it's probably a version of the Epson XP600.
- **There's no drop-in third-party cleaning cartridge** that we could find. The
  original holds 255 ml of cleaning fluid and 125 ml of moisturizing fluid in
  separate tanks, and collects waste ink. If you refill one, never swap or mix
  the two fluids.

### xTool O1 Omni

- **We haven't found anyone who has refilled one.** It uses closed cartridges,
  so treat bottled ink for it as a project, not a purchase.
- **Expired ink doesn't lock the printer.** A reseller's
  [FAQ](https://www.swingdesign.com/pages/xtool-o1-omni-uv-printer-frequently-asked-questions)
  says the software reminds you when ink passes its 12-month shelf life, and
  the printer carries on.
- **Printhead and lamp:** every edition uses the Epson F1080, also sold as the
  XP600. We couldn't find the lamp's wavelength, so ask xTool before you buy ink.
- **The fabric edition also takes a different ink.** UV ink is for its UV head
  only.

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
[tell us how]({{ '/contribute/' | relative_url }}). A confirmed method would be
worth a proper guide. The [disclaimer]({{ '/disclaimer/' | relative_url }})
applies here too.
