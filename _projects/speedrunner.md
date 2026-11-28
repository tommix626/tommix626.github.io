---
layout: research-project
title: SpeedRunner
description: Better, Faster, Stronger — programmatic skill learning for efficient agents
permalink: /projects/speedrunner/
paper_key: huang2026speedrunner
---

[Read the preprint on arXiv](https://arxiv.org/abs/2608.11338)

## The question

Agents often spend substantial reasoning effort on routines they have already encountered. Can their experience become executable knowledge that makes later interactions cheaper?

## The approach

SpeedRunner studies programmatic skill learning: agents compile their interaction histories into reusable Python programs. These skills can replace repeated low-level reasoning with a reusable procedure.

The walkthrough above illustrates the idea. Our experiments evaluate both task progress and agent cost, including in the Crafter environment.

## My contribution

I led Crafter development and experiments and analyzed how skill libraries evolve. One focus was separating useful public skills from private helper functions, so a growing library does not overwhelm the agent with implementation details. I also contributed to cross-environment evaluation and manuscript writing.

Zixi Huang, Andrew Wang, and I contributed equally. This work is advised by Daniel Khashabi and Nicholas Andrews.
