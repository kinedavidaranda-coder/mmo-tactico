# Tareas para Claude Code

Este archivo es el buzón entre la charla de diseño (en claude.ai, donde está la Biblia) y Claude Code. Cuando termines una tarea, marcala con [x] y anotá debajo, en una línea, qué hiciste. No borres las tareas: David las usa para ver el avance.

## 0. El Imperio de la Luz a escala real (PRIORIDAD)
David diseñó el plano completo del reino. Los datos están en `diseño/imperio/` (leé su `LEEME.md` y mirá los mapas en `diseño/imperio/mapas/`). Hoy el mundo de la demo mide 1 × 1 km y está inventado; hay que reemplazarlo por el Imperio de esos mapas: **6,2 × 4,3 km, unos 14 km² de tierra**.

**Qué tiene que salir del plano:**
- **Forma del reino y costa:** de `biomas.png`. El mar es agua. El territorio extranjero (Tierras Salvajes al noreste, Abismo al sur) queda visible pero bloqueado por ahora, con un cartel de "Frontera".
- **Relieve:** no hay un heightmap, así que generalo a partir de los biomas y las franjas.
  - Mar bajo el agua y costas suaves.
  - Pradera y humedal bajos.
  - Bosque y taiga ondulados.
  - Tundra y roca del Cañadón altas y quebradas.
  - Glaciar lo más alto: la franja 61–75 de `niveles.png` son los picos.
  - Desierto con dunas.
  - Las transiciones tienen que ser suaves (usá un blur de la altura base más ruido).
- **Ríos:** se tallan como cauces (`rios.png`). Donde un camino cruza un río va un puente.
- **Caminos:** se aplanan siguiendo `caminos.png`.
- **Biomas del juego:** tenés que pasar estos 9 biomas a los del juego (`terrain.gd`, flora, vetas, color del suelo, árboles).
  - pradera → pradera
  - bosque templado → bosque
  - taiga → montaña (pinos)
  - tundra → montaña sin árboles (en el Cañadón, cañadón)
  - glaciar → nieve
  - desierto → desierto
  - humedal → playa/humedal (juncos y algas)
- **Ciudades:** Lumen y Sapientia en su lugar del `lugares.json`. Lumen es puerto: queda sobre la costa del Mar Interior.
- **Pueblos:** los 5 pueblos como aldeas chicas, con 4 a 8 casas, cerco y fogata.
- **Mazmorras:** las 4, por ahora como entradas con cartel ("Próximamente").
- **Torre del Imperio:** en su lugar del JSON (todavía está en revisión).
- **Santuarios:** los 24 con viaje rápido.
- **Campamentos:** los 25, con tipo de monstruo y nivel tal cual el JSON. Sacá el `CAMP_PLAN` viejo.
- **Franjas de nivel:** el nombre de zona y el nivel que se ven abajo del minimapa salen de `niveles.png`, y el bioma de `biomas.png`. Hay una franja nueva, **61–75 alta montaña**: agregala a `Data.TIERS`. Ahí van espectros, gólems y trolls de nivel alto, como dice el JSON.

**Rendimiento (importante, la compu de David tiene gráficos integrados):** 6,2 × 4,3 km no se puede cargar entero como hoy.
- Usá una resolución de 4 m y chunks que se crean y destruyen alrededor del jugador (radio de unos 400–500 m).
- Usá LOD o menos detalle en los chunks lejanos.
- Que el pasto, la flora y los árboles vivan por chunk, con `visibility_range`.
- El arranque no puede tardar más que hoy: generá la altura de a pedazos o guardala en caché en `user://`.
- Si te parece mejor usar el plugin Terrain3D, proponéselo a David antes de instalarlo.

**Cómo hacerlo por partes (con un commit por parte):**
1. Altura, costa y biomas, con streaming de chunks.
2. Ríos, caminos y puentes.
3. Ciudades y pueblos.
4. Santuarios, torre y mazmorras.
5. Campamentos y franjas.

Después de cada parte, mostrale a David una captura y esperá su OK antes de seguir.
- [x] 1 · [ ] 2 · [ ] 3 · [ ] 4 · [ ] 5
  - Parte 1: relieve, costa y biomas del plano horneados en `assets/imperio/mundo.bin` (`herramientas/generar_imperio.gd`); terreno, árboles, flora, vetas y pasto por pedazos alrededor de la cámara; frontera cerrada con carteles; minimapa del reino; Sapientia en su lugar. Arranca en ~2 s (antes ~19 s) y anda ~30 % más fluido en la compu de David. Provisorio hasta las partes 2–5: los caminos, campamentos y lugares viejos siguen alrededor de Lumen (los que caían al mar se sacaron) y la franja de la zona ya sale de `niveles.png` (la 61–75 todavía se muestra como 46–60).

## 1. Clima y aclimatación (decidido)
> **Actualización (mapa del mundo):** cada facción tiene un efecto para los extranjeros: Imperio → frío; Tierras Salvajes → veneno y calor; Reinos de Oriente → aumento del enfriamiento de habilidades; Arenas y Mares → lentitud y calor; Abismo → oscuridad. La demo solo tiene el territorio del Imperio y el jugador es local, así que alcanza con lo de abajo (frío en la nieve; el calor del desierto queda igual). Dejá el sistema preparado para sumar los otros efectos (un diccionario de efectos por facción), sin programarlos todavía.
Reglas:
- **Zonas de clima.** Usá los biomas de `terrain.gd`: **frío** en Cumbres nevadas y Montañas del norte, **calor** en el Desierto de Arena Blanca (de día, cuando haya ciclo de día; mientras tanto, siempre). Cada zona es **dura** o **extrema**: extremas son las cumbres altas (por ejemplo, altura > 45 en la nieve) y el centro del desierto (x < -420).
- **Sin protección,** el clima molesta pero no bloquea:
  - frío: perdés 1% de vida cada 2 s;
  - calor: −15% de velocidad y 0,5% de vida cada 2 s.
  - En zona extrema es el doble.
- **Protección** (nivel 1 cada una, se suman):
  - **Plato del Cocinero:** "picante" protege del frío (lleva Pimiento ardiente) y "fresco" protege del calor (lleva Menta glacial). Hoy existe el efecto "picante" (+ataque). Agregá el efecto de resistencia al frío al picante, y un efecto nuevo "fresco" para la menta (hoy la menta da "vigor"; pasale el vigor a otro ingrediente, por ejemplo la Grasa de troll).
  - **Gema o piedra de PvE con resistencia** (agregala en `herramientas/catalogo.py`; por ejemplo "Piedra de abrigo" = Ámbar + Sal de roca, y "Piedra de frescura" = Cristal de hielo + Sal de roca). Es permanente, pero ocupa una ranura.
  - Una zona dura necesita nivel 1. Una extrema necesita nivel 2 (gema + plato).
- **Aclimatados:** el jugador del Imperio de la Luz (la única facción de la demo) no sufre el clima de las zonas **duras** de su territorio. En las **extremas** tiene ventaja pero no total: sufre como si estuviera en una zona dura (le alcanza con nivel 1). Dejalo preparado para cuando haya territorio de otras facciones (por ejemplo, `es_local(x, z)`).
- **Mostrarlo en el HUD:** un ícono de frío o calor con el estado (protegido, aclimatado o sufriendo), y un aviso al entrar a una zona extrema.
- [ ] Hecho

## 2. Engarces del Armero (propuesta, todavía sin confirmar)
**Esperá el OK de David antes de programarlo.** Idea: cada pieza tiene un nivel de engarce del 1 al 6, y una gema de nivel N solo entra en una pieza con engarce ≥ N. El Armero forja los engarces con catalizadores del tramo (pedernal, hierro, plata, mithril…). Las apariencias se ponen encima, sin tocar el engarce.
- [ ] Esperando OK

## 3. Pendientes que ya estaban
- [ ] Pasivas de las gemas: empezar por las fáciles (Sello del cazador, Martillo del minero, Diente del gourmet, Corazón de roble, Coraza de espinas, Tomo del eco).
- [ ] Subir gemas de nivel con catalizadores (pestaña Oficio → Joyero).
- [ ] Pestañas Objetos clave y Apariencias en el menú.
- [ ] Ciclo de día y noche (de noche los campamentos duermen más; los espectros solo salen de noche).
