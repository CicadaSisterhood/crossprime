import Crossprime.Converse.Conclusion

namespace Crossprime.Converse
open SqrtTwo

#print System
#print Valid
#print System.B
#print System.M
#print ratios
#print op
#print Contracts
#print HypI
#print HypII
#print RationalInput
#print System.X
#print WitnessPlace
#print Value
#print SpecifiedConverse
#print ExistentialConverse
#check primeTwo.ne_bot
#check primeTwo.isPrime.ne_top
#check v_at
#check Function.mem_periodicPts

example : run B [false,true] 0 = B false (B true 0) := rfl
example : system.X (-2) 0 = 0 := by
  rw [System.X,boundaries.1]; rfl
example : system.X (-2) 1 = 0 := by
  rw [System.X,boundaries.2.2.1]; rfl
example : H^[0] startO = startO := rfl
example : H startO ≠ startO := fun h =>
  nonperiodic (Function.mem_periodicPts.mpr ⟨1,by decide,h⟩)

-- Integers
#check repr
#print axioms repr
#check whole
#print axioms whole
#check integral_pair
#print axioms integral_pair
#check integral_coordinates
#print axioms integral_coordinates
#check mem_P
#print axioms mem_P
#check order_P
#print axioms order_P
#check bit_false
#print axioms bit_false
#check quotient_binary
#print axioms quotient_binary
#check parity
#print axioms parity

-- Hydra
#check proper
#print axioms proper
#check transport
#print axioms transport
#check exact_integral
#print axioms exact_integral
#check centered
#print axioms centered
#check valid
#print axioms valid
#check step
#print axioms step
#check start_coord
#print axioms start_coord
#check nonperiodic
#print axioms nonperiodic

-- Two
#check weighted
#print axioms weighted
#check expansion_bound
#print axioms expansion_bound
#check expansion_one
#print axioms expansion_one
#check neutral
#print axioms neutral
#check inverse_escape
#print axioms inverse_escape

-- Three
#check p_three
#print axioms p_three
#check rat_norm
#print axioms rat_norm
#check size_nn
#print axioms size_nn
#check size_add
#print axioms size_add
#check A_ultra
#print axioms A_ultra
#check A_rat
#print axioms A_rat
#check A_three
#print axioms A_three
#check contract
#print axioms contract
#check center_three
#print axioms center_three
#check A_at
#print axioms A_at

-- Binary
#check order
#print axioms order
#check padding
#print axioms padding
#check residue_neg
#print axioms residue_neg
#check ones
#print axioms ones
#check spelling
#print axioms spelling
#check boundaries
#print axioms boundaries
#check eval_width
#print axioms eval_width

-- Norms
#check op_bound
#print axioms op_bound
#check expansion
#print axioms expansion
#check linear_part
#print axioms linear_part
#check iter_bound
#print axioms iter_bound
#check multiplier
#print axioms multiplier
#check word_bound
#print axioms word_bound
#check every_word
#print axioms every_word
#check canonical
#print axioms canonical
#check condition_i
#print axioms condition_i
#check condition_ii
#print axioms condition_ii
#check padded
#print axioms padded
#check padding_changes
#print axioms padding_changes
#check unit_ratios
#print axioms unit_ratios
#check word_hom
#print axioms word_hom

-- Limit
#check tail
#print axioms tail
#check tail_not_integral
#print axioms tail_not_integral
#check truncation
#print axioms truncation
#check error_bound
#print axioms error_bound
#check distance
#print axioms distance
#check full_limit
#print axioms full_limit
#check embed_injective
#print axioms embed_injective
#check odd_start
#print axioms odd_start

-- Conclusion
#check readings
#print axioms readings
#check code
#print axioms code
#check start_value
#print axioms start_value
#check concrete
#print axioms concrete
#check counterexample
#print axioms counterexample
#check not_specified
#print axioms not_specified
#check not_existential
#print axioms not_existential
