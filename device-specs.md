---
layout: default
title: Device Specs
description: Machine-readable protocol specifications for liberated IoT devices — BLE, WiFi and hub-attached, served as YAML and JSON.
permalink: /device-specs/
---

{%- comment -%}
  This file lives at the repository ROOT, not inside device-specs/, on purpose.

  device-specs/ is a git subtree of liberatedbread-protocol-specs. Every path
  under that prefix is replaced wholesale by `script/update-subtree`, so a page
  committed inside it would either be clobbered by the next pull or turn every
  pull into a merge conflict. A root-level file with `permalink: /device-specs/`
  serves the same URL and is untouched by subtree operations.

  It also has to exist. Upstream's README used to be rendered here by
  jekyll-readme-index; _config.yml now turns that plugin off (see the comment
  there for why), which would otherwise leave /device-specs/ a 404 while the
  spec files underneath it stayed live.

  The listing is driven by _data/device_specs.json, which
  script/sync-device-specs.rb generates from the subtree's own index.json. CI
  fails if that copy is stale or names a file that is not there.
{%- endcomment -%}

Machine-readable protocol specifications for the devices we document — Bluetooth
LE, WiFi and hub-attached. Each spec describes one device's protocol in a single
YAML file: its services and characteristics, the command encodings, and what
each value means.

These are published for anyone building against the hardware, and they are
consumed directly by tooling rather than read as prose. They are **not**
liberation guides — for those, see [the device catalogue]({{ '/devices/' | relative_url }}).

Use them with caution, and **not at all for anything safety-critical**. Most are
worked out from the outside and have not been run against hardware by us; a spec
can decode a value wrong. Build a glucose chart from one if you like, never an
insulin dose. Specs for medical and other safety-relevant hardware carry a
`safety_advisory` that says so where a client will show it.
See [the disclaimer]({{ '/disclaimer/#safety-and-device-control' | relative_url }}).

## Schema and index

| File | What it is |
| --- | --- |
| [`schema.json`]({{ '/device-specs/schema.json' | relative_url }}) | JSON Schema every spec below validates against |
| [`index.json`]({{ '/device-specs/index.json' | relative_url }}) | Generated manifest of all specs — the machine entry point |
| [`examples/example-bulb.yaml`]({{ '/device-specs/examples/example-bulb.yaml' | relative_url }}) | Minimal annotated example to write a new spec from |

## Device specifications

{% assign specs = site.data.device_specs -%}
{% assign verified = specs | where: "verified", true -%}
{% assign groups = specs | group_by: "category" | sort: "name" -%}

{{ specs | size }} device specifications. **{{ verified | size }}** are marked
*checked on hardware*: we have run at least one documented flow on a real
device, which is not the same as having tested all of it. Treat the rest as
unverified. *Vendor gone* means the maker has shut down, abandoned the product
or stopped supporting it.

<p>
{%- for group in groups -%}
<a href="#specs-{{ group.name | slugify }}">{{ group.name | replace: "_", " " | capitalize | replace: "Tv", "TV" }}</a>&nbsp;({{ group.size }}){% unless forloop.last %} · {% endunless %}
{%- endfor -%}
</p>

{% for group in groups %}
<h3 id="specs-{{ group.name | slugify }}">{{ group.name | replace: "_", " " | capitalize | replace: "Tv", "TV" }}</h3>
<ul>
{%- for spec in group.items %}
  <li><a href="{{ spec.path | relative_url }}">{{ spec.name | escape }}</a> <small>{{ spec.protocol | replace: "bluetooth_classic", "Bluetooth Classic" | replace: "ble", "Bluetooth LE" | replace: "wifi", "Wi-Fi" | replace: "lan", "LAN" | replace: "uart", "UART" | replace: "obd2", "OBD-II" | replace: "can", "CAN" | replace: "zigbee", "Zigbee" | replace: "zwave", "Z-Wave" }}{% if spec.verified %} · checked on hardware{% endif %}{% unless spec.vendor == "active" %} · vendor gone{% endunless %}</small></li>
{%- endfor %}
</ul>
{% endfor %}

## Where these come from

The specs are maintained in
[liberatedbread-protocol-specs](https://github.com/liberatedbread/liberatedbread-protocol-specs)
and vendored into this site so they are served from a stable URL under
`liberatedbread.com`. That repository is the place to file corrections or
propose a new device — a change made here would be overwritten by the next
sync.

The prose version of each protocol, with setup and reset steps, is in the
[protocol documentation](https://liberatedbread.github.io/liberatedbread-protocol-specs/devices/).
Two guides there cover the whole catalogue:
[keeping devices alive](https://liberatedbread.github.io/liberatedbread-protocol-specs/keeping-devices-alive/)
lists the realistic local path for each device family, and
[blocking vendor updates](https://liberatedbread.github.io/liberatedbread-protocol-specs/blocking-vendor-updates/)
has ready-made DNS blocklists to go with our [firewall guide]({{ '/firewall/' | relative_url }}).

The specs are written under the project's
[clean-room rules](https://github.com/liberatedbread/liberatedbread-protocol-specs/blob/main/docs/CLEANROOM_RULES.md).
The facts come from published documentation, other open-source projects,
captures of real traffic, and analysis of vendor apps. We publish the protocol
facts and never the vendor's code, artwork or internal names.
