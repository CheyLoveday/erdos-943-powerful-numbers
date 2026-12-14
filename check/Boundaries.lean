import E943.Catalogue

open E943

-- The two columns count positive coordinates and all natural coordinates.
-- The catalogue's convolution agrees with the second count by sumRep_eq_card.
example : (orderedPairs 0).card = 0 ∧ (cataloguePairs 0).card = 1 := by decide
example : (orderedPairs 1).card = 0 ∧ (cataloguePairs 1).card = 2 := by decide
example : (orderedPairs 2).card = 1 ∧ (cataloguePairs 2).card = 1 := by decide
example : (orderedPairs 5).card = 2 ∧ (cataloguePairs 5).card = 2 := by decide
example : (orderedPairs 8).card = 1 ∧ (cataloguePairs 8).card = 3 := by decide
example : (orderedPairs 9).card = 2 ∧ (cataloguePairs 9).card = 4 := by decide
