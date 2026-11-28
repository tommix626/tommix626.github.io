---
layout: page
permalink: /research/
title: research
description: Learning mechanisms that make future computation more efficient.
nav: true
nav_order: 1
---

I approach learning as a mathematical modeler: propose a computational mechanism, test it, and examine what changes when that mechanism is introduced, modified, or removed. Three questions connect my work.

## How much computation must be sequential?

**PipeT** studies how overlapping work across tokens and layers can accelerate autoregressive generation. More broadly, I’m interested in what earlier computation can prepare so that later predictions require less sequential work.

[Explore PipeT]({{ '/projects/pipet/' | relative_url }})

## What should a learner observe next?

**Marformer** predicts distributions over missing information from partial observations. In **AnnotationArena**, I’m exploring how these predictions can inform the choice of which annotation to acquire next, taking its cost and expected value into account.

[Explore Marformer]({{ '/projects/marformer/' | relative_url }})

## How can experience become reusable computation?

**SpeedRunner** studies agents that turn interaction histories into executable skills. I’m interested in how such abstractions reduce repeated reasoning, and in what lets an agent keep discovering better strategies as its experience grows.

[Explore SpeedRunner]({{ '/projects/speedrunner/' | relative_url }})

<hr>

## Ongoing explorations

{% for note in site.data.research_notes %}

<h3 id="{{ note.id }}">{{ note.title }}</h3>
<p class="paper-meta">{{ note.collaboration }}</p>
<p>{{ note.description }}</p>
{% if note.todo %}<p class="draft-todo">[TODO: {{ note.todo }}]</p>{% endif %}
{% endfor %}

### Counterfactual world modeling

With Jason Eisner, I’m exploring models that couple factual and counterfactual trajectories through shared exogenous randomness. Initial work uses a Gaussian process to represent this randomness and studies whether paired counterfactual comparisons can support more efficient learning.

These are ongoing research directions; they are not listed as published papers.
