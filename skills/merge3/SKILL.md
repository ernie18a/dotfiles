---
name: merge3
description: Manual invocation only
disable-model-invocation: true
---

Merge documents that share the same underlying logic into one group according to the user need.

## Input

- `/g/data/mqcb261049403/.read3.arbitrage/`
- `/g/data/tv26101718708/.read3.arbitrage/`

## Rules

- Write all output files in English.
- Dispatch subagents with the `Agent` tool using `model: "sonnet"`.
- Dispatched agents write their results to files only and report back one status line.

## Workflow

1. Split the documents into batches, one agent per batch. Mark documents that do not meet the user need as excluded. For each of the rest, fill three fields:
   - `data`: the data the decision relies on, stated as what it measures
   - `edge`: the profit hypothesis, stated down to the market behavior or structural cause
   - `mechanism`: the calculations and condition structure that lead from the data to the decision, described by their mathematical nature, without indicator names or parameter values
2. For each field, give all its values to one agent, which outputs a mapping from each original value to a unified value. Synonymous values map to the same unified value.
3. Apply the mappings with a program. Documents whose three fields are all identical form one group.
4. Give each group to one agent, which reads the original text of its members, splits off members whose underlying logic differs or cannot be confirmed as the same, and writes the shared logic, the differences between members, and the member list.
5. Combine the group results into one document with a program and report its path.

## User Need

- **Target**: single index future or index options (keep strategies using external series/indices to trade it; exclude multi-asset portfolio/ranking or non-entry logic).
- **Comparison scope**: strip timeframes and exit rules (SL/TP/trailing/holding bars/session close/option TP-SL); compare entry and signal-reset logic only, and list optional overlay filters as differences instead of splitting.
- **Do not merge**: strategies with different input data dimensions or distinct external series, different nonlinear/state-machine structures, or different traded leg structures (future vs option buy/sell/butterfly/calendar).
