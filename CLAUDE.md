# MMO táctico — guía para Claude Code

Proyecto de David Aranda: un MMORPG de acción táctica con skillshots, con héroes al estilo MLBB, la simpleza de Metin2 y un mundo abierto lindo como el de Breath of the Wild. Esta carpeta es la **demo jugable en Godot**. El diseño completo vive en la **Biblia** (un doc en claude.ai: https://claude.ai/artifact/9RDbX5DwEHUDEcz3mrVZs6). Desde Claude Code no se puede editar: si una decisión de diseño cambia, avisale a David para que la anote ahí. Hay una **copia de solo lectura en `diseño/BIBLIA.md`** para consultar el contexto (clases, oficios, clima, santuarios); puede estar unos días atrasada.

## Cómo trabajar con David
- **Mirá `TAREAS.md` al empezar.** Es el buzón con lo que se decidió en la charla de diseño y hay que programar. Marcá lo que termines.
- Hablale en **español rioplatense/paraguayo**, directo y sin vueltas. Él no programa: explicale qué cambió en el juego, no el código.
- **Antes de pisar archivos que él pudo haber tocado** (escenas, assets, cosas que edita en Godot), revisá `git status` y `git diff`. Si hay cambios suyos sin commitear, preguntale antes.
- **Borrá los archivos de prueba** que crees (scripts de test, capturas, guardados de prueba) antes de terminar.
- **Antes de cambiar datos reales** (su guardado `user://progreso.json`, cosas publicadas, el repo remoto) mostrale qué vas a cambiar y esperá su OK.
- Nunca escribas sus contraseñas ni toques la configuración de red. El inicio de sesión lo hace él.
- Hacé commits chicos con mensaje en español. Hacé push solo si él lo pide o ya lo tiene pedido para esa tarea.

## Cómo correr y probar
- Godot **4.7 estándar (GDScript)**, renderer **Compatibility**. Escena principal: `main.tscn` (un Node3D con `scripts/main.gd`).
- El ejecutable de Godot está en la máquina de David. Si no lo encontrás en el PATH, preguntale dónde está (por ejemplo `C:\...\Godot_v4.7-stable_win64.exe`).
- Revisar errores de sintaxis sin abrir el juego:
  `godot --headless --path . --check-only --script scripts/main.gd` (y lo mismo con `menu.gd`, `data.gd`, `terrain.gd`)
- Pruebas automáticas: un script `extends SceneTree` que instancie `main.tscn`, llame a `choose("tanque", "escudo")` y ejercite funciones. Correrlo con `godot --path . -s prueba.gd`. Borralo al terminar.
- El arranque tarda unos 2 s: el terreno ya viene horneado en `assets/imperio/mundo.bin`.
- Si cambian los mapas de `diseño/imperio/` o las reglas de relieve, regenerá el terreno (unos 20 s):
  `godot --headless --path . -s herramientas/generar_imperio.gd` (con `-- --vista C:/ruta/vista.png` guarda una imagen de control). Commiteá el `mundo.bin` nuevo.
- `diseño/` tiene un `.gdignore`: Godot no importa esos mapas al juego (el generador los lee directo del disco).
- `.godot/` está en `.gitignore`. Los archivos `*.gd.uid` **sí** van al repo: no los borres.
- En la compu de David no hay `git` en el PATH: usá el de GitHub Desktop (`%LOCALAPPDATA%\GitHubDesktop\app-*\resources\app\git\cmd\git.exe`). Tampoco hay Python: las herramientas nuevas van como scripts de Godot.
- Para probar sin pisar el guardado de David, copiá el proyecto a una carpeta temporal y cambiale `config/name` en `project.godot` (así `user://` es otra carpeta).

## Estructura
- `scripts/main.gd` (~5200 líneas): todo el juego. Mundo, ciudades, vegetación, vetas, flora, monstruos e IA, combate, héroe, HUD, minimapa, oficios y guardado. Usa clases internas: `Player`, `Mob`, `Proj`, `Blast`, `Fx`, `Zone`, `FloatText`, `Cell`, `TreeObj`, `Puddle`.
  - **Contenido por pedazos** (sección "CONTENIDO POR PEDAZOS"): árboles, rocas, flora, vetas, cactus/palmeras/juncos y carteles de frontera se generan por pedazos de 128 m la primera vez que la cámara se acerca (`gen_content`, semilla por pedazo) y se dibujan solo cerca (`show_content`/`hide_content`). El estado (talado, roto, juntado) vive en los datos del pedazo, no en los nodos: para cambiar cómo se ve algo usá `tree_refresh`/`flora_refresh`, y `o.node` de una veta puede ser `null`. El pasto bajo va en cuadros de 64 m (`build_cover`). Todo lo maneja `stream_world(x, z, force)`, que se llama cada cuadro con la cámara y con `force = true` al aparecer o viajar.
- `scripts/terrain.gd`: el Imperio de la Luz a escala real (6,2 × 4,3 km, celdas de 4 m). Lee `assets/imperio/mundo.bin` (altura, color, bioma y franja por celda). **Lumen está en (0, 0)**; un píxel del plano (px, py) es `((px − 979) × 5,1546, (py − 474,2) × 5,1546)` en metros. Malla por pedazos de 128 m con tres niveles de detalle hasta 620 m y un relieve grueso de todo el reino para el horizonte (`stream`). Consultas: `height`, `ground`, `slope`, `braw` (bioma del plano), `biome_at` (bioma del juego), `biome_name`, `zone_tier`, `is_foreign`, `tree_density`. Caminos, ríos y puentes del plano: `road_dist`/`river_dist` (horneadas cada 4 m), `water_at` (altura del agua de un río o del mar; `ground` y `H` la tienen en cuenta), `ROADS`, `JUNCTIONS` y `BRIDGES` (de `assets/imperio/trazados.json`) y `road_exits` (por dónde los caminos cruzan una muralla). Cada pedazo trae su agua de río (`river_water`).
- Pueblos (sección "pueblos y puertos" de `main.gd`): se leen de `assets/imperio/lugares.json` (`load_towns`). `in_city` incluye ciudades y pueblos (zonas seguras); `in_big_city` es solo Lumen y Sapientia (forja, puntos de inicio). `build_harbor` arma muelles caminables (van en `bridges`), barcos y faro hacia el mar.
- Santuarios, torre, mazmorras y lugares extra (sección "santuarios, torre, mazmorras" de `main.gd`, `build_landmarks`): salen de `lugares.json`. Cada santuario guarda `found` (descubierto), `known` (marcado por la torre), `hidden` (oculto) y `disputable`; `tower` y `dungeons` tienen su estado. El interior de los santuarios y las mazmorras todavía no existe.
- `herramientas/generar_imperio.gd`: genera `mundo.bin`, `trazados.json` y `lugares.json` (los lugares del plano con "x" y "z" en metros) a partir de `diseño/imperio/` (biomas → relieve suavizado, costa, mesetas del Cañadón, dunas, picos de la franja 61–75, mesetas planas de las ciudades, cauces de los ríos con el agua bajando hacia el mar, caminos aplanados, puentes y colores). `herramientas/trazados.gd` convierte los dibujos de ríos y caminos en líneas (une los trazos punteados, afina, recorre y simplifica).
- `scripts/data.gd`: datos puros. Facciones, tipos de arma, clases con sus kits, bestiario (`MOBDEF` con `temper` y `ai`), franjas de nivel, vetas (`ORES`), flora, oficios, ingredientes, recetas, piezas de equipo y stats de piedras.
  - El bloque entre `# >>> CATÁLOGO DE GEMAS` y `# <<< CATÁLOGO DE GEMAS` **se genera**: editá `herramientas/catalogo.py` y corré `python herramientas/catalogo.py`. El script también deja `herramientas/gemas.md` con las tablas para la Biblia; borralo después de pasárselo a David.
- `scripts/menu.gd`: el menú estilo BotW (tecla I/Tab). Pestañas Armas, Equipo, Gemas, Oficio, Materiales y Comida, con el héroe en un SubViewport.
- `shaders/`: terreno (color de vértice + ruido) y agua.
- `assets/heroes/tanque.glb`: héroe hecho con Rodin, rig y animaciones de Mixamo (idle, run, strafe, attack, skill, death).
- `assets/heroes/mago.glb`: Mago (Rodin + Mixamo) con idle, run, attack, skill, ult y dos muertes (death, death_b; el juego elige una al azar). Lleva el Libro de tormentas y una esfera de rayo (`attach_book`). Las otras clases todavía usan una cápsula.
- `herramientas/armar_heroe.gd`: junta los FBX de Mixamo de un héroe (uno por animación, "With Skin") en `assets/heroes/<clase>.glb`, deja en el lugar las animaciones que se repiten y aliviana la malla a ~40 000 triángulos. Uso: `godot --headless --path . -s herramientas/armar_heroe.gd -- mago idle="C:/…/Idle.fbx" run=… attack=… skill=… ult=… death=… death_b=…`. Las armas en las manos dependen del tipo de arma (`build_hero`: espada y escudo, o libro).

## Convenciones y trampas conocidas
- **El juego va a ser multijugador con servidor autoritativo** (ver tarea 0b). Todo código nuevo separa simulación (reglas, combate, IA, inventario) de presentación (nodos 3D, HUD, sonido), y la lógica recibe "acciones" del jugador en vez de leer `Input` directamente.
- **Todo se arma desde código** (mundo, UI, personajes), no en escenas del editor. Los textos van en español.
- GDScript: `:=` falla al inferir el tipo con expresiones Variant (valores de diccionarios, `max()`, elementos de arrays sin tipo). Usá tipos explícitos (`var x: float = ...`) o `maxf`/`maxi`.
- La altura del suelo siempre sale de `H(x, z)`: tiene en cuenta el agua y los puentes. Todo lo que se posiciona en el mundo se suma sobre `H`.
- Colisiones: cajas orientadas en una grilla de 16 m (`add_collider`, `solid_box`, `blocked`). Los dashes atraviesan muros (`dash_end`). Para "borrar" un collider se le pone `off = true`.
- Muchos objetos repetidos (árboles, pasto, flora, postes de cercos) usan MultiMesh con `visibility_range_end`. La compu de David es una Lenovo X1 Yoga (gráficos integrados): cuidá el rendimiento.
- El esqueleto de Mixamo viene en centímetros (escala 0,013): las armas en los huesos compensan la escala.
- Guardado: `user://progreso.json` (maestría, rangos, inventario, oficios, cuenta GM).

## Qué hay hecho en la demo (resumen)
- **Mundo:** el Imperio de la Luz del plano de David (6,2 × 4,3 km, con costa y mar; Tierras Salvajes y Abismo visibles pero cerrados, con carteles de "Frontera"). Dos ciudades de inicio, **Lumen** (Tanque, Luchador, Soporte; en la costa) y **Sapientia** (Mago, Tirador, Asesino). Biomas del plano: pradera, bosque templado, taiga, tundra, Cañadón, glaciar, desierto y humedal. Pasto alto para esconderse. Árboles que se talan y vuelven a crecer.
- **Lugares:** santuarios con viaje rápido desde el minimapa, cofres (los de campamento se abren al vaciarlo), posadas, puente, carteles, arcos, pájaros y viajeros.
- **Monstruos:** cuatro franjas de nivel (animales, humanoides, orcos y goblins, cumbres) con comportamiento estilo BotW: sospecha "?", sigilo, campamentos que duermen y dan la alarma, manadas, huida, gólem dormido, espectro, troll que regenera.
- **Combate:** apuntado estilo MLBB (mantener la tecla y soltar), maestría por estilo con 21 puntos (H1 8, H2 6, H3 4, definitiva 3) y aceites elementales.
- **Recursos:** vetas de mineral por bioma (golpes pesados y explosiones rompen el doble, la magia la mitad) y flora recolectable.
- **Gemas:** 16 piedras básicas y 51 gemas. Se engarzan en 6 piezas (cabeza, torso, manos, piernas, pies y accesorio); los pies solo llevan Movimiento; la pieza es solo apariencia.
- **Oficios:** Cocinero (cocina estilo BotW en fogatas), Alquimista (tallar piedras, destilar aceites y frascos), Joyero (combinar gemas, lupa que muestra vetas), Armero (forjar apariencias en la forja de una ciudad), Criador (domar caballos y montar con H) y Constructor (fogatas y empalizadas). Una cuenta normal elige un oficio; la cuenta GM, que es la de David, tiene todos.

## Pendientes conocidos
- Pasivas de las gemas (hoy solo suman stats), subir gemas de nivel con catalizadores, teñido del Armero.
- Pestañas Objetos clave y Apariencias en el menú.
- Ciclo de día y noche, torres de facción que revelan el mapa, más héroes con modelo, efectos visuales de habilidades.
- Decisiones abiertas de David: si el Alquimista talla y el Joyero combina (así está hecho ahora), y cómo se cambia de oficio en una cuenta normal.
