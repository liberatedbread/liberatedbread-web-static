---
layout: base
title: Devices
description: Every smart device we have documented and how far along each one is, from step-by-step guides to devices we can only identify.
permalink: /devices/
---

{% include header.html %}

<main id="content" class="flex-1 w-full max-w-5xl mx-auto px-4 py-10">

  <h1 class="font-serif text-3xl md:text-4xl mb-4">Devices</h1>

  <p class="text-bread-khaki/80 max-w-2xl">
    Every device we've documented, and how far we've got with each one. A few have
    step-by-step guides. For most of the rest the protocol is written down but
    nobody here has tried it on the real thing yet.
  </p>

  <p class="text-bread-khaki/80 max-w-2xl mt-4">
    Not sure what you have? <a href="{{ '/app/' | relative_url }}">Get the app</a> and
    scan: it tells you what each device nearby probably is.
  </p>

  <h2 class="font-serif text-2xl mt-10 mb-2">Step-by-step guides</h2>

  <p class="text-bread-khaki/80 max-w-2xl">
    Each guide names the exact hardware and firmware it's for, and says at the top
    whether it has been verified on hardware yet. Plenty haven't, which is normal
    for a new guide.
  </p>

  <div class="grid grid-cols-1 md:grid-cols-2 gap-4 my-6">
    {% for device in site.data.devices.devices %}
      {% include device-card.html device=device %}
    {% endfor %}
  </div>

  <h2 id="all-devices" class="scroll-mt-20 font-serif text-2xl mt-10 mb-2">All devices</h2>

  <p class="text-bread-khaki/80 max-w-2xl">
    This list comes straight from our
    <a href="{{ '/device-specs/' | relative_url }}">protocol specs</a>, so being on it
    means the device is documented, not that it works yet. Each one is marked with
    the stage it's at. What <a href="{{ '/app/#what-to-expect' | relative_url }}">the app</a>
    can do with it varies. <em>Vendor gone</em> means the maker has shut down,
    abandoned the product or stopped supporting it.
  </p>

  {% include device-catalogue.html %}

  <div class="lb-prose">
    <h2 id="add-a-device" class="scroll-mt-20">Want to add a device?</h2>

    <p>
      Read the <a href="{{ '/contribute/' | relative_url }}">contribution guide</a> for
      how to submit a new liberation guide. You do not need to have run it on the
      hardware first — most guides arrive unverified and say so on the page. What
      you do need is to be straight about which of the two it is, and to claim
      verification only when you have genuinely done it.
    </p>

    <p>
      To add a device to the list, or fix what it says about one, send the change to
      <a href="https://github.com/liberatedbread/liberatedbread-protocol-specs" target="_blank" rel="noopener">the protocol specs</a>.
      The list here is built from them.
    </p>

    <h2>Devices that aren't listed</h2>

    <p>
      For devices we haven't documented, the community maintains configurable
      device packs using our YAML specification. These packs are created by community members for hardware they
      own and have permission to work with. Liberated Bread links to these packs but
      does not host or endorse them. <strong>Use common sense — these are for
      hardware you own.</strong>
    </p>

    <hr>

    <p class="text-sm text-bread-khaki/60">
      Every guide states its own verification status at the top of its page. If you find
      one that is wrong or out of date — or if you have run one successfully on real
      hardware and can get it marked verified —
      <a href="https://github.com/liberatedbread/liberatedbread-web-static/issues" target="_blank" rel="noopener">open an issue</a>.
    </p>
  </div>

</main>

{%- comment -%}
  Loaded on this page alone — never from a layout or an include, so it cannot
  leak onto / where the Phase 0 teaser must ship zero JavaScript (§9.6, asserted
  by script/check-phase0.rb). Local file, no CDN (§15.1). `defer` because the script reads the grid it enhances.
{%- endcomment -%}
<script src="{{ '/assets/js/device-filter.js' | relative_url }}" defer></script>

{% include footer.html %}
