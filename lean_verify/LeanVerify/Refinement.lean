import LeanVerify.Correctness
namespace LeanVerify
def alain_aspect_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (alain_aspect_aiDisburse alain_aspect_aiInitReserve 7 200).isSome = true := by decide
example : alain_aspect_aiDisburse alain_aspect_aiInitReserve 9 200 = none := by decide
example : alain_aspect_aiDisburse alain_aspect_aiInitReserve 7 600 = none := by decide
end LeanVerify
