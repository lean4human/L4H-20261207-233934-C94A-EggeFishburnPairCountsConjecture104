-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Combinatorics.Fishburn.FishburnTenFour

open D5.S3.Combinatorics
open D5.S3.Combinatorics.Fishburn

private theorem occurs_eq (pattern p : List ℕ) :
    EggeTenFour.Occurs pattern p = Nonnesting.NonnestingDefs.Occurs pattern p := by
  unfold EggeTenFour.Occurs Nonnesting.NonnestingDefs.Occurs Nonnesting.NonnestingDefs.letters
    ArrowWilfDefs.Contains
  simp

private theorem avoiders_eq (n : ℕ) (patterns : List (List ℕ)) :
    EggeTenFour.avoiders n patterns = FishburnDefs.avoiders n patterns := by
  have fishburn_eq : EggeTenFour.IsFishburn = FishburnDefs.IsFishburn := rfl
  simp only [EggeTenFour.avoiders, FishburnDefs.avoiders, fishburn_eq, occurs_eq]

private theorem target_eq_upstream : wishpool_target_prop = FishburnDefs.claim104 := by
  simp only [wishpool_target_prop, FishburnDefs.claim104, avoiders_eq]

theorem wishpool_solution : wishpool_target_prop :=
  target_eq_upstream.mpr FishburnTenFour.result
