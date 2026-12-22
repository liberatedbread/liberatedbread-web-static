---
layout: default
title: Label printer rolls and refills
description: >-
  Labels and paper for Brother QL, NIIMBOT, Fichero and cat thermal printers:
  which rolls fit, which printers check for the maker's own, and where to buy.
heading: Labels and paper for your thermal printer
permalink: /shop/label-printer-supplies/
---

Thermal printers don't use ink, so the rolls are the only thing you keep
buying. Some printers take anyone's. Others check whose roll you put in. This
page covers what fits the label and mini printers the
[app]({{ '/app/' | relative_url }}) knows about.

We haven't tested the products in the list ourselves.

**Affiliate disclosure:** the Amazon links below are affiliate links. If you buy
through them, Pigs Can Fly Labs LLC may earn a small commission at no extra cost
to you.

## Which rolls fit

| Printer | Takes | Other brands' rolls? |
|---|---|---|
| Brother QL-1110NWB | DK rolls, up to about 4 in (103 mm) wide | Yes, on a DK frame |
| NIIMBOT D110, D11, D101 | NIIMBOT D-series rolls | Not officially |
| NIIMBOT B21 | NIIMBOT B-series rolls, 20 to 50 mm wide | Not officially |
| Fichero D11s / AiYin D11 | 14 mm wide labels, usually 14 × 30 mm | Not tested |
| Cat printers (GB01, MX10 and similar) | 57 × 30 mm thermal paper | Yes |

### Brother QL-1110NWB

- **The frame matters as much as the labels.** QL printers recognise a roll by
  [the pattern on its plastic holder](https://thermal-label.github.io/brother-ql/media),
  which presses a set of switches. Many third-party packs come with only one or
  two frames for all the rolls, so keep them and move them to the next roll.
- **A frame belongs to one label size.** Put a different size on it and the
  printer will think the old size is loaded.
- **Part numbers gain a digit outside the US.** DK-1241 (4 × 6 in) is also sold
  as DK-11241, and DK-2205 (62 mm continuous) as DK-22205.
- **It prints black only.** Skip the black-and-red rolls (DK-2251 or DK-22251).
  Those are for the QL-800 series.

### NIIMBOT D110 and B21

- **Every roll has a chip in it.** It
  [tells the printer the label type](https://printers.niim.blue/other/label-types/)
  and keeps count of how many labels are left.
- **NIIMBOT says to use only its own.** The
  [D110 manual](https://m.media-amazon.com/images/I/B1dTV6DvRPL.pdf) says other
  labels won't work and could damage the printer. In practice,
  [results vary](https://labelprintergearhq.com/blog/niimbot-label-makers-guide),
  from a rejected roll to one that prints fine.
- **There is a workaround.** The community wiki describes
  [printing on any thermal roll](https://printers.niim.blue/other/rfig-tags/)
  using the chip from a genuine one, so keep an old roll's chip. It doesn't work
  with NIIMBOT's own app, and may not work on every model. We haven't tried it.
- **D and B rolls aren't interchangeable.** D-series rolls fit the D11, D110 and
  D101. The B21 shares its rolls with the B1 and B3S, and the B21 Pro has its own.

### Fichero D11s / AiYin D11

- **14 × 30 mm is the standard roll.** 14 × 40 and 14 × 50 mm work too, according
  to [Fichero Studio](https://github.com/4rconsultancy/fichero-studio), a free
  browser app for this printer.
- **It prints 12 mm of the 14.** A strip along the bottom edge always stays blank.
- **It isn't the NIIMBOT D11.** The label sizes overlap, but we don't know whether
  one printer's rolls work in the other.

### Cat printers

- **Buy 57 × 30 mm rolls**: 57 mm wide and
  [30 mm across](https://magazine.raspberrypi.com/articles/bluetooth-cat-thermal-printer-review).
  Till rolls are the same width but usually too fat to fit.
- **Sticker rolls come in the same size**, so you can print labels on one too.
- **If yours isn't a common model**, measure the roll it came with first.

## Supplies

{% assign labels = site.data.shop.sections | where: "id", "label-printer" | first %}
{% include shop-items.html items=labels.items %}

## Good to know

- **Thermal prints fade.** Heat and sunlight speed it up. For anything that has
  to last, look for labels sold as long-life or top-coated.
- **"BPA-free" may not mean what you hoped.** Thermal paper needs a developer, and
  BPS, a close relative of BPA, is
  [one of the substitutes](https://www.epa.gov/sites/default/files/2015-09/documents/bpa_es.pdf).
  If you want to avoid both, look for "phenol-free".
- **Blank stripes or faint patches** often mean glue or dust on the printhead.
  Let it cool, then clean it before you blame the labels.

Found a third-party roll that works in one of these, or one that doesn't?
[Tell us]({{ '/contribute/' | relative_url }}) and we'll add it. The
[disclaimer]({{ '/disclaimer/' | relative_url }}) applies here too.
