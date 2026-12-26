---
name: merge3
description: Merge duplicate trading logic documents into grouped specifications for backtesting.
---

## Input

- `/g/data/mqcb261049403/.read3.arbitrage/`
- `/g/data/tv26101718708/.read3.arbitrage/`

## Subagent

Run all extraction and grouping work with subagents according to the current environment:

- if Claude then call the `Agent` tool with `model: "sonnet"`
- if agy then call the `swarm` tool with `add` and `model: "Neon"`, and call `kill` on all workers after integrating their reports

## Merge Criterion

Merge documents whose core entry decision logic can be implemented by a single parameterized backtest script, treating indicator family variants, parameter values, timeframes, exit rules, and optional filters as variations within the same group.

## Workflow

1. List all input files in `LC_ALL=C` full-path order. If the user prompt specifies a count `N`, take the first `N` files (otherwise all files), and skip any file already listed in the existing output file.
2. Dispatch subagents to extract each remaining file's core entry decision logic.
3. Dispatch subagents to merge files satisfying the Merge Criterion (integrating with existing groups in the output file when present) and write one output file containing each group's shared logic, member variations, and source file paths.
