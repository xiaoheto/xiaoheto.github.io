---
layout: default
permalink: /cv/
title: CV
nav: true
nav_order: 5
cv_pdf: /assets/pdf/cv.pdf
cv_format: rendercv # options: rendercv, jsonresume
description: Zining He's academic CV, including research and industry experience in AI systems, LLMs, and multimodal large models.
toc:
  sidebar: left
---

{% if site.plugins contains 'al_folio_cv' and site.al_folio.features.cv.enabled != false %}

<link rel="stylesheet" href="{{ '/assets/css/al-folio-cv.css' | relative_url | bust_file_cache }}">
<style>
  .cv {
    --cv-section: #145ba6;
    --cv-heading: #102f52;
  }
  html[data-theme="dark"] .cv {
    --cv-section: #8ec5ff;
    --cv-heading: #d3e7ff;
  }
  .cv .card .card-title {
    color: var(--cv-section);
    font-weight: 700;
    padding-bottom: 0.4rem;
    border-bottom: 1px solid var(--global-divider-color);
  }
  .cv .card h6.title, .cv .card h6.title a {
    color: var(--cv-heading);
    font-size: 1.1rem;
    font-weight: 700;
  }
</style>

{% al_folio_cv_render %}
{% else %}
[Download CV (PDF)]({{ page.cv_pdf | relative_url }})
{% endif %}
