import Lake
open Lake DSL

package teorema_1572_colapso_escalonado_caja where
  leanOptions := #[]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib Teorema1572ColapsoEscalonadoCajaF1442YF where
  roots := #[`Teorema1572ColapsoEscalonadoCajaF1442YF]

lean_lib Teorema1572ColapsoEscalonadoCajaF1442YFVerificado where
  roots := #[`Teorema1572ColapsoEscalonadoCajaF1442YFVerificado]
