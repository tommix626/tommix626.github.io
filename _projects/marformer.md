---
layout: research-project
title: Marformer
description: A Transformer for predicting missing-data distributions
permalink: /projects/marformer/
paper_key: singh2026marformer
---

[Read the preprint on arXiv](https://arxiv.org/abs/2610.12379)

## The question

Many learning problems begin with incomplete observations. Rather than filling every gap with a single guess, can a model efficiently predict distributions over what remains unknown?

## The approach

Marformer predicts conditional marginal distributions in a single forward pass. Relational attention represents the entities and variables involved, allowing predictions to depend on the information already observed.

I focused on human annotation: modeling missing judgments and the relationships among annotators, items, and criteria. The comparison above uses LLM-Rubric and a structured Bayesian Compositional Projection Model (CPM) baseline.

## My contribution

I led the human-annotation study and developed the Bayesian CPM baseline in Stan using Hamiltonian Monte Carlo. I also contributed modeling, implementation, and evaluation. Prabhav Singh, Haojun Shi, and I contributed equally; our author order was determined randomly.

## What comes next

Predictive distributions also raise an information-acquisition question: which missing observation would be most useful to obtain next? Exploring this direction is ongoing work.
