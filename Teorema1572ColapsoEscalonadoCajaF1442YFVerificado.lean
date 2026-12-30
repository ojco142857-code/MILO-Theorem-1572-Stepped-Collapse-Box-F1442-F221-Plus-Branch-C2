import Teorema1572ColapsoEscalonadoCajaF1442YF

namespace Teorema1572ColapsoEscalonadoCajaF1442YFVerificado

open CuadradosMagicos3x3.Nivel3.Seccion8_166

/-- Teorema #1572 (`colapso_escalonado_caja_F1442_y_F221_rama_mas_c2_8_166`). -/
theorem teorema_1572_colapso_escalonado :
    (∀ (F nD : ℤ), 0 < F → 0 ≤ nD → F ^ 3 * nD < 3001990640 →
      (300 ≤ F → nD ≤ 111) ∧ (500 ≤ F → nD ≤ 24) ∧ (700 ≤ F → nD ≤ 8) ∧
      (1000 ≤ F → nD ≤ 3) ∧ (1145 ≤ F → nD ≤ 1) ∧ (1443 ≤ F → nD = 0)) ∧
    (∀ (D Gp F H : ℤ), 0 < D → 0 < Gp → 0 < F → F ≤ 221 → Gp < 11 * F →
      D ^ 2 < 1160 * Gp ^ 3 →
      Gp ≤ 2430 ∧ D ≤ 4079795 ∧ (4 * H < 5 * D → H ≤ 5099743)) :=
  colapso_escalonado_caja_F1442_y_F221_rama_mas_c2_8_166

/-- Motor 1: optimidad exacta de los seis peldaños de la escalera fina en `F^3 * nD < 3001990640`. -/
theorem motor1_optimidad_seis_peldanos :
    (300 : ℤ) ^ 3 * 111 < 3001990640 ∧ 3001990640 ≤ (300 : ℤ) ^ 3 * 112 ∧
    (500 : ℤ) ^ 3 * 24 < 3001990640 ∧ 3001990640 ≤ (500 : ℤ) ^ 3 * 25 ∧
    (700 : ℤ) ^ 3 * 8 < 3001990640 ∧ 3001990640 ≤ (700 : ℤ) ^ 3 * 9 ∧
    (1000 : ℤ) ^ 3 * 3 < 3001990640 ∧ 3001990640 ≤ (1000 : ℤ) ^ 3 * 4 ∧
    (1145 : ℤ) ^ 3 * 1 < 3001990640 ∧ 3001990640 ≤ (1145 : ℤ) ^ 3 * 2 ∧
    (1442 : ℤ) ^ 3 * 1 < 3001990640 ∧ 3001990640 ≤ (1443 : ℤ) ^ 3 * 1 := by
  decide

/-- Motor 2: optimidad exacta de la caja residual `F ≤ 221` (`Gp ≤ 2430`, `D ≤ 4079795`, `H ≤ 5099743`). -/
theorem motor2_optimidad_caja_F221 :
    11 * (221 : ℤ) - 1 = 2430 ∧
    (4079795 : ℤ) ^ 2 < 1160 * (2430 : ℤ) ^ 3 ∧
    1160 * (2430 : ℤ) ^ 3 ≤ (4079796 : ℤ) ^ 2 ∧
    4 * (5099743 : ℤ) < 5 * (4079795 : ℤ) ∧
    5 * (4079795 : ℤ) ≤ 4 * (5099744 : ℤ) := by
  decide

/-- Motor 3: corolario de extinción positiva (`nD ≥ 1` en `F^3 * nD < 3001990640` fuerza `F ≤ 1442`). -/
theorem motor3_extincion_F_le_1442 (F nD : ℤ) (hF : 0 < F) (hn : 1 ≤ nD)
    (hlt : F ^ 3 * nD < 3001990640) : F ≤ 1442 := by
  by_contra hgt
  have h1443 : 1443 ≤ F := by omega
  have h0 := (teorema_1572_colapso_escalonado.1 F nD hF (by omega) hlt).2.2.2.2.2 h1443
  omega

/-- Motor 4: testigo de frontera en `F = 1442` con `nD = 1` (`1442^3 = 2998442888 < 3001990640`). -/
theorem motor4_testigo_frontera_1442 :
    (1442 : ℤ) ^ 3 = 2998442888 ∧ (1442 : ℤ) ^ 3 * 1 < 3001990640 ∧
    (1443 : ℤ) ^ 3 = 3004685307 ∧ 3001990640 ≤ (1443 : ℤ) ^ 3 := by
  decide

/-- Teorema Maestro #1572. -/
theorem teorema_maestro_1572 :
    (∀ (F nD : ℤ), 0 < F → 1 ≤ nD → F ^ 3 * nD < 3001990640 → F ≤ 1442) ∧
    (∀ (D Gp F H : ℤ), 0 < D → 0 < Gp → 0 < F → F ≤ 221 → Gp < 11 * F →
      D ^ 2 < 1160 * Gp ^ 3 → Gp ≤ 2430 ∧ D ≤ 4079795 ∧ (4 * H < 5 * D → H ≤ 5099743)) ∧
    ((1442 : ℤ) ^ 3 < 3001990640 ∧ 3001990640 ≤ (1443 : ℤ) ^ 3) :=
  ⟨motor3_extincion_F_le_1442, teorema_1572_colapso_escalonado.2,
   ⟨by decide, motor4_testigo_frontera_1442.2.2.2⟩⟩

#print axioms teorema_1572_colapso_escalonado
#print axioms motor1_optimidad_seis_peldanos
#print axioms motor2_optimidad_caja_F221
#print axioms motor3_extincion_F_le_1442
#print axioms motor4_testigo_frontera_1442
#print axioms teorema_maestro_1572

end Teorema1572ColapsoEscalonadoCajaF1442YFVerificado
