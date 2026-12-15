/-
Copyright 2025 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
/-
Source:
https://github.com/google-deepmind/formal-conjectures/blob/9bc65daced6ad17f08f3fada894af359ce75c38b/FormalConjecturesForMathlib/Combinatorics/SimpleGraph/SizeRamsey.lean
License: Apache-2.0. A copy accompanies the topic at its root LICENSE.
Changed for topic 3368: retain only the definition, use the topic's Mathlib
and place the definition under SF561. The binders and body are unchanged.
-/
import Mathlib

namespace SF561

open SimpleGraph

/--
The size Ramsey number `r̂(G, H)` is the minimum number of edges in a graph `F`
such that any 2-coloring of `F`'s edges contains a copy of `G` in one color or `H` in the other.

A 2-coloring is represented by a subgraph `R ≤ F` (the "red" edges); the "blue" edges are `F \ R`.
-/
noncomputable def sizeRamsey {α β : Type*} [Fintype α] [Fintype β]
    (G : SimpleGraph α) (H : SimpleGraph β) : ℕ :=
  sInf { m | ∃ (n : ℕ) (F : SimpleGraph (Fin n)),
    F.edgeSet.ncard = m ∧
    ∀ (R : SimpleGraph (Fin n)), R ≤ F →
      G.IsContained R ∨ H.IsContained (F \ R) }

end SF561
