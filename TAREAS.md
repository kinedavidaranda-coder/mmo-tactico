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

**Sin pantallas de carga, como en BotW (decidido):** el mundo se carga de fondo mientras caminás. La única pantalla de carga es al teletransportarte, y ahí basta con un fundido corto mientras se carga el destino. Para lograrlo:
- **Terreno precalculado:** la altura, los biomas y la ubicación de árboles y objetos se calculan una sola vez y se guardan en un archivo del proyecto (por ejemplo, `res://mundo/imperio_*.res`). Así no se genera nada al arrancar, que hoy tarda unos 5 s. Dejá un script que lo regenere cuando cambien los mapas.
- **Dos niveles de detalle:**
  - una malla gruesa de todo el reino (celdas de 32 m o más), siempre cargada, para que el horizonte, las montañas y la costa se vean desde lejos;
  - chunks detallados alrededor del jugador, que se cargan antes de que llegue.
- **Carga en segundo plano:** los chunks se arman en otro hilo (`WorkerThreadPool`). La escena solo los agrega cuando están listos, y por cuadro se agregan pocos objetos (un presupuesto de 2–3 ms), para que no haya tirones.
- **Carga anticipada:** se prioriza la dirección hacia donde va el jugador. A caballo hay que mirar más lejos, porque se va más rápido.
- **Solo lo cercano está activo:** los monstruos, la flora y la física se activan cerca del jugador. Lo lejano se ve, pero no se procesa.

**Cómo hacerlo por partes (con un commit por parte):**
1. Altura, costa y biomas, con streaming de chunks.
2. Ríos, caminos y puentes.
3. Ciudades y pueblos.
4. Santuarios, torre y mazmorras.
5. Campamentos y franjas.

Después de cada parte, mostrale a David una captura y esperá su OK antes de seguir.
- [x] 1 · [x] 2 · [x] 3 · [x] 4 · [x] 5
  - Parte 1: relieve, costa y biomas del plano horneados en `assets/imperio/mundo.bin` (`herramientas/generar_imperio.gd`); terreno, árboles, flora, vetas y pasto por pedazos alrededor de la cámara; frontera cerrada con carteles; minimapa del reino; Sapientia en su lugar. Arranca en ~2 s (antes ~19 s) y anda ~30 % más fluido en la compu de David. Provisorio hasta las partes 2–5: los caminos, campamentos y lugares viejos siguen alrededor de Lumen (los que caían al mar se sacaron) y la franja de la zona ya sale de `niveles.png` (la 61–75 todavía se muestra como 46–60).
  - Parte 2: ríos y caminos de `rios.png` y `caminos.png` pasados a líneas (`trazados.json`); cauces tallados con el agua a su altura, bajando hasta el mar; caminos de tierra aplanados; 10 puentes donde un camino cruza un río; puertas de Lumen y Sapientia hacia los caminos; carteles en los cruces con distancia a las ciudades; torres, posadas, fogatas y viajeros sobre los caminos nuevos. Ojo: en el plano el camino real corre pegado al río grande al oeste del centro, así que ahí no van puentes (solo donde lo cruza de verdad). Pendiente de "sin pantallas de carga": guardar también la ubicación de árboles y objetos, armar los pedazos en otro hilo y el fundido al teletransportarse.
  - Parte 3: los 7 pueblos de `lugares.json` como aldeas de 4 a 8 casas con el estilo de su región (blanco y teja en la pradera, adobe en el desierto, madera en bosque y montaña), cerco con entradas hacia los caminos, fogata para cocinar y pozo; son zonas seguras y salen en el minimapa. Campamento de la Veta y Puesto del Guardabosques tienen tablón de encargos y mercader (todavía sin función). Muelle del Espejo tiene muelle y barca. Lumen quedó como puerto: sin muralla del lado del mar, con 3 muelles, barcos y faro. El generador deja una copia de los lugares del plano en metros en `assets/imperio/lugares.json` y aplana el terreno de cada pueblo.
  - Parte 4: los 24 santuarios con su nombre y tipo (color de las piedras según el tipo, banderín en los 5 disputables; los 2 ocultos sin haz de luz y fuera del minimapa hasta encontrarlos), viaje rápido a los descubiertos; la Torre del Imperio sobre Robledal se activa en su puerta, marca en el minimapa los santuarios y las mazmorras y queda como punto de viaje; las 4 mazmorras con entrada cerrada y cartel "Próximamente"; ruinas y mirador con cofre; arcos, cofres escondidos (40) y bandadas repartidos por todo el reino. El Santuario de la Guardia del Ocaso quedó a 45 m de las Ruinas del Sol Hundido. Todavía no se guarda qué santuarios descubriste ni si activaste la torre.
  - Parte 5: los 27 campamentos de `lugares.json` con su monstruo y nivel (cada tipo con su grupo: bandidos con arqueros, ogro con orcos, etc.), saqueadores del desierto (tipo nuevo), el Coloso de Ámbar dormido en el Cañadón (gólem gigante, por ahora con la forma del gólem agrandada); franja nueva 61–75 «Alta montaña» en `Data.TIERS` y en el HUD; región (Corazón del Imperio, Frente del Abismo, Frente de los Volcanes) de `zonas.png` debajo del minimapa y con aviso al entrar; las 21 vetas del plano como grupos de 4 en su punto (con vetas nuevas de ámbar, pedernal y oricalco) y las 10 matas de recursos. Hierro, plata, mithril, oricalco y ámbar ya no salen por bioma: solo en sus puntos. La madera de Robledal y del Bosque del Este y los pastizales de lana y cuero todavía no tienen objeto en el juego. Los monstruos a más de 260 m (y tranquilos) no se procesan ni se dibujan.
  - **Pendiente de la tarea 0 ("sin pantallas de carga"):** guardar la ubicación de árboles y objetos, armar los pedazos en otro hilo y el fundido al teletransportarse.

**Actualización del plano (11 de diciembre):** `diseño/imperio/lugares.json` se volvió a exportar del mapa de Azgaar con lo que David decidió después. Usá esta versión. El terreno (biomas, niveles, ríos y caminos) no cambió.
- **Torre:** se movió al pie de las Cumbres, sobre Robledal (zona de nivel ~18), para que un jugador nuevo pueda subirla.
- **Pueblos:** ahora son 7. Los nuevos, **Campamento de la Veta** (Cañadón) y **Puesto del Guardabosques** (Bosque del Este), tienen `punto_de_misiones: true`: son chicos, con tablón de encargos y un mercader.
- **Santuarios:** cada uno tiene `nombre`, `tipo` (tutorial, acertijo, combate, clima, grupal, oculto), `disputable` y `adentro`. Por ahora alcanza con el exterior, el viaje rápido y el nombre en el minimapa. Los interiores (instancias con acertijos de luz) son una tarea aparte. Los ocultos no se ven en el minimapa hasta descubrirlos.
- **Campamentos:** 27. Hay un tipo nuevo, `saqueador` (humanoides del desierto, nivel 40): armalo como el bandido con otro color.
- **Vetas y recursos:** tienen posición fija. Poné ahí los puntos principales (además de los que ya salen por bioma), y los catalizadores (`catalizador_tramo`) solo en sus puntos.
- **Jefe de mundo:** el Coloso de Ámbar (nivel 65–75) en el Cañadón. Por ahora alcanza con un gólem grande dormido.
- **Lugares extra:** 2 ruinas y 1 mirador con cofre.
- **Zonas:** `zonas.png` marca el Corazón del Imperio y los dos frentes. Mostrá el nombre de la zona en el HUD al entrar. La guerra de facciones todavía no existe.
- **Ojo:** el Santuario de la Guardia del Ocaso quedó en el mismo punto que la entrada de las Ruinas del Sol Hundido. Separalos unos 40 m y avisale a David.

## 0b. Multijugador: un mundo compartido (después de la tarea 0, antes de mostrárselo a los hermanos)
David quiere terminar el Imperio y después jugarlo con sus hermanos en un **mundo compartido, no solo cooperativo**: cada uno anda por su lado o en grupo, hay duelos, comercio entre ellos y el mundo guarda lo que pasa. Es un mini-MMO para pocos jugadores (hasta unos 10).

**Arquitectura (decidido):** cliente–servidor con **servidor autoritativo**. El servidor decide el combate, los drops, los monstruos, el inventario y el guardado; los clientes mandan lo que el jugador quiere hacer y muestran el resultado. El mismo programa puede correr en tres modos:
1. **Anfitrión:** una compu es servidor y jugador a la vez (para empezar, en la misma casa o por internet con Tailscale/ZeroTier, sin tocar el router).
2. **Cliente:** se une con la IP del anfitrión.
3. **Servidor dedicado sin pantalla** (`--headless`): para más adelante, en un servidor alquilado, así el mundo queda siempre prendido.

**Qué tiene que sincronizarse:** jugadores (posición, animación, vida, habilidades y sus indicadores de apuntado), monstruos y su IA (la corre el servidor), proyectiles y zonas, árboles, vetas, flora y cofres (el que lo agarra primero se lo lleva), mundo vivo (fuego, agua), oficios y comercio entre jugadores, duelos (con aceptación de los dos), chat y nombres sobre la cabeza.

**Guardado:** lo guarda el servidor, por personaje, no en cada compu. Cada jugador tiene su cuenta simple (nombre y contraseña, guardada con hash) y su personaje.

**Desde ya, mientras se hace la tarea 0:** separá la **simulación** (reglas del juego, combate, IA, inventario) de la **presentación** (nodos 3D, HUD, menú, sonido), para que después la simulación pueda correr en el servidor sin pantalla. Evitá que la lógica del juego dependa de `Input` o de la cámara directamente: que pase por "acciones" del jugador (moverse, apuntar, lanzar habilidad, interactuar).

**Por partes:**
1. Conexión anfitrión/cliente y dos jugadores moviéndose juntos.
2. Combate y monstruos manejados por el servidor.
3. Recursos, cofres e inventario.
4. Duelos, comercio y chat.
5. Cuentas y guardado en el servidor.
6. Exportar el juego para Windows y una guía corta para David de cómo jugar con sus hermanos (Tailscale y página privada en itch.io).

Después de cada parte, una prueba con dos ventanas del juego abiertas en la misma compu, y el OK de David.
- [ ] 1 · [ ] 2 · [ ] 3 · [ ] 4 · [ ] 5 · [ ] 6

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

## 4. Para después de terminar la tarea 0 (pedido de David)
- [ ] Asesino con animaciones propias: probar la Universal Animation Library de Quaternius (CC0, https://quaternius.com/packs/universalanimationlibrary2.html) y armarlo con `herramientas/armar_heroe.gd`, como el Mago.
- [ ] Planear la parte online: mirar godot-tiny-mmo (MIT) como ejemplo de arquitectura de MMO en Godot y Nakama para cuentas, PvP, rankings y chat. Revisar las licencias antes de usar código.
