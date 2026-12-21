---
layout: research-project
title: PipeT
description: Pipelined Transformer — autoregressive generation with increased parallelism
permalink: /projects/pipet/
paper_key: wang2026pipet
---

## The question

Autoregressive language models generate one token at a time. Can we overlap the work across token positions to use computation more efficiently?

## The approach

PipeT overlaps residual-stream computation across token positions and layers. Mixed-layer attention allows a token position to begin processing before its token arrives, while later processing can continue after the next token has been predicted.

The goal is to increase parallelism while retaining the ability to generate text autoregressively. The results above show a concrete speed–memory–loss tradeoff at 100M parameters.

## My contribution

I proposed the architecture and led implementation, experiments, and scaling analyses across models from 4M to 200M parameters, working with Sriram Sai Ganesh and Jason Eisner.

## Status

Accepted to ICLR 2027 for poster presentation. [Read the paper on OpenReview](https://openreview.net/forum?id=ORnDqWLo1e).

The results shown here describe the reported experimental configuration; they should not be read as universal speedups across hardware and model sizes.
