---
layout: page
title: Misc
permalink: /misc/
description: "One of my side quests is becoming a ceramicist. Here are a few things I’ve made."
nav: true
nav_order: 2
images:
  lightbox2: true

# The order here is the order on the page. Each image has -800.jpg and
# -2000.jpg copies in images/ceramics/; keep the HEIC in images/originals/.
ceramics:
  - image: textured-jar
    alt: "Ceramic lidded jar with a white crackled surface and a dark gray lid."
  - image: connected-cups
    alt: "Two connected speckled ceramic cups."
  - image: blue-green-jar
    alt: "Lidded ceramic jar with a glossy blue-green glaze."
  - image: blue-bowl
    alt: "Ceramic bowl with a glossy blue glaze."
  - image: brown-vessel
    alt: "Rounded ceramic vessel with brown and dark horizontal glazing."
  - image: gray-vessel
    alt: "Gray speckled ceramic vessel with a flared rim."
  - image: green-dish
    alt: "Green glazed ceramic dish with irregular, wavy edges."
  - image: leaf-and-flower-dish
    alt: "Green leaf-shaped ceramic dish with an orange flower in the center."

_styles: |
  .post .post-header .post-description {
    font-size: 1rem;
    line-height: 1.5;
  }
  .ceramics-grid {
    display: grid;
    grid-template-columns: minmax(0, 1fr);
    gap: 24px;
    padding-bottom: 3rem;
  }
  .ceramics-grid a,
  .ceramics-grid img {
    display: block;
  }
  .ceramics-grid img {
    width: 100%;
    height: auto;
  }
  @media (min-width: 640px) {
    .ceramics-grid {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }
  .al-lightbox-caption {
    display: none;
  }
---

<div class="ceramics-grid">
  {% for piece in page.ceramics %}
    {% assign image_path = '/images/ceramics/' | append: piece.image %}
    <a href="{{ image_path | append: '-2000.jpg' | relative_url }}" data-lightbox="ceramics">
      <img
        src="{{ image_path | append: '-800.jpg' | relative_url }}"
        srcset="{{ image_path | append: '-800.jpg' | relative_url }} 800w, {{ image_path | append: '-2000.jpg' | relative_url }} 2000w"
        sizes="(min-width: 930px) 438px, (min-width: 640px) calc((100vw - 54px) / 2), calc(100vw - 30px)"
        width="800"
        height="600"
        alt="{{ piece.alt | escape }}"
        loading="{% if forloop.index > 2 %}lazy{% else %}eager{% endif %}"
        decoding="async"
      >
    </a>
  {% endfor %}
</div>
