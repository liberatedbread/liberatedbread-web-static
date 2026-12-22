---
layout: default
title: Shop
description: Dead smart devices going cheap, and the boards and tools that bring them back — curated buying links from Liberated Bread.
heading: Buy dead devices. Seriously.
permalink: /shop/
---

The whole premise of this site is that a "bricked" smart device is usually a
perfectly good computer whose owner gave up on it. That makes the second-hand
market a candy store: gear whose cloud died sells for a fraction of retail,
and the fix is a guide you can read for free. This page collects search links
for the dead devices worth grabbing, plus the boards and tools our guides
reach for.

**Affiliate disclosure:** some links on this page are affiliate links (the
Amazon ones today), meaning Pigs Can Fly Labs LLC earns a small commission if
you buy through them — at no extra cost to you. It helps keep the guides free. We list the kind of
gear the guides actually use, plus supplies for printers and air purifiers that
would rather you bought only the maker's. Prices are whatever the store says
they are, and a plain web search will find you the same things.

{% for section in site.data.shop.sections %}
## {{ section.title }}

{{ section.blurb }}

{% include shop-items.html items=section.items %}
{% endfor %}

## The usual caveats

Second-hand electronics are as-is by nature: expect missing screws, mystery
firmware versions, and the occasional genuinely dead unit in an "untested"
lot. Check listings against the exact model a
[device guide]({{ '/devices/' | relative_url }}) covers before paying a
premium for one. Mains-powered devices deserve respect — every guide that
opens an enclosure starts with a de-energize step, and the
[disclaimer]({{ '/disclaimer/' | relative_url }}) applies here too: this is
for hardware you own, at your own risk.

Got a favourite source for cloud-orphaned hardware, or a board we should
list? [Tell us about it]({{ '/contribute/' | relative_url }}).
