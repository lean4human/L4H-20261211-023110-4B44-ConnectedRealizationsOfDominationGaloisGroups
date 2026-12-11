import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let dominationPolynomial (n : ℕ) (G : SimpleGraph (Fin n)) : Polynomial ℚ :=
    Finset.sum
      (Finset.univ.filter fun S : Finset (Fin n) =>
        ∀ v : Fin n, v ∈ S ∨ ∃ u ∈ S, G.Adj v u)
      (fun S => Polynomial.X ^ S.card)
  exact ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
    ∃ (m : ℕ) (H : SimpleGraph (Fin m)),
      H.Connected ∧
        Nonempty (Polynomial.Gal (dominationPolynomial n G) ≃*
          Polynomial.Gal (dominationPolynomial m H))
