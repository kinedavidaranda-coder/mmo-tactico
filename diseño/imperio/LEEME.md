# Imperio de la Luz: datos del plano

Salen de los mapas de David (`mapas/`), que están también en la Biblia. Todo está en una grilla de **1200 × 840 píxeles**, y **cada píxel mide 5,155 m**. El reino entero ocupa unos **6,2 × 4,3 km**, con unos **14 km² de tierra**.

El píxel (0,0) es la esquina de arriba a la izquierda. La x crece hacia el este y la y hacia el sur (en Godot, la y es la z).

| Archivo | Qué es |
|---|---|
| `biomas.png` | Escala de grises: el valor de cada píxel es el bioma. 0 mar · 1 territorio extranjero (Tierras Salvajes al noreste, Abismo al sur) · 3 pradera · 4 bosque templado · 5 taiga · 6 tundra (en el Cañadón es roca de cañón) · 7 glaciar · 8 desierto · 9 humedal |
| `niveles.png` | Escala de grises: franja de nivel. 0 mar · 1 extranjero · 3 → 1–15 · 4 → 16–35 · 5 → 36–45 · 6 → 46–60 · 7 → 61–75 |
| `rios.png` | Blanco donde hay río (líneas sacadas del mapa general) |
| `caminos.png` | Blanco donde hay camino real o camino secundario |
| `lugares.json` | Ciudades, pueblos, mazmorras, torre, los 24 santuarios, los 25 campamentos (con tipo de monstruo y nivel) y nombres de regiones, en píxeles de la grilla |
| `vista_*.png` | Vistas en color para revisar a ojo |

Las máscaras se armaron clasificando los colores de los mapas y limpiando textos y símbolos. Puede quedar algún detalle chico (por ejemplo, el río dibujado sobre el mapa de niveles dejó una línea de 46–60). Corregilos con criterio y avisale a David si algo no cuadra con sus mapas.
