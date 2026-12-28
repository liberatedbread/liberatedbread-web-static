---
layout: default
title: eufyMake E1 parts, refills and cleaning supplies
description: >-
  Third-party parts for the eufyMake E1 UV printer: refillable cartridges, ink,
  cleaning fluid, air filters, vent adapters and covers, and what to check
  before you buy.
heading: Parts and supplies for your eufyMake E1
permalink: /shop/eufymake-e1/
---

You don't have to buy everything for a **eufyMake E1** from eufyMake. Other
people now make refillable cartridges, air filters, vent adapters, mats and
covers for it. This page says what exists, what to watch for, and where the
maker's own part is still the better buy.

We haven't tested any of these products. "Fits the E1" is the seller's claim,
and most listings are too new to have many reviews.

**Affiliate disclosure:** the Amazon links below are affiliate links. If you buy
through them, Pigs Can Fly Labs LLC may earn a small commission at no extra cost
to you. We earn nothing from the other links.

Got a different printer? See
[supplies for any UV printer]({{ '/shop/uv-printer-ink/' | relative_url }}).

## What wears out, and when

| Part | eufyMake says | Third-party version? |
|---|---|---|
| Ink cartridges | Each has an expiry date | Refill shells and bottled ink |
| Cleaning cartridge | 18-month shelf life | Lids and fluid, but no whole cartridge |
| Air filter | About 6 months | Yes |
| Ink pad and scraper | About 6 months | None found |
| Foam pad | Check every 6 months | None found |
| Adhesive mat | When it stops gripping | Silicone mats |
| Printhead | No set time | Bare Epson heads, but none that drops in |

The times come from eufyMake's
[accessories guide](https://service.eufymake.com/article-description/eufy-Make-UV-Printer-E1-Maintenance-Accessories-Guide)
and [cleaning cartridge page](https://www.eufymake.com/products/eufymake-e1-cleaning-cartridge).
The printer reminds you about the filter, ink pad and scraper.

## Made for the E1

{% assign e1 = site.data.shop.sections | where: "id", "eufymake-e1" | first %}
{% include shop-items.html items=e1.items %}

## Ink, fluids and basics

These aren't specific to the E1. Look for ink made for Epson F1080 or XP600
heads that cures at 395 nm, where the E1's lamp peaks.

{% assign uv = site.data.shop.sections | where: "id", "uv-printer" | first %}
{% include shop-items.html items=uv.items %}

## Refilling the ink

- **It can cost you the warranty.** eufyMake
  [strongly discourages refilling](https://www.eufymake.com/blogs/maintenance-guides/third-party-vs-oem-uv-ink),
  and says damage from third-party ink usually isn't covered. The printhead is
  only covered for three months anyway.
- **Refill before it runs out.** One
  [teardown](https://charliex2.wordpress.com/2026/03/29/eufy-e1-ink-refilling/)
  warns that a cartridge the printer has already marked empty may not come back.
  We found no replacement chips or resetters.
- **Drill it.** iMakeStuff
  [adds a hole](https://www.hackster.io/news/how-to-use-third-party-ink-in-a-eufymake-e1-uv-printer-c55addf8bf38)
  with a threaded insert and a plug, and injects the ink with a syringe.
- **Or don't.** You can also
  [fill it through the valve](https://hackaday.com/2026/03/31/refill-uv-printer-ink-cartridges-like-its-the-late-90s/),
  by holding the spring-loaded valve open.
- **Or change the shell.** A third-party shell comes with a fill port. You move
  your old cartridge's insides and chip into it, so keep your empties.
- **Pull the trapped air out afterwards**, with a fine needle and a syringe.
  [This refill mod](https://makerworld.com/en/models/2722353-eufymake-e1-ink-cartridge-mod-refilling)
  covers it. Skip it and the nozzles can drip.
- **Don't trust the ink level.** It's a software estimate that a refill doesn't
  change. Keep track of what's really in there.
- **Watch the expiry date.** The printer has a setting to use expired ink, but
  old UV ink can clog the printhead.

Try one cartridge before you buy a set of six.

## The cleaning cartridge

It holds 255 ml of cleaning fluid and 125 ml of moisturizing fluid in separate
tanks, and collects waste ink. You can refill and empty it by syringe.

- **Never swap or mix the two fluids.** The teardown above works out which port
  is which. Check yours before you put anything in.
- **Check the price of a new one first.** eufyMake's own was $29.99 in December
  2026. A see-through lid can cost nearly that much, so it only pays off if you
  plan to refill.
- **Stronger isn't better.** eufyMake warns that
  [harsh solvents](https://www.eufymake.com/blogs/maintenance-guides/uv-printer-cleaning-fluid)
  can damage seals and the nozzle coating.

## Cleaning it by hand

eufyMake has a
[monthly routine](https://service.eufymake.com/article-description/Manually-Cleaning-for-UV-Printer-E1)
and a [deeper one](https://service.eufymake.com/article-description/Deep-Manually-Cleaning-for-UV-Printer-E1)
every three months. You need lint-free cloths and swabs, UV cleaning solution,
nitrile gloves, goggles and a silicone scraper, plus anti-rust oil for the
three-monthly one.

- **Keep cleaning solution off the nozzles.**
- **Don't touch the encoder strip.** Knocking it can upset the calibration.
- **Wipe the X rail dry.** Cleaning solution doesn't belong on it.

eufyMake's
[maintenance kit](https://www.swingdesign.com/products/eufymake-e1-uv-printer-maintenance-kit)
has all of that but the goggles. Buying the pieces separately gets you more of
each.

### One owner's homemade kit

An E1 owner on Reddit skips the maker's kit and uses these instead. It's one
person's list, and we haven't tried it, so take it as possible rather than
recommended:

- Super Lube 51004, a synthetic oil with PTFE, for the oil
- CALCA UV/UV DTF cleaning solution, 32 oz
- CALCA 5.9 in foam swabs
- Kimwipes, for the cloths
- 4 mil nitrile gloves
- 60 ml Luer-lock syringes and 14-gauge, 4 in blunt needles, which the maker's
  kit doesn't have
- 3D-printed scrapers

If you copy it:

- **Get the UV cleaner.** CALCA also sells one for water-based DTF ink, in the
  same size. We couldn't find either CALCA or eufyMake saying the UV one is safe
  for the E1.
- **Read the cleaner's safety data sheet first.** Many UV ink cleaners are
  flammable. Keep flames and heat away, close the bottle after each use, put
  used wipes and swabs in a sealed bag, and let everything dry before you
  switch the printer on or cure a print.
- **The oil isn't a known match.** eufyMake's is sold as anti-rust oil, and we
  don't know how the two compare. Use it only where eufyMake's steps call for
  oil, and keep it off the nozzles and the encoder strip.
- **Go easy with printed scrapers.** eufyMake's are silicone. Hard plastic can
  scratch, so keep it away from the nozzles.

## Buy these from eufyMake

- **Ink pads, scrapers and foam pads.** We found no third-party ones. They come
  together in the
  [Print Head Station Replacement Kit](https://www.matterhackers.com/store/l/eufymake-print-head-station-replacement-kit/sk/MXN08GYP).
- **The printhead, unless you like a project.** See below.

## The printhead is an Epson

It's an **Epson F1080**, the head also sold as the XP600, on eufyMake's own
circuit board. [Swing Design](https://www.swingdesign.com/products/eufymake-e1-genuine-replacement-uv-printhead)
says that's eufyMake's own description, and a separate
[teardown](https://charliex2.wordpress.com/2026/03/06/eufy/) came to the same
family of heads.

- **Shop around for the genuine one.** In December 2026 Swing Design had it for
  $399, and [MatterHackers](https://www.matterhackers.com/store/l/eufymake-uv-print-head/sk/MYMG4198)
  for $599.99.
- **It's easy to swap.** Two screws hold the ink tubes down, and then the head
  [pulls out](https://serialhobbyism.com/guide-how-to-replace-eufymake-e1-printhead).
  Follow [eufyMake's steps](https://wiki.eufymake.com/en/Maintenance-Care/printhead-replacement-sop),
  and calibrate again afterwards.
- **A bare F1080 often costs less, but it won't drop in.** It comes without the
  E1's board and housing, so you'd have to move it into your old module. We
  found nobody who has shown that working, and don't know whether the printer
  would accept it.
- **If you try it, use a head that's already dead.** Match the number on your old
  one, and watch for used and refurbished heads sold as new.

Got a worn-out E1 head? [Tell us]({{ '/contribute/' | relative_url }}) what's
printed on it, or what happened when you put another in. We'd love to write this
one up.

## Free things to print

All of these are other people's designs, and we haven't tried them.

- [Cartridge shell with a fill port](https://makerworld.com/en/models/2753178-eufymake-e1-printer-cartridge-shell-with-fill-port)
- [Cartridge refill kit](https://makerworld.com/en/models/2653852-bigsarge207-eufymake-e1-cartridge-refill-kit)
- Vent adapters on
  [MakerWorld](https://makerworld.com/en/models/1932781-eufymake-e1-vent-adapter-for-fume-extraction)
  and [Printables](https://www.printables.com/model/1447253-eufymake-4-vent-adapter)
- [Tumbler rings for the rotary attachment](https://makerworld.com/en/models/2561304),
  in any size you need

## Handling UV ink

- **Keep it off your skin.** Uncured UV ink can cause an allergy that doesn't go
  away. Wear nitrile gloves and eye protection.
- **Open a window**, even with a fresh filter.
- **Never pour ink or used cleaner down the drain.** Take it to your local
  hazardous waste drop-off.

The [Liberated Bread app]({{ '/app/' | relative_url }}) shows your E1's ink
levels and expiry dates, and runs its cleanings.

Found a part that fits, or one that doesn't?
[Tell us]({{ '/contribute/' | relative_url }}) and we'll add it. The
[disclaimer]({{ '/disclaimer/' | relative_url }}) applies here too.
