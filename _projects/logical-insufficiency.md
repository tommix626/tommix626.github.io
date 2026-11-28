---
layout: research-project
title: When LLMs Know They Don’t
description: Probing latent representations for logical insufficiency
permalink: /projects/logical-insufficiency/
paper_key: wang2026logicalinsufficiency
---

<p class="paper-authors">Matt Wang<sup>*</sup>, Prabhav Singh<sup>*</sup>, <strong>Tom Wang</strong><sup>*</sup></p>
<p class="contribution-note">* Equal contribution.</p>

[Read the paper (PDF)]({{ '/assets/papers/when-llms-know-they-dont.pdf' | relative_url }})

## The question

If a question is missing information, can a language model recognize that before trying to answer? We study the gap between what a model’s internal representations reveal and what it says aloud, focusing on mathematical problems with no unique solution from the given information.

## The approach

We train linear probes on frozen language-model representations to detect logical insufficiency, then use the probe’s prediction to prompt the model to identify what is missing and ask for clarification. The experiments cover three mathematical reasoning datasets and four language models; the underlying language models are not fine-tuned.

<figure class="interest-figure">
  <a href="{{ '/assets/img/paper_figures/logical-insufficiency-pipeline.png' | relative_url }}" target="_blank" rel="noopener" aria-label="View the probe-guided clarification pipeline at full size">
    <img src="{{ '/assets/img/paper_figures/logical-insufficiency-pipeline.png' | relative_url }}" alt="The paper’s pipeline contrasts an LLM guessing a missing value with a probe-guided model asking which information is missing before solving the problem." width="1640" height="1080" loading="lazy">
  </a>
  <figcaption>The probe-guided clarification pipeline, from Figure 1 of the <a href="{{ '/assets/papers/when-llms-know-they-dont.pdf' | relative_url }}#page=2">paper</a>. Click to enlarge.</figcaption>
</figure>

## My contribution

{{ site.data.research.wang2026logicalinsufficiency.contribution }}
