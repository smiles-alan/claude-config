---
name: bullfight-card-game
description: Designing a new strategy card game based on Bullfight rules with card-swapping and turn-based mechanics
metadata: 
  node_type: memory
  type: project
  originSessionId: 42f89d9f-d71d-4348-ad25-07326b74383a
---

We are designing a new digital card game based on 斗牛 (Bullfight) rules with added strategy mechanics.

**Why:** User wants to create a more strategic version of Bullfight rather than pure luck-based gameplay.

**Current design decisions (as of 2026-06-01):**
- Platform: Digital game (mobile/PC), PvE first, PvP later
- Genre: Strategy/bidding game with psychological warfare
- Core innovation: Card-swapping (换牌) as the primary action
- Turn structure: Both players take turns, fixed number of rounds, then showdown
- Key mechanic: Limited information leakage — opponent sees how many cards you swapped and the suits of discarded cards, but not their rank/suit or what you drew
- Win condition: Higher Bull number wins, same = draw, no-bull = Bull-zero
- Future extensibility: room for skills/abilities later

**How to apply:** Continue from this point in future sessions — pick up with Section Two of the design (likely player progression / PvE opponent design).
