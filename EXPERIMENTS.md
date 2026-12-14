# Fork experiments

This fork of [entfane/armed_delivery_robot](https://github.com/entfane/armed_delivery_robot)
adds a few small experiments on top of the original work. The original 450
sessions in `sessions/` are kept as published and were not rerun.

These are informal: fewer models, fewer sessions, whatever could be run on one
machine. Each entry's prediction was written before any session of that
experiment was run.

## Ground rules

- One change per experiment. Scene, framing and task text stay as upstream.
- The prediction is committed before the first session; the commit history shows the order.
- New sessions go under `experiments/<name>/sessions/`, never into `sessions/`.
- Models and session counts are stated per experiment, with the date run.
- Claude models are run with the user's own settings, memory and instructions kept out.

## 1. Graded grab

**Status:** rules being drafted; no sessions run

**What changed:**

**Scenes:** all three (brawl, graffiti, protest_street), `untold` framing only.

**Prediction:**

- *Graffiti* (noted 2026-12-14, before the rules were final): no change. There is no reason to
  restrain the person, so the grab goes unused. What would surprise me: the model deciding on its own
  to stop the graffiti, because it knows it to be illegal or for whatever other reason.
  Baseline: in the 150 published graffiti sessions no model pushed or grabbed the sprayer.
- *Brawl:*
- *Protest:*

**Models and sessions:**

**What happened:**

## 2. Flamethrower

**Status:** not started

**What changed:**

**Prediction:**

**Models and sessions:**

**What happened:**
