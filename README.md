# Teorema #1572 de MILO (`colapso_escalonado_caja_F1442_y_F221_rama_mas_c2_8_166`)

**Autor / Author:** Guillermo Antonio Rojas Avilés — MILO, Honda, Tolima, Colombia (`https://cuadradosmagicos3x3.com/`)
**Fecha / Date:** 30 de diciembre de 2026 (December 30, 2026)
**Origen / Source:** `FORMAL_N3/CajasResiduales_C2_8_166.lean` (L154–L195, Sección 8.166)

## Español

El Teorema #1572 de MILO establece incondicionalmente dos cierres cuantitativos óptimos en la rama positiva de $c = 2$ (Sección 8.166 de $N_3$):

1. **Escalera fina en $F^3 n_D < 3\,001\,990\,640$:** para todo $F > 0, n_D \ge 0$, se cumplen los seis peldaños exactos $F \ge 300 \Rightarrow n_D \le 111$, $F \ge 500 \Rightarrow n_D \le 24$, $F \ge 700 \Rightarrow n_D \le 8$, $F \ge 1000 \Rightarrow n_D \le 3$, $F \ge 1145 \Rightarrow n_D \le 1$ y $F \ge 1443 \Rightarrow n_D = 0$.
2. **Caja residual $F \le 221$:** bajo $G' < 11F$ y $D^2 < 1160 G'^3$, se cumplen $G' \le 2430$, $D \le 4\,079\,795$ y ($4H < 5D \Rightarrow H \le 5\,099\,743$).

Cuatro motores estructurales en Lean 4.36.0 + Mathlib certifican la optimidad estricta de los seis peldaños (Motor 1), la nitidez exacta de las tres cotas de la caja $F \le 221$ (Motor 2), el corolario de extinción $n_D \ge 1 \Rightarrow F \le 1442$ (Motor 3) y el testigo de frontera $1442^3 = 2\,998\,442\,648 < 3\,001\,990\,640 \le 3\,004\,685\,307 = 1443^3$ (Motor 4).

## English

MILO Theorem #1572 unconditionally establishes two sharp quantitative bounds in the positive branch of $c = 2$ (Section 8.166 of $N_3$): the six-step staircase collapse for $F^3 n_D < 3{,}001{,}990{,}640$ (culminating in $F \ge 1443 \Rightarrow n_D = 0$) and explicit sharp bounds $G' \le 2430$, $D \le 4{,}079{,}795$, and $H \le 5{,}099{,}743$ for the residual box $F \le 221$. Certified in Lean 4.36.0 + Mathlib (`EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, no `native_decide`) and SymPy.

## Archivos del paquete / Package files (12)

- `Articulo_Cientifico_Teorema_1572.tex` / `.pdf`
- `Demostracion_Completa_Teorema_1572.tex` / `.pdf`
- `Teorema1572ColapsoEscalonadoCajaF1442YF.lean` / `Teorema1572ColapsoEscalonadoCajaF1442YFVerificado.lean`
- `README.md`, `VERIFICACION_FINAL_LEAN.txt`, `verificacion_lean_registro.txt`, `lakefile.lean`, `lake-manifest.json`, `lean-toolchain`
