> **Copia de solo lectura de la Biblia, del 11 de diciembre de 2026 (rev 104).** La original está en claude.ai: https://claude.ai/artifact/9RDbX5DwEHUDEcz3mrVZs6. Esta copia se actualiza cuando se sube algo desde la charla de diseño. Si algo de acá choca con `TAREAS.md`, manda `TAREAS.md`; ante una duda, preguntale a David. No la edites: los cambios de diseño se anotan en la original.

# MMORPG — Biblia de referencia: facciones y mecánicas

Nov 1, 2026 · @hablamos en español?

## Para qué sirve

Este documento es el mapa de inspiración: qué facciones y qué mecánicas tiene Mobile Legends: Bang Bang (MLBB), para después convertirlas en facciones, clases y armas propias.

Regla de oro: **las mecánicas se copian, la identidad no.** Una mecánica ("desplazamiento que se reinicia al pegar") no tiene dueño. Los nombres, personajes, diseño visual, facciones y lore de Moonton sí: todo eso se reemplaza por material propio.

El juego objetivo: MMORPG de mundo abierto, 3D en tercera persona, combate con tiros que se pueden fallar. Cada personaje = Facción + Clase + Arma, y esa combinación define su kit como si fuera un héroe de MLBB.

## Tiros que se pueden fallar en 3D tercera persona

Sí funciona, y hay MMOs que lo hacen hace más de diez años. TERA, WildStar y Black Desert Online son los referentes de combate de acción, con ataques que se apuntan como en un MOBA ([Mein-MMO](https://mein-mmo.de/en/umfrage-welches-mmorpg-hat-das-beste-kampfsystem,163878)). En TERA, los tiradores juegan casi como un shooter liviano y hay que anticipar dónde va a estar el rival ([GamesRadar](https://www.gamesradar.com/tera-beginners-guide/3)).

Qué cambia respecto de MLBB:

| Elemento | MLBB (vista desde arriba) | Nuestro juego (tercera persona) |
| --- | --- | --- |
| Apuntado | Arrastrar el botón de la habilidad | Mira fija en el centro de la pantalla; la habilidad sale hacia donde mira la cámara ([Guild Wars 2, Action Camera](https://wiki.guildwars2.com/wiki/Action_camera)) |
| Zonas en el piso | Se ven siempre desde arriba | Marcas en el suelo ("telegrafías") como WildStar, más grandes y contrastadas porque la cámara es baja |
| Ayuda al apuntar | Casi nula | Tecla para ciclar objetivos que solo alinea la mira, sin acertar por vos ([GameSkinny, WildStar](https://www.gameskinny.com/news/interview-with-wildstar-about-aiming/)) |
| Celular | Joystick + botones | Joystick + botones, y el arrastre del botón mueve la mira |

Consecuencia de diseño: en tercera persona cuesta más ver lo que pasa a tu espalda, así que las habilidades de área alrededor tuyo y los avisos sonoros pesan más que en MLBB.

## Facciones y regiones de MLBB

El mundo de MLBB (la Tierra del Amanecer) tiene 10 regiones grandes y unas 23 facciones u órdenes, con 133 héroes a la temporada 42 ([mlbb.tools](https://mlbb.tools/lore), [Joytify](https://www.joytify.com/blog/en-my/moba-mobile-legends-heroes-list/)). El conflicto de fondo es la guerra eterna entre la Luz y el Abismo. Para nuestro juego conviene tomar las **regiones** como modelo de facción: cada una tiene paisaje, cultura y conflicto propios.

| Región MLBB | Temática | Conflicto central | Héroes de referencia |
| --- | --- | --- | --- |
| Imperio Moniyan | Llanuras fértiles, monarquía, Iglesia de la Luz, caballeros | La Iglesia protege el orden pero está corrompida por dentro | Tigreal, Alucard, Natalia, Silvanna, Harith, Fanny, Granger, Benedetta, Lancelot |
| Abismo | Grieta demoníaca, oscuridad | Quiere devorar el mundo de la luz | Alice, Thamuz, Dyrroth, Selena, Vexana, Faramis, Terizla |
| Tierras Yermas | Frente de guerra entre el imperio y el Abismo | Campo de batalla permanente | Grock, Argus, Helcurt, Balmond, Leomord, Pharsa |
| Necrokeep | Reino de no-muertos en el borde imperial | Aliado del Abismo pero no sometido | Vexana, Leomord |
| Riberas de Cadia | Oriente: dragones, artes marciales, ninjas | Cultos de dragones rivales; sectas ninja enfrentadas | Yu Zhong, Zilong, Ling, Wanwan, Baxia, Hayabusa, Hanabi, Hanzo, Kagura |
| Valle del Norte | Hielo, tribus guerreras, mitología marina | Resistió la conquista imperial | Freya, Franco, Bane, Aurora, Atlas, Hilda, Masha |
| Tierras Secas de Agelta | Desierto, nómadas, ruinas antiguas | Historia enterrada que vuelve | Khaleed, Minotaur, Aldous, Esmeralda, Lunox, Khufra |
| Eruditio | Ciudad de sabios y tecnología | Ciencia contra magia; villano tecnológico | Layla, Diggie, Alpha, Beatrix |
| Bosques de Azrya | Elfos, bosque bajo la luna | Corrompido por la oscuridad en la Guerra Eterna; elfos lunares contra elfos oscuros | Estes, Miya, Karina, Selena, Nana |
| Mar de Vonetis | Archipiélago tropical, tribus, puertos | El Abismo empieza a corromper las islas | Badang, Kadita, Kaja, Lapu-Lapu, Minsitthar, Karrie, Uranus |

Fuentes de la tabla: [mlbb.tools – regiones](https://mlbb.tools/lore), [MLBBHub – guía de lore](https://mlbbhub.com/news/mlbb-lore-guide-complete-story-timeline-universe), [Vonetis Sea](https://mlbb.tools/lore/regions/vonetis-sea), [Esportsku – áreas](https://en.esportsku.com/7-areas-in-the-land-of-dawn-in-mobile-legends-ml/). Algunos héroes aparecen en dos regiones según la fuente; Lancelot en Moniyan es de memoria y hay que confirmarlo.

Para traducirlo a nuestro juego, la idea es agrupar estas 10 regiones en **3 a 5 facciones jugables** (por ejemplo: un bloque de la Luz, un bloque del Abismo y uno o dos neutrales), y dejar el resto como zonas del mundo abierto.

## Catálogo de mecánicas

Casi todos los héroes de MLBB se arman combinando 2 o 3 de estas 16 familias de mecánicas. Ese es el truco para que 100 personajes se sientan distintos: misma caja de herramientas, combinaciones diferentes.

| # | Familia | Qué hace | Ejemplos MLBB | Clase natural |
| --- | --- | --- | --- | --- |
| 1 | Desplazamiento que se reinicia | Si el desplazamiento pega, se recarga al instante | Lancelot, Ling | Asesino |
| 2 | Proyectil que se recupera | Lanzás el arma o un objeto y después volvés a él o lo hacés volver | Gusion (dagas), Kagura (paraguas), Aamon | Asesino, Mago |
| 3 | Marcas y remate | Acumulás marcas en el rival y un golpe final las detona | Hayabusa, Gusion | Asesino |
| 4 | Movilidad por terreno | Te movés usando paredes o el escenario | Fanny (cables), Ling (paredes) | Asesino |
| 5 | Dos formas | Cambiás de postura o forma y el kit cambia entero | Selena, Lunox, Roger | Cualquiera |
| 6 | Acumulación permanente | Un golpe que crece con cada enemigo derrotado | Aldous | Luchador |
| 7 | Gancho o agarre | Atrapás a un rival y lo arrastrás | Franco, Kaja | Tanque, Soporte |
| 8 | Atracción en área | Juntás a varios enemigos en un punto para combo grupal | Atlas, Tigreal | Tanque |
| 9 | Invulnerabilidad en combo | Durante ciertas animaciones no te pueden tocar | Lancelot | Asesino |
| 10 | Invocaciones | Torretas, mascotas o aliados temporales | Zhask, Popol y Kupa, Vexana | Mago, Tirador |
| 11 | Trampas y zonas | Colocás algo en el piso que se activa después | Selena, Lylia | Mago, Soporte |
| 12 | Ataque a gran distancia | Golpe desde muy lejos o desde el aire | Pharsa, Yi Sun-shin, Layla | Mago, Tirador |
| 13 | Robo de vida | Te curás pegando o drenando | Alucard, Ruby, Alice | Luchador |
| 14 | Bloqueo y contraataque | Absorbés un golpe y respondés con más fuerza | Benedetta | Luchador, Asesino |
| 15 | Carga o montura | Te transformás en vehículo o cargás en línea larga | Johnson, Edith, Chou | Tanque, Luchador |
| 16 | Recurso propio | Energía, furia o cargas en vez de maná, que premian el ritmo | Fanny, Hayabusa, Benedetta | Cualquiera |

Los ejemplos salen de conocimiento del juego, no de una fuente consultada: conviene confirmarlos en partida antes de cerrar cada arquetipo.

Tus dos ejemplos dentro del catálogo:

- **Asesino + Dagas (al estilo Gusion)** = familias 2 + 3 + 1: lanzás dagas, las recuperás con un desplazamiento y rematas con un combo que se reinicia.
- **Asesino + Espada (al estilo Lancelot)** = familias 1 + 9: estocadas en cadena que se reinician si pegan, con momentos invulnerables.

## Plantilla para crear un arquetipo propio

Cada combinación Clase + Arma se completa con esta ficha. La facción después le cambia el elemento y la variante de la definitiva.

| Campo | Ejemplo: Asesino + Dagas |
| --- | --- |
| Nombre del arquetipo (propio) | A definir |
| Fantasía en una frase | "El que nunca está donde lo buscaste" |
| Héroe MLBB de referencia | Gusion |
| Familias de mecánicas | 2 + 3 + 1 |
| Ataque básico | Cortes rápidos; el tercero aplica marca |
| H1 | Lanzar dagas en abanico (se pueden fallar) |
| H2 | Desplazarse hacia una daga clavada y recuperarla |
| H3 | Esquiva corta que reinicia H1 si pegaste |
| Pasiva | El golpe sobre 3 marcas hace daño extra |
| Definitiva | Recupera todos los enfriamientos por unos segundos |
| Qué lo hace distinto del original | A definir (visual, nombre y al menos una mecánica cambiada) |
| Debilidad / quién lo contrarresta | Control en área y ganchos (familias 7 y 8) |

Facciones del juego: cada facción modifica el elemento (luz, fuego, sombra…) y la definitiva. Con 3 facciones × 6 clases × 6 armas salen 108 personajes.

## Decisiones tomadas

El juego tiene **5 facciones jugables**, armadas a partir de las 10 regiones del mapa de MLBB, y **6 clases**. Los nombres son provisorios: todos se reemplazan por nombres y lore propios.

| Facción (provisoria) | Regiones MLBB que agrupa | Identidad | Héroes de referencia |
| --- | --- | --- | --- |
| 1. Imperio de la Luz | Imperio Moniyan + Eruditio | Orden, fe, caballería y tecnología; corrupción por dentro | Tigreal, Lancelot, Fanny, Layla, Alpha |
| 2. Abismo | Abismo + Tierras Yermas + Los Pecados | Demonios, guerra permanente, poder a cualquier precio | Alice, Thamuz, Dyrroth, Helcurt, Argus |
| 3. Reinos de Oriente | Riberas de Cadia | Dragones, artes marciales, sectas ninja | Ling, Zilong, Hayabusa, Kagura, Yu Zhong |
| 4. Tierras Salvajes | Bosques de Azrya + Valle del Norte | Elfos, tribus del hielo, espíritus antiguos | Miya, Karina, Freya, Franco, Aurora |
| 5. Arenas y Mares | Tierras Secas de Agelta + Mar de Vonetis | Nómadas, piratas, comercio, ruinas enterradas | Khaleed, Esmeralda, Kadita, Lapu-Lapu, Badang |

| Clase | Función en el grupo |
| --- | --- |
| Tanque | Inicia la pelea, aguanta y controla |
| Luchador | Daño sostenido cuerpo a cuerpo, aguante medio |
| Asesino | Entra, elimina un objetivo y escapa |
| Mago | Daño mágico en área y control de zona |
| Tirador | Daño constante a distancia |
| Soporte | Cura, protege y potencia al grupo |

Cuenta actual: 5 facciones × 6 clases = 30 combinaciones antes de sumar armas. Con 4 armas por clase ya son 120 personajes.

## Modelo de armas coleccionables

La diversión central es **coleccionar armas**. Cada arma es una pieza única con nombre, no un tipo genérico: no existe "una espada", existe *esa* espada. La misma arma en manos de clases distintas da kits distintos.

**Fórmula del personaje:** Arma única (+ segunda arma opcional) × Clase × Facción = kit.

| Arma única (ejemplo) | Clase | Kit resultante, al estilo de |
| --- | --- | --- |
| Espada A | Asesino | Lancelot |
| Espada A | Mago | Odette |
| Espada B (otra espada) | Luchador | Alucard |
| Báculo bo | Tanque | Akai |
| Báculo bo | Luchador | Sun |
| Arco + Katana (par) | Tirador | Yi Sun-shin (cambia entre las dos) |
| Tridente | Mago | Kadita |

Reglas propuestas:

- **Cada arma admite 2 o 3 clases, no las 6.** Así cada kit se diseña a mano. Con 40 armas × 2,5 clases salen unos 100 kits.
- **Pares de armas:** algunas armas vienen de a dos y se alternan en combate (como arco + katana). Cuentan como una sola entrada de colección.
- **Tu clase es fija**, así que un arma te da un solo kit. Ver qué hace en otras clases es motivo para jugar otro personaje.
- **Cada arma tiene su propia maestría:** coleccionarla no alcanza, hay que dominarla (25% / 50% / 75% / 100%).
- **Forma de conseguirla:** jefes de mundo, misiones de facción, domar bestias, comercio o fabricación. Cada arma tiene una sola fuente principal, para que tenga historia propia.
- **La facción** le cambia el elemento y la apariencia, no el kit base.

## Rareza y obtención de armas

Las armas tienen niveles de dificultad para conseguirlas. Ejemplo: luchar a mano desnuda es gratis desde el inicio; un luchador al estilo Thamuz exige un arma difícil de conseguir.

| Nivel | Cómo se consigue | Ejemplo de kit (referencia MLBB) |
| --- | --- | --- |
| Inicial | Gratis al crear el personaje; una por clase | Luchador a mano desnuda (al estilo Chou) |
| Común | Tiendas y enemigos comunes | Espadas y arcos simples |
| Rara | Misiones de facción, jefes de zona | Bo de luchador (al estilo Sun) |
| Épica | Jefes de mundo, mazmorras, domar bestias | Arco + katana (al estilo Yi Sun-shin) |
| Legendaria | Eventos de servidor, cadenas largas, zonas rojas | Armas del Abismo de luchador (al estilo Thamuz) |

Regla clave (decidida): **la rareza da más estilo y más complejidad, no más poder.** Un arma legendaria tiene mecánicas más vistosas o difíciles de dominar, pero no más daño base que una inicial bien jugada. Si no, el juego cae en el chequeo de equipo que justamente queremos evitar, y en las guerras de clanes gana el que más jugó, no el que mejor juega.

Mínimo necesario: 6 armas iniciales, una por clase, para que cualquiera pueda jugar cualquier clase desde el primer minuto.

### El arma sube de nivel con el uso

Cada arma tiene su propia barra de maestría que sube solo usándola. Conseguir un arma difícil no te hace fuerte: te da un kit nuevo que arranca en 0% y hay que dominarlo.

| Maestría | Qué se desbloquea |
| --- | --- |
| 0% | Ataque básico + H1 |
| 25% | H2 |
| 50% | Pasiva |
| 75% | H3 |
| 100% | Definitiva + apariencia de maestro del arma |

Consecuencia buscada: un luchador a mano limpia al 100% le puede ganar a uno que recién consiguió el arma legendaria y la tiene al 10%. La maestría abre el kit y da puntos para mejorar habilidades, con un tope bajo, para que nunca se vuelva una diferencia de números.

## Matriz facción × clase

Cada facción tiene unos **5 estilos por clase, uno por nivel de rareza de arma** (Inicial, Común, Rara, Épica, Legendaria). Cuenta: 5 facciones × 6 clases × 5 estilos = **150 estilos**, cada uno atado a un arma. El héroe de MLBB es referencia de estilo, no de región.

Cómo crece la rareza dentro de una clase: más complejidad y más techo de habilidad, no más daño.

| Rareza | Complejidad del kit |
| --- | --- |
| Inicial | 1 familia de mecánicas, fácil de leer y de aprender |
| Común | 1 o 2 familias, alguna habilidad para apuntar con cuidado |
| Rara | 2 familias con un combo claro |
| Épica | 2 o 3 familias, alguna mecánica especial (dos formas, invocación, recurso propio) |
| Legendaria | 3 familias, techo de habilidad muy alto y una definitiva que cambia la pelea |

### Ejemplo: los 5 tanques del Imperio de la Luz

| Rareza | Arma (provisoria) | Estilo | Referencia MLBB | Mecánicas clave |
| --- | --- | --- | --- | --- |
| Inicial | Espada y escudo de recluta | Guardia de primera línea | Tigreal | Empuja, atrae en área y aturde |
| Común | Escudo torre y martillo | Muralla viviente | Lolita | Escudo que bloquea proyectiles; martillazo en cono |
| Rara | Cetro de espinas sagradas | Penitente de espinas | Belerick | Provoca; las espinas devuelven daño |
| Épica | Guantelete y armadura mecánica | Piloto del coloso | Edith | Dos formas: tanque cuerpo a cuerpo y tirador desde la armadura |
| Legendaria | Ancla y cadenas del templo | Carcelero sagrado | Atlas | Encadena a todo un grupo y lo arrastra; definitiva que define peleas |

Las mecánicas de referencia salen de conocimiento del juego, no de una fuente consultada. Otros tanques para repartir entre facciones: Grock, Akai, Khufra, Franco, Hylos, Minotaur, Baxia, Gatotkaca.

## Rareza Inicial: los 30 estilos gratuitos

Primera tanda de diseño: una arma inicial por clase y por facción. Son las que recibe cualquier jugador al crear el personaje, así que se eligieron héroes de MLBB con kits simples y fáciles de leer. Nombres de armas provisorios.

| Clase | Facción | Arma inicial | Estilo | Referencia MLBB | Mecánica central (verificada) |
| --- | --- | --- | --- | --- | --- |
| Tanque | Imperio de la Luz | Espada y escudo de recluta | Guardia de primera línea | Tigreal | Onda en abanico que ralentiza; carga que empuja y levanta; definitiva que atrae y aturde en área |
| Tanque | Abismo | Puños de piedra | Bestia de muro | Grock | Más fuerte junto a paredes; levanta un muro; carga que aturde al chocar contra el terreno |
| Tanque | Reinos de Oriente | Bo de entrenamiento | Monje del giro | Akai | Salto que aturde; giro que empuja enemigos contra paredes y limpia efectos |
| Tanque | Tierras Salvajes | Arpón de caza | Cazador del hielo | Franco | Gancho que trae al primer enemigo; definitiva que lo inmoviliza y golpea |
| Tanque | Arenas y Mares | Martillo de caravana | Toro del desierto | Minotaur | Salto que levanta; grito que cura al grupo; furia que potencia todo |
| Luchador | Imperio de la Luz | Espada larga | Cazademonios | Alucard | Salto y giro; tras cada habilidad, el siguiente golpe lo lleva al objetivo; robo de vida |
| Luchador | Abismo | Hacha de guerra | Torbellino | Balmond | Carga que frena; giro continuo; remate que pega más cuanta menos vida tenga el rival |
| Luchador | Reinos de Oriente | Lanza de soldado | Lancero del dragón | Zilong | Lanza al rival por encima del hombro; estocada que se recarga al eliminar |
| Luchador | Tierras Salvajes | Espada y escudo tribal | Valquiria | Freya | Salto que atrae; combo de estocadas que dan escudo; forma valquiria |
| Luchador | Arenas y Mares | Mano desnuda | Puño del desierto | Chou | Tres golpes, el tercero levanta; esquiva con escudo; patada que lanza al rival |
| Asesino | Imperio de la Luz | Garras ocultas | Sombra del templo | Natalia | Se camufla; golpe que silencia; humo que bloquea ataques básicos |
| Asesino | Abismo | Garras de sombra | Acechador | Helcurt | Teletransporte que silencia; aguijones acumulables; oscurece la visión de todos los rivales |
| Asesino | Reinos de Oriente | Espadas voladoras | Esgrimista de filos | Saber | Espadas que orbitan; carga; definitiva que levanta y fija a un objetivo |
| Asesino | Tierras Salvajes | Espadas gemelas élficas | Danzarina de filos | Karina | Bloquea básicos; giro en área; salto con marca que se reinicia si el objetivo muere |
| Asesino | Arenas y Mares | Naipes y sombrero | Ilusionista | Harley | Ráfaga de naipes; salto que deja un sombrero al que puede volver; anillo de fuego que marca |
| Mago | Imperio de la Luz | Varita de rayos | Electromante | Eudora | Rayo en abanico que marca; bola que aturde y rebota entre marcados |
| Mago | Abismo | Cetro de hueso | Nigromante | Vexana | Agarre que inmoviliza; zona que explota con retraso; invoca un caballero no-muerto gigante |
| Mago | Reinos de Oriente | Orbe lunar | Hechicera lunar | Chang'e | Esfera de energía; luna creciente que da escudo y multiplica proyectiles; lluvia de meteoros en línea |
| Mago | Tierras Salvajes | Bumerán élfico | Elfa traviesa | Nana | Bumerán de ida y vuelta; muñeco que transforma al rival; triple golpe en zona que aturde |
| Mago | Arenas y Mares | Báculo de fuego | Piromante | Valir | Bolas de fuego que acumulan quemadura y aturden; chorro que empuja; definitiva que limpia efectos |
| Tirador | Imperio de la Luz | Cañón de mano | Artillera | Layla | Más daño cuanto más lejos; bomba que extiende su alcance; rayo en línea |
| Tirador | Abismo | Lanza arrojadiza | Lancero de sombra | Moskov | Básicos que atraviesan; salto corto; lanza que empuja y aturde contra paredes |
| Tirador | Reinos de Oriente | Shuriken | Lanzadora ninja | Hanabi | Disparos que rebotan entre enemigos; escudo con inmunidad a control; flor que inmoviliza |
| Tirador | Tierras Salvajes | Arco élfico | Arquera lunar | Miya | Velocidad de ataque que se acumula; flecha que inmoviliza en zona; invisibilidad que limpia efectos |
| Tirador | Arenas y Mares | Pistolas gemelas | Pistolero | Clint | Ráfaga en cono; red que inmoviliza mientras salta hacia atrás; granadas acumulables |
| Soporte | Imperio de la Luz | Báculo sagrado | Sacerdotisa | Rafaela | Luz que ralentiza a 3 enemigos; cura y acelera al grupo; rayo que aturde en línea |
| Soporte | Abismo | Cadena de sangre | Ligadora de sangre | Carmilla | Roba defensa; flores giratorias que la curan; maldición que encadena a varios enemigos |
| Soporte | Reinos de Oriente | Hilos de seda | Titiritera | Angela | Ondas que curan aliados y marcan rivales; hilo que inmoviliza; se pega a un aliado y le da escudo |
| Soporte | Tierras Salvajes | Báculo del bosque | Druida | Estes | Enlace que cura a un aliado; zona que ralentiza; potencia la cura a todo el grupo |
| Soporte | Arenas y Mares | Brazos mecánicos | Atrapador | Kaja | Anillo que ralentiza; desplazamiento; atrapa y arrastra (desde agosto de 2026, a un grupo) |

Mecánicas verificadas el 1 de noviembre de 2026 contra guías actuales. Correcciones respecto del borrador: Vexana (no aturde con niebla: invoca un caballero no-muerto), Chang'e (no usa bumerán: esfera y luna creciente), Valir (el empuje viene del chorro, no de las bolas), Layla (no pone minas: daño por distancia) y ajustes menores en Akai, Miya, Clint, Carmilla, Estes y Kaja. Se eligieron por estilo, no por la región original. Fuentes principales: [ONE Esports](https://www.oneesports.gg/mobile-legends/vexana-guide-best-build-emblem/), [esports.gg](https://esports.gg/guides/mobile-legends-bang-bang/mlbb-change-build-guide-items-skills-emblem-combos/), [Liquipedia](https://liquipedia.net/mobilelegends/Miya), [AFK Gaming](https://afkgaming.com/mobileesports/guide/mobile-legends-layla-guide-best-build-revamped-emblem-and-more), [TopUpList – rework de Kaja](https://topuplist.com/es/blogs/detail/mlbb-kaja-rework-august-2026).

## Rareza Común: armas y cómo se consiguen

Las armas comunes se consiguen en la primera zona verde de cada facción, sin necesidad de grupo. Cada arma tiene una sola fuente principal, para que tenga su pequeña historia.

| Fuente | Cómo funciona | Tiempo estimado |
| --- | --- | --- |
| Compra | Herrero o mercader de la facción, con oro de farmeo | 1 a 2 horas de juego |
| Botín | Cae de un tipo de enemigo común de la zona, con probabilidad baja y garantizada a las 50 bajas | 1 a 3 horas |
| Fabricación | Materiales básicos de la zona + receta del herrero | 2 a 3 horas |
| Misión corta | Encargo de facción de una sola etapa (sin texto de relleno: ir, vencer, volver) | 30 a 60 minutos |

| Clase | Facción | Arma común | Estilo (referencia MLBB) | Mecánica central (verificada) | Cómo se consigue |
| --- | --- | --- | --- | --- | --- |
| Tanque | Imperio de la Luz | Escudo torre y martillo | Muralla viviente (Lolita) | Escudo que bloquea y devuelve proyectiles; escudos periódicos al grupo; definitiva en cono que aturde | Compra: Armería del cuartel |
| Tanque | Abismo | Cetro del guardián | Guardián del sendero (Hylos) | Golpe que aturde a uno; anillo que daña y ralentiza; sendero que acelera aliados y frena enemigos | Botín: guardianes caídos de la grieta |
| Tanque | Reinos de Oriente | Escudos del clan tortuga | Rodante blindado (Baxia) | Se enrolla y embiste; escudo arrojadizo; reduce curación y escudos enemigos | Misión corta: prueba del dojo de la tortuga |
| Tanque | Tierras Salvajes | Hacha de caza | Cazadora salvaje (Hilda) | Marcas que bajan defensa; se cura y escuda en arbustos; salto que aturde | Fabricación: pieles y huesos de bestias |
| Tanque | Arenas y Mares | Puños de hierro | Gigante de hierro (Gatotkaca) | Provoca a los cercanos; cae del cielo y levanta en área | Botín: golems de las ruinas |
| Luchador | Imperio de la Luz | Lanza de caballera | Caballera de la jaula (Silvanna) | Salta y encierra al rival en una jaula junto a ella | Misión corta: juramento de caballería |
| Luchador | Abismo | Hacha demoníaca | Príncipe caído (Dyrroth) | Carga que quita armadura; furia que potencia las habilidades; remate según vida perdida | Botín: demonios menores |
| Luchador | Reinos de Oriente | Guanteletes de piedra | Puño de la montaña (Badang) | Cada cuarto golpe empuja; levanta un muro detrás del rival; ráfaga de puños | Compra: maestro del dojo |
| Luchador | Tierras Salvajes | Guadaña de bosque | Segadora (Ruby) | Atrae y aturde; se cura con habilidades; salto corto tras cada habilidad | Fabricación: madera oscura + hierro |
| Luchador | Arenas y Mares | Espadas gemelas que se unen | Jefe isleño (Lapu-Lapu) | Dos posturas: espadas gemelas o gran espada | Compra: mercader del puerto |
| Asesino | Imperio de la Luz | Katana de sombra | Espadachín de contraataque (Benedetta) | Bloquea y contraataca; deja una sombra que corta; desplazamiento intocable | Misión corta: encargo de los cuervos |
| Asesino | Abismo | Fragmentos del alma | Duque de fragmentos (Aamon) | Fragmentos que se acumulan en el rival; invisibilidad; definitiva que los detona | Botín: espectros de la grieta |
| Asesino | Reinos de Oriente | Shurikens y sombras | Ninja de las sombras (Hayabusa) | Marcas; deja sombras y se teletransporta a ellas; ráfaga de golpes sobre marcados | Misión corta: iniciación del clan |
| Asesino | Tierras Salvajes | Garras rítmicas | Bailarina salvaje (Joy) | Cristal trampolín; desplazamientos encadenados al ritmo de la música; definitiva más fuerte si clavás el ritmo | Fabricación: garras de felino + cristal |
| Asesino | Arenas y Mares | Hoja de grietas | Cortador de grietas (Nolan) | Cortes que dejan grietas; cuando dos se tocan, atraen y explotan | Botín: piratas de la costa |
| Mago | Imperio de la Luz | Bastón de luz | Mago del haz (Xavier) | Bala que llega más lejos al acertar; campo que inmoviliza; haz que cruza todo el mapa | Compra: academia de magos |
| Mago | Abismo | Orbe de sangre | Reina de sangre (Alice) | Proyectil de sangre al que se teletransporta; drena vida en área | Botín: vampiros menores |
| Mago | Reinos de Oriente | Paraguas encantado | Onmyoji (Kagura) | Lanza el paraguas y vuelve a él; limpia efectos al saltar | Misión corta: santuario de los paraguas |
| Mago | Tierras Salvajes | Cetro de escarcha | Reina del hielo (Aurora) | Acumula frío y congela; congelamiento en cadena | Fabricación: cristales de hielo |
| Mago | Arenas y Mares | Tridente de las mareas | Espíritu del mar (Kadita) | Ola inmune a control; ola que levanta; se sumerge intocable | Botín: tritones del arrecife |
| Tirador | Imperio de la Luz | Revólver de seis balas | Pistolero de capilla (Granger) | Ráfaga de seis balas; rodada que recarga; disparos de largo alcance | Compra: armería de la ciudad |
| Tirador | Abismo | Brazo abisal | Cazador corrompido (Brody) | Marcas que se acumulan con cada disparo; definitiva que las detona | Botín: cazadores corrompidos |
| Tirador | Reinos de Oriente | Rifle largo | Francotiradora (Lesley) | Camuflaje; cuatro disparos de francotiradora a muy larga distancia | Misión corta: torre de vigía |
| Tirador | Tierras Salvajes | Ballesta de montura | Jinete del tigre (Irithel) | Dispara en movimiento; salto del tigre que potencia la ballesta | Fabricación + domar un tigre joven |
| Tirador | Arenas y Mares | Discos giratorios | Bailarina de discos (Karrie) | Daño verdadero al acumular cinco marcas; modo de doble arma | Compra: mercader nómada |
| Soporte | Imperio de la Luz | Amuleto del viento | Guardiana del viento (Mathilda) | Escudo y viento que trae a un aliado junto a ella; órbita y embestida que levanta | Misión corta: santuario del viento |
| Soporte | Abismo | Libro de sombras | Nigromante bondadoso (Faramis) | Marca y atrae enemigos; altar donde los aliados caídos siguen luchando como sombras | Botín: biblioteca maldita |
| Soporte | Reinos de Oriente | Lámpara de flor | Florista (Floryn) | Cura que rebota; atontamiento corto; definitiva que cura a todos los aliados del mapa | Compra: herborista |
| Soporte | Tierras Salvajes | Reloj del búho | Guardián del tiempo (Diggie) | Al morir se vuelve huevo; definitiva que da escudo e inmunidad a control al grupo | Fabricación: plumas + engranajes |
| Soporte | Arenas y Mares | Linterna de faro | Farera de la costa (estilo propio) | Haz que revela y ralentiza en línea; boya que crea una corriente que acelera aliados; marea que escuda al grupo y empuja enemigos | Misión corta: encender el faro abandonado |

Mecánicas verificadas el 1 de noviembre de 2026 contra guías actuales ([ONE Esports](https://www.oneesports.gg/mobile-legends/joy-skills-mobile-legends), [esports.gg](https://esports.gg/news/mobile-legends-bang-bang/mobile-legends-nolan-build-guide-best-items-skills-emblem-combos-and-counters), [AFK Gaming](https://afkgaming.com/mobileesports/guide/mobile-legends-baxia-guide-best-build-revamped-emblem-and-more), [Liquipedia](https://liquipedia.net/mobilelegends/Hylos)). Correcciones respecto del borrador: Hylos (el anillo daña y ralentiza, no drena), Hilda (no levanta: baja defensas y se cura en arbustos), Dyrroth (no tiene salto final), Gatotkaca (su fuerte es la provocación y la caída) y ajustes en Joy, Nolan, Aamon, Mathilda y Faramis. La Farera de la costa es un estilo propio, sin héroe de referencia.

## Modelo de armas v2 (decidido, reemplaza al modelo anterior)

- **El kit lo definen la facción, la clase y la rareza del arma.** Siguen siendo 150 estilos (5 facciones × 6 clases × 5 rarezas).
- **El tipo de arma solo define el ataque básico** (espada cuerpo a cuerpo, arco a distancia, báculo con proyectil mágico, libro con básico que rebota, etc.). El básico físico escala con ataque y el mágico con magia.
- **Hay 30 tipos de arma:** 6 por facción, uno "natural" por clase (por ejemplo, el mago del Abismo usa báculo y el del Imperio, libro). Cada tipo existe en las 5 rarezas.
- **Podés equipar cualquier arma de tu facción.** Un mago con espada tira sus conjuros igual, pero su básico es un espadazo que no aprovecha su magia: se puede, pero rinde mal. Las armas de otra facción no se pueden equipar; solo se comercian.
- **La maestría es por estilo, no por arma.** Si cambiás un báculo Raro por otra arma Rara, conservás la maestría del estilo Raro.
- **La rareza también se ve: cada rareza le da al arma un brillo distinto** (por ejemplo, Común sin brillo, Rara azul, Épica violeta, Legendaria dorada), sobre cualquier skin.
- **Cupo de Legendarias: 10 por tipo de arma y por facción** (por ejemplo, 10 espadas Legendarias del Imperio).
- **Skins de arma:** la forma visual del arma es una skin intercambiable. La tienda de Diamantes vende skins exclusivas. En el juego hay otras: las que vende un herrero NPC y las que fabrican los artesanos (el Armero).

**Colaboraciones con licencia (a futuro):** cuando el juego tenga público, vender skins oficiales de otras franquicias por tiempo limitado, como hacen Fortnite o MLBB. Siempre con licencia firmada, nunca "parecidas". Mientras tanto, las skins exclusivas son propias y construyen la identidad del juego. El camino es el de MLBB: empezar con skins propias simples y llegar a colaboraciones con el crecimiento.

## Pilares de diseño

Lo que se toma de Metin2: es simple, solo tenés tus habilidades y tu equipo. Lo que se corrige: en Metin2 todo dependía de los stats y la habilidad no importaba.

- **Solo dos cosas para manejar: el arma y el equipo.** No hay árboles de talentos, runas, gemas ni monedas de sobra.
- **Se gana con habilidad dentro de la misma liga.** Los tiros se pueden fallar, los ataques avisados se esquivan, hay interrupciones y está el Tejido.
- **El equipo da opciones, no solo números.** Elegís según tu estilo (más vida o más control) y ningún equipo es obligatorio.
- **Pocos modos:** mundo abierto, mazmorras y guerra de facciones.
- **La rareza da estilo, no poder.** La progresión de fondo es coleccionar armas y subir maestrías.

**Pilar: nada se fuerza (decidido).** Ningún sistema secundario es obligatorio, y nunca se fuerza a jugar algo que el jugador no vino a buscar. Lo que MLBB hace con modos aparte como Magic Chess, donde los eventos a veces obligan a jugarlos, acá no se hace.

- Ninguna recompensa del núcleo (combate, armas, gemas, maestría, rango) depende de minijuegos ni de modos secundarios.
- No hay tutoriales obligatorios de sistemas secundarios. Se aprenden si te interesan.
- Los eventos se suman de forma voluntaria, en el mundo, y nunca piden jugar otro modo.

**Capa casual (decidido):** ahora entran el bonus de descanso (si estuviste ausente, subís maestría el doble de rápido hasta recuperar lo perdido), el libro de colección y los eventos del mundo vivo. **A futuro, como expansiones opcionales:** casa propia, pesca, huerta, festivales y pase de temporada cosmético.

## Progresión: niveles 1 a 90

Como en MLBB, entre un nivel 1 y un nivel 15 hay mucha diferencia, pero entre un 13 y un 15 todavía se gana con habilidad. El rendimiento es decreciente: el poder es proporcional a la raíz del nivel (√(nivel/90)). Un nivel 90 tiene unas 10 veces el poder de un nivel 1, pero entre 85 y 90 la diferencia es de un 3%, y entre 60 y 65 de un 6%.

| Tramo | Niveles | Qué se desbloquea | Poder al cerrar el tramo |
| --- | --- | --- | --- |
| 1 | 1–15 | Región de la facción propia | 41% |
| 2 | 16–30 | Mazmorras de armas Comunes, primeras mazmorras en grupo | 58% |
| 3 | 31–45 | Mazmorras de armas Raras, roles obligatorios | 71% |
| 4 | 46–60 | Mazmorras de armas Épicas, guerra de facciones | 82% |
| 5 | 61–75 | Mazmorras difíciles, jefes de mundo | 91% |
| 6 | 76–90 | Mazmorras de armas Legendarias, raids | 100% |

- **La experiencia cuesta cada vez más.** Tiempos objetivo: del 1 al 30 unas 10 horas, del 30 al 60 unas 40 horas, del 60 al 90 más de 100 horas.
- **Las mazmorras de rareza se desbloquean por nivel** (las del tramo de la tabla), pero **cualquier arma se equipa a cualquier nivel.** El poder sale del nivel. El arma define el kit, y la maestría (0–100%) cuánto de ese kit tenés.
- **Las mazmorras piden** un nivel mínimo, una maestría mínima del arma y una composición de roles (por ejemplo, 1 tanque y 1 soporte). Los jefes tienen mecánicas que exigen habilidad: hay que interrumpirlos y esquivar zonas.
- **Sincronización de nivel:** un personaje alto que entra a contenido bajo queda al nivel de ese contenido, pero conserva arma y maestría.
- **El PvP se juega por tramos.** En la guerra de facciones todos quedan al techo del tramo. El PvP libre del mundo no tiene ajuste.

## Comercio de armas

- **Las armas se pueden comerciar.**
- **Cada arma guarda en su descripción quién la consiguió** (y, si se quiere, cuándo y dónde, por ejemplo "Obtenida por X en la Cripta del Abismo"). Así todos saben si la compraste o la conseguiste vos.
- **La maestría es del personaje, no del arma.** Si comprás un arma, empezás en 0% y tenés que jugarla.

**Regla de maestría (decidida):** la maestría solo sube peleando contra monstruos de tu nivel. No sirve ir a zonas bajas a farmearla.

- Monstruo hasta 5 niveles por debajo, o más alto que vos: da el 100% de la maestría.
- Monstruo 6 o más niveles por debajo: no da maestría (la experiencia de personaje también cae fuerte).
- Contenido con sincronización de nivel: no da maestría, *se usa la maestría que ya tenés, pero no sube. Bajar de zona es para divertirse y ayudar a otros, no para sacar ventaja.*
- Jefes y mazmorras de tu tramo dan una bonificación de maestría, así lo mejor es jugar el contenido que te toca.

## Meta del jugador y escasez de armas

- **Meta final:** llegar al nivel 90 y dominar los 5 estilos de tu clase en tu facción (maestría al 100% en cada uno). El libro de colección es por cuenta: con varios personajes se suman sus estilos.
- **Cuanto más rara el arma, más difícil de conseguir.** Las Legendarias tienen que ser pocas en cada servidor.
- **Propuesta para las Legendarias:** cada una tiene un cupo por servidor (por ejemplo, 10). Su descripción dice "N.º 3 de 10 · Obtenida por X en \[lugar\] · \[fecha\]" y cada drop se anuncia en todo el servidor.
- **Los drops no dependen de tu clase.** A un tanque le puede caer un báculo de mago: lo puede equipar (le da el kit de tanque de esa rareza, con un básico que no le conviene), pero lo más probable es que lo venda. Eso empuja el comercio.

**Caminos del jugador (decidido):** se puede terminar todo el juego con un arma Común, o incluso con la Inicial. Ningún contenido exige una rareza.

- Cada rareza tiene que ser viable en el nivel más alto, como en MLBB, donde Layla o Tigreal siguen sirviendo en Mítico. Si una Común queda atrás, se ajusta.
- Dominar los 5 estilos es una meta opcional, para el coleccionista. Otros caminos que valen lo mismo: el rango de guerra y los títulos de PvP, el rango de arena, ser artesano de renombre, la cocina y la exploración.

**Armas de otra facción (propuesta):** no se pueden equipar, como el báculo en el inventario de un tanque. Sirven para comerciar.

- **Puerto libre:** una ciudad neutral sin PvP donde las cinco facciones comercian entre sí, con impuesto de venta (un desagüe de Oro). En el Puerto libre también se pueden hacer duelos amistosos pactados entre jugadores de cualquier facción (decidido), de práctica o con apuesta. Propuesta: el Puerto tiene una arena propia para torneos entre facciones.
- El botín de PvP de otra facción tiene valor: lo vendés en el Puerto libre a quien lo puede usar.

### Circulación de Legendarias (contra el acaparamiento)

- **La maestría es del personaje:** si vendés el arma, la maestría que tenías queda registrada (y se ve afectada por el desgaste, abajo).
- **Las Legendarias sin usar se duermen.** Si nadie la equipa ni pelea con ella en 14 días, vuelve al mundo y al cupo. Si la tiene alguien que no la puede equipar, tiene 7 días para venderla o cambiarla. *(Los números son una propuesta.)*
- **Cada personaje puede tener como máximo 1 o 2 Legendarias a la vez.** *(Propuesta.)*
- **El cupo es de copias activas por servidor** (por ejemplo, 10). Cuando una se duerme, puede volver a caer.

**Ciclo de las Legendarias (decidido): suerte + preparación + habilidad. Cada temporada (por ejemplo, 3 meses) arranca con todas las Legendarias de vuelta en sus jefes: es la carrera por la reliquia. Llegar primero solo te da la chance del drop, no el arma asegurada. Durante la temporada el arma se defiende como el cinturón en el boxeo. Al cerrar la temporada vuelve al jefe; el portador conserva la maestría (piso del 75%) y su nombre queda en la historia del arma, con el título de "Portador invicto" si no la perdió. Reglas de la defensa:**

- Cada portador de una Legendaria tiene que defenderla cada cierto tiempo (por ejemplo, cada 3 semanas) en un duelo de arena. Si gana, la conserva. Si pierde, el arma pasa al retador.
- **El retador sale por sorteo** entre los que tienen derecho, para que no sea un amigo ni una multicuenta.
- **Para tener derecho hay que** ser de la misma facción y clase (tiene que poder equiparla), estar en el tramo 6 (nivel 76 o más), tener el eco de esa Legendaria al 75% (lo que obliga a haber practicado el estilo) y una cuenta con antigüedad y horas jugadas.
- **Excluidos del sorteo:** el mismo clan, la lista de amigos y las cuentas del mismo dispositivo o red.
- **Duelo parejo:** los dos al nivel 90, con equipo igualado y la misma Legendaria al 100%. Gana el que juega mejor.
- **Si alguien no se presenta, pierde.** Si falta el retador, se sortea otro.
- **Cada duelo se anuncia a todo el servidor y se puede mirar**, y queda en la historia del arma ("Defendida 4 veces · Arrebatada por Y").

### Desgaste de maestría (decidido)

Las armas que no usás pierden maestría, así que para mantener el 100% hay que jugarlas.

- **Comunes, Raras y Épicas:** bajan de a poco cuando no se usan. Propuesta: 7 días de gracia y después −1% por día.
- **Legendarias:** bajan como máximo hasta el 75%. Conservan el kit completo con la definitiva en rango 1; solo pierden rangos.
- **Memoria muscular (propuesta):** recuperar la maestría hasta el pico que ya alcanzaste cuesta la mitad. El desgaste cansa menos si volver es rápido.
- **El libro de colección guarda el logro:** "Dominado" queda como medalla permanente aunque la maestría actual baje.

### Maestría y puntos de habilidad (decidido, reemplaza los hitos 0/25/50/75/100)

- **Cada 5% de maestría da 1 punto**, así que del 0% al 100% salen 21 puntos. **El jugador elige dónde ponerlos**, como en MLBB.
- **La pasiva está activa desde el 0%** y no consume puntos.
- **H1 tiene 8 rangos, H2 tiene 6 y H3 tiene 4** (18 puntos). **La definitiva tiene 3 rangos** (3 puntos) y cada uno solo se puede poner al llegar al 75%, al 90% y al 100%.
- **Tope por maestría (decidido):** el rango máximo de una habilidad normal es 1 + (maestría ÷ 12,5), redondeando hacia abajo. Eso da r1 al 0%, r2 al 12,5%, r3 al 25%, r4 al 37,5%, r5 al 50%, r6 al 62,5%, r7 al 75% y r8 al 87,5%. Cambió de 15% a 12,5% para que la H1 pueda llegar a r8 antes del 100%. Así no se puede llevar una sola habilidad al máximo en el arranque.
- **Cuánto vale cada rango (decidido; la H1 es la principal porque tiene el menor enfriamiento y es la que crece más, +56% al máximo, contra +40% de la H2 y +24% de la H3):** las habilidades normales suben un 8% por rango y la definitiva un 10%, en daño o efecto y en enfriamiento. Entre 0% y 75% el salto es grande. Entre 75% y 100% la diferencia ronda el 20% y se puede ganar con habilidad.
- **Te quedás con lo que elegiste por un tiempo.** El reparto se puede rehacer, pero no en cualquier momento. Decidido: una vez cada 5 niveles de personaje (y quizás también con un objeto que cueste conseguir).
- **Si la maestría baja por desgaste, se pierden primero los últimos puntos que pusiste.**

## Equipo y apariencia

Las **gemas** dan todo el efecto (stats + pasiva) y **se engarzan en las piezas de armadura y en el accesorio** (decidido). La pieza en sí es solo apariencia. Así el juego no es pay-to-win: con dinero se compran apariencias, nunca poder.

### Gemas (la función)

- **6 piezas, una gema en cada una**, como los 6 ítems de MLBB: cabeza, torso, manos, piernas, pies y accesorio. En cada pieza va una gema final o una piedra suelta. Los **pies** solo llevan Movimiento (y Movimiento solo va en los pies, como las botas); las otras 5 son libres. Cambiar la apariencia de una pieza no saca la gema.
- **Cada gema tiene stats + una pasiva única.** No se puede repetir la misma gema.
- **Cualquier combinación vale.** Un tanque puede poner 5 gemas de Defensa, como en MLBB se llevan varias armaduras. No hay restricción por clase.
- **Seis categorías, siguiendo a MLBB:** Ataque (físico), Magia, Defensa, Movimiento, **PvE** (en lugar de Jungla: las pasivas solo funcionan contra monstruos) y **Soporte** (en lugar de Roam).
- **Armados guardados:** el set de PvE y el de PvP se cambian fuera de combate.
- **Se consiguen con drops, se fabrican y se comercian.** No hay refinado (+). Cada gema tiene un nivel del 1 al 6, uno por tramo, y cada región recomienda un nivel de gema. Para subir una gema de nivel se usan materiales de la región del tramo siguiente; es la misma gema, con la misma pasiva y más stats. La gema no puede tener un nivel mayor que tu tramo, y la sincronización de nivel también baja el nivel de las gemas.
- **Hay pasivas que premian la puntería** (por ejemplo, acertar la H1 desde lejos potencia el próximo básico).

**Ejemplos de gemas PvE:**

- **Sello del cazador:** daño + velocidad de ataque. Cada monstruo que matás te devuelve un 5% de vida.
- **Piedra matajefes:** +15% de daño a jefes de mazmorra y de mundo.
- **Ojo del guardián (tanque):** vida + defensa. Generás el doble de amenaza.
- **Coraza de la cripta:** recibís un 15% menos de daño de monstruos.

**Ejemplos de gemas de Soporte:**

- **Estandarte de guerra:** los aliados cerca tuyo hacen un 6% más de daño.
- **Lazo protector:** tus curas y escudos rinden un 20% más.
- **Marca del guía:** el enemigo que controlás queda marcado y tus aliados le pegan un 8% más.
- **Pluma del rescate:** si curás a un aliado por debajo del 30% de vida, también le das un escudo.

**Ejemplos de las otras categorías:** Coraza de espinas (Defensa: devuelve parte del daño de básicos), Ojo del tirador (Ataque: acertar la H1 desde lejos potencia el próximo básico), Ojo del vacío (Magia: las habilidades queman un % de vida), Sandalias del rayo (Movimiento: corrés más rápido después de la definitiva).

### Apariencia (la estética y el negocio)

- **La armadura, el casco, las botas y los accesorios son solo look.** No dan stats por sí mismos: son el lugar donde engarzás las gemas.
- **Guardarropa por cuenta:** cada apariencia que conseguís queda desbloqueada para siempre.
- **Apariencias de prestigio, que no se compran:** sets de mazmorra, capa de Portador invicto, aura de quien domina los 5 estilos. Muestran lo que lograste.
- **Cada facción tiene su estilo visual:** el Imperio con placas y oro, Oriente con seda y laca, el Abismo con hueso y sombra.
- **Modelo de negocio:** se venden apariencias y skins (también de armas y efectos de habilidad) por dinero real. Nunca stats ni gemas: el juego no es pay-to-win.

## Viaje y santuarios

El problema de Metin2: se pasaba mucho tiempo corriendo por el campo sin hacer nada. La solución, inspirada en Breath of the Wild: **el camino se recorre a pie la primera vez, después ya no hace falta.**

- **Santuarios repartidos por todo el mapa.** Cada uno se activa al descubrirlo y desde ahí te teletransportás gratis, fuera de combate. Estar siempre cerca de uno hace fácil recorrer el mapa.
- **Cada santuario tiene una prueba corta de habilidad** (en discusión), como en BotW: esquivar zonas avisadas, acertar tiros en movimiento, interrumpir a un enemigo a tiempo. Da materiales para gemas y apariencias, pero no da maestría. Además enseña a jugar.
- **Una torre por facción (decidido): al subirla se revela el mapa de esa región. Los santuarios están repartidos por todos lados**.
- **Montura desde** nivel bajo (decidido; propuesta: nivel 5, con una misión de la facción): +60% de velocidad fuera de combate. Se puede atacar desde la montura (decidido): montado tenés el básico, la H1 y una habilidad propia de montura, la Embestida (una carga que empuja). El combate montado es solo contra monstruos (decidido): contra jugadores, los ataques desde la montura no hacen daño, aunque la física se respeta (la Embestida empuja y choca, pero no daña). En los duelos y en la arena no hay monturas (decidido); en PvP solo se usan en la guerra de facciones. En combate la montura baja a +20% de velocidad. Los controles fuertes (aturdimiento, derribo) te desmontan. Todas las monturas tienen la misma velocidad; las apariencias se venden.
- **Buscador de mazmorras y convocar al grupo:** el juego te lleva a la entrada y al terminar te devuelve a donde estabas.
- **Eventos en el camino:** caravanas atacadas, jefes errantes, portales del Abismo.
- **Zonas compactas y densas**, mejor que un mapa enorme y vacío.
- **Límites:** no hay teletransporte en combate ni a territorio enemigo. En la guerra de facciones, los santuarios cerca del frente se pueden conquistar; si tu facción los pierde, hay que ir a pie.

## Mundo vivo (decidido)

Como el "motor químico" de BotW: pocos elementos y pocas reglas que se combinan, y así el mundo reacciona a lo que hacés.

- **Fuego:** quema el pasto y la madera, se propaga y genera corrientes de aire.
- **Agua:** apaga el fuego y conduce el rayo.
- **Rayo:** se propaga por el agua y el metal.
- **Hielo:** congela el agua y la convierte en suelo.
- **Viento:** empuja el fuego y los proyectiles livianos.
- **Las habilidades usan esas reglas:** un tiro de fuego sobre el pasto deja una zona en llamas que hace daño, un rayo sobre enemigos en el agua alcanza a todos, el tanque puede empujar a un monstruo hacia el fuego. Suma habilidad y creatividad sin agregar menús.
- **Moverse por el mundo:** nadar, escalar, cortar el pasto (suelta materiales) y prender fuego los árboles.
- **Cómo funciona en un MMO:**
  - Lo que es solo visual (pasto que se dobla, salpicaduras) lo calcula la computadora de cada jugador.
  - Lo que afecta el juego (fuego que se propaga, agua electrificada) lo calcula el servidor con reglas simples sobre una grilla de casilleros, sin física real.
- **El mundo se regenera:** el pasto y los árboles vuelven a crecer en unos minutos.
- **Referencias:** BotW (motor propio de Nintendo con física de Havok) y Genshin Impact (hecho en Unity). Se puede hacer en Godot.

## Climas por facción (decidido)

Cada facción es fuerte en su tierra: los locales están aclimatados y no sufren nada. Los extranjeros sufren el clima, pero la desventaja es moderada y todos los efectos se pueden contrarrestar.

| Facción | Su tierra (biomas del mapa) | Efecto sobre extranjeros | Contrarresto |
| --- | --- | --- | --- |
| Imperio de la Luz | Praderas, bosque templado, cumbres nevadas al norte, desierto al oeste | **Frío:** daño lento en la nieve sin abrigo | Plato o elixir de abrigo |
| Tierras Salvajes | Bosque tóxico, campos volcánicos | **Veneno** en el bosque; **calor** cerca de los volcanes (daño lento; el calor extremo prende fuego, como la Montaña de la Muerte de BotW) | Antídoto; plato o elixir de frescura |
| Abismo | Grieta del vacío, tierra quemada | **Oscuridad:** la visión se reduce a un círculo alrededor del jugador, como la ulti de Helcurt pero más suave (penumbra, no negro total) | Elixir "ojo de búho" |
| Arenas y Mares | Dunas, costa tropical, manglares | **Lentitud de movimiento** en arena honda y barro; **calor** en las dunas a pleno sol | Elixir "paso firme"; plato o elixir de frescura |
| Reinos de Oriente | Bosque de bambú con niebla, picos de viento | **Aumento de enfriamiento (CD)** de las habilidades por la niebla espiritual | Elixir de claridad (propuesta) |

Reglas:

- Los efectos no bajan el daño ni la vida máxima: complican el juego (ver, moverse, aguantar), así el resultado sigue dependiendo de la habilidad.
- Se descartó desviar proyectiles por clima: no es factible.
- Los contrarrestos salen de la cocina y la alquimia, y se compran o venden en el Puerto libre.
- Encaja con el mundo vivo: el fuego derrite la nieve, el hielo apaga el calor y el viento despeja la niebla un rato.

## Economía

- **Dos monedas (decidido):** el **Oro**, que se gana jugando, y los **Diamantes**, que se compran con dinero real.
- **El Oro sirve para** comerciar armas y gemas entre jugadores, subir gemas de nivel y pagar servicios.
- **Los Diamantes sirven para** la tienda de apariencias, monturas, skins de arma y efectos.
- **Cambio de Diamantes por Oro:** permitido con un mercado oficial y regulado (decidido), como el de Guild Wars 2. El precio sale de la oferta y la demanda, no hay límite de gasto (decidido) y no se cambia directo entre jugadores. Contra el fraude: los Diamantes recién comprados esperan 72 h antes de poder cambiarse por Oro (para cubrir contracargos y tarjetas robadas), y las cuentas muy nuevas tienen un tope temporal. No es pay-to-win: pagar no da ninguna mejora exclusiva, no hay gemas "mejores" (dependen del contexto y del estilo) y todo lo que se compra con Oro se puede conseguir jugando. Es solo comercio. Además le quita el negocio a los vendedores de oro y a los bots.
- **Por dónde sale el Oro del juego (propuesta):** subir gemas de nivel, un impuesto del 5–10% en cada venta, rehacer el reparto de puntos de habilidad y la inscripción a eventos y a la arena. Viajar entre santuarios cuesta Oro (decidido), como los waypoints de Guild Wars 2: el costo sube con la distancia y con tu nivel, y tiene que ser bajo (cerca del 1–2% de lo que ganás en una hora, para que nadie prefiera ir caminando). Volver a la capital de tu facción y el buscador de mazmorras son gratis.

### Control de la inflación (propuesta)

Regla de fondo: **el Oro que entra al juego tiene que ser menor o igual al que sale.**

**Cerrar la canilla (cuánto Oro se crea):**

- Los monstruos sueltan poco Oro directo. El botín es sobre todo **materiales**, que se venden a otros jugadores. Eso mueve Oro de mano en mano, no lo crea.
- Los NPC no compran botín a precio fijo, salvo basura a precio mínimo. Comprar a precio fijo es una canilla infinita para los bots.
- Las misiones diarias y semanales dan una cantidad fija de Oro, con tope.

**Abrir el desagüe (por dónde sale):**

- **Impuesto del 5–10% en cada venta.** Como es un porcentaje, se ajusta solo cuando suben los precios.
- **Subir gemas de nivel** cuesta Oro y materiales.
- **El mercado de Diamantes tiene comisión:** parte del Oro de cada cambio se destruye.
- **Gastos voluntarios para los ricos:** tintes, base del clan, títulos, fuegos artificiales, decoración. Dan prestigio, no poder.
- **Mantenimiento de territorios** en la guerra de facciones.
- Rehacer el reparto de puntos de habilidad, e inscripción a eventos y a la arena.

**Vigilar y ajustar:**

- Medir el Oro total en circulación y un **índice de precios** (una canasta fija: materiales de gemas, gemas comunes, armas comunes). Si sube más de lo previsto, se ajustan los drops o los impuestos en el próximo parche.
- **El peor enemigo son los bots y los bugs que duplican Oro.** Una sola duplicación puede romper una economía. Por eso se registra cada movimiento de Oro (auditoría, como el registro de maestría de la base de datos).

## Curación y cocina

- **Fuera de combate (propuesta):** regeneración rápida, como en MLBB. Si pasás 5 segundos sin recibir daño, la vida se recupera. Nada de esperar sentado.
- **En combate (propuesta):** un frasco con 3 cargas y 20 segundos de enfriamiento, como el Estus de Dark Souls. Se recarga en los santuarios pagando Oro. En la arena y en la defensa de las Legendarias todos tienen las mismas cargas. No se puede spamear pociones como en Metin2.
- **Comida solo para PvE (decidido):** cocinás con ingredientes y la comida da mejoras por 30 minutos (resistencia al fuego, velocidad, regeneración). No funciona contra jugadores.
- **Los ingredientes salen de los monstruos (decidido)**, inspirado en el anime *Tragones y Mazmorras*: el monstruo que vencés es tu comida. Cada región y cada mazmorra tiene sus monstruos y sus platos; por ejemplo, un plato con el monstruo de fuego de la mazmorra da resistencia al fuego para ese mismo jefe.
- **La cocina es un oficio:** los ingredientes y los platos se comercian. Es otro motivo para recorrer el mundo y un desagüe de Oro (impuesto de venta, recarga del frasco).

## Oficios, grupos y roles

- **Seis oficios igual de importantes (decidido):** Cocinero (platos con monstruos), Joyero (gemas), Armero (apariencias de armas, escudos, armaduras y túnicas, y tintes), Alquimista (aceites elementales y cargas del frasco), Criador (monturas y mascotas) y Constructor (base del gremio, fortificaciones y asedio).
- **El oficio es libre y hay uno por personaje** (recomendado). Cambiarlo cuesta y se pierde el progreso, así que un gremio necesita los 6 en distintas personas.
- **Grupo de 6, uno por clase:** las mazmorras difíciles y las raids piden las 6 clases, con un momento para cada una. Las mazmorras normales solo piden roles mínimos.

**Comercio de oficios (decidido): cada oficio vende artículos o servicios.**

- **Artículos:** lo que fabrica (platos, gemas, apariencias, aceites, monturas, armas de asedio, muebles). Se vende en el mercado.
- **Servicios por encargo:** vos llevás los materiales y el artesano hace el trabajo. Ejemplos: el Joyero sube tu gema de nivel, el Cocinero cocina tus ingredientes, el Alquimista le pone aceite a tu arma, el Criador entrena tu montura, el Armero tiñe tu apariencia y el Constructor levanta o repara la base de un gremio.
- **Contrato con garantía (**decidido): el cliente publica el pedido con el pago y los materiales, que quedan retenidos en el servidor. El artesano lo acepta. Cuando entrega el trabajo, el servidor le paga; antes, no. Mientras tenga un contrato abierto, el artesano no puede aceptar otro. Propuesta: cada contrato tiene un plazo, y si vence sin entrega se cancela solo, el cliente recupera todo y el artesano pierde reputación. El artesano también puede cancelar antes, devolviendo todo. Nadie puede estafar a nadie.
- **Los oficios dependen unos de otros:** el Constructor hace los talleres de los demás, el Cocinero alimenta a las monturas del Criador, y así. Nadie se abastece solo.

**Equilibrio entre oficios (propuesta):** que ningún oficio quede de lado por ganar menos. Principio (decidido): el oficio se elige por diversión, no por economía. Todos ganan parecido y cada uno tiene su propia actividad: el Cocinero caza los monstruos de cada región, el Criador doma monturas salvajes (como en BotW), el Constructor va al frente de la guerra, el Joyero busca vetas de gemas, el Alquimista recolecta plantas y esencias elementales, y el Armero consigue metales, maderas, cueros, telas y tintes raros.

- **Demanda que se repite:** cada oficio vende algo que se consume o se renueva. Los platos se terminan, las armas de asedio se destruyen, los aceites se gastan, las gemas se suben en cada tramo. Los dos con más riesgo son los que venden bienes duraderos:
  - **Armero (antes Sastre):** vende tintes que se gastan y apariencias de temporada. Además fabrica apariencias de prueba (decidido): versiones temporales (por ejemplo, de 7 días) de las apariencias de la tienda de Diamantes. Si te gusta, comprás la permanente en la tienda. Sus apariencias propias, que son permanentes, no están en la tienda.
  - **Criador:** vende comida y entrenamiento para monturas, equipo de montura y mascotas que ayudan a recolectar. No solo la montura, que se compra una vez.
- **Dependencias cruzadas:** cada oficio necesita materiales de otros, así el Oro circula entre todos.
- **Encargos de la facción (equilibrador automático):** si un oficio gana menos o tiene pocos artesanos, la facción publica encargos que pagan más por sus productos, sobre todo en reputación y recompensas, no tanto en Oro nuevo.
- **Medir:** la ganancia promedio por hora de cada oficio. Si uno queda atrás, se ajusta en el próximo parche.
- **Lo que cuesta subir cada oficio es parecido:** el mismo tiempo y la misma dificultad para todos.

### Tanques y soportes

- **Buff de caza en solitario (decidido):** si no estás en grupo, el tanque y el soporte reciben una mejora automática contra monstruos (más daño y curación propia). Así suben de nivel a un ritmo parecido al de las clases de daño (objetivo: 85–90%). Solo funciona en PvE y se apaga apenas entrás en un grupo.
- **En grupo, cada uno cumple su rol:** la experiencia y la maestría cuentan también el daño que absorbés, lo que curás, lo que protegés y los controles que hacés, no solo el daño.
- **Otros incentivos:** recompensa extra en la cola para la clase que falta, un santuario de prueba para tanques, definitivas vistosas y reconocimientos al final de la mazmorra ("Muro del grupo", "Salvavidas").

## Guerra de facciones y temporadas

**Decidido:** el mundo está vivo y **se reinicia cada temporada**. La guerra de facciones es por el **control de santuarios**.

**El mapa (propuesta):**

- **Corazón de cada facción:** la capital y la región de inicio no se pueden conquistar. Los nuevos siempre tienen un lugar seguro.
- **Fronteras en disputa:** los santuarios entre facciones se pueden capturar. Hay frentes para los tramos 4 (nivel 46–60), 5 (61–75) y 6 (76–90), y en cada frente todos quedan al techo del tramo.

**Cómo se captura un santuario (propuesta):**

1. Romper las fortificaciones (con armas de asedio del Constructor).
2. Vencer al guardián del santuario.
3. Mantener la zona unos minutos contra los defensores.

Los defensores refuerzan con muros y torres, y los reparan después de cada ataque.

**Qué gana la facción que controla (propuesta, nada que dé poder en combate):**

- Viaje gratis o más barato a esos santuarios. El cobro de viaje de los demás va al tesoro de la facción, que se usa para fortificaciones.
- Más ingredientes y materiales en la región.
- Acceso con ventaja a las mazmorras y a los jefes de mundo de la zona.

**Cinco facciones, equilibrio (propuesta):**

- **Bonificación al que va perdiendo:** la facción con menos santuarios recibe más recompensa por capturar. Así nadie queda aplastado toda la temporada.
- **Bonificación a la facción con menos población** en la frontera.
- **Batallas en horario fijo y los fines de semana (decidido): los santuarios solo se pueden capturar sábados y domingos, en ventanas fijas en el horario del servidor (propuesta: una a la tarde y otra a la noche). De lunes a viernes es la semana de preparación: el Constructor fabrica asedio y fortifica, los oficios abastecen, los gremios planean y exploran el frente. Puede haber escaramuzas, pero no captura**s.

**Fin de temporada (propuesta):**

- El mapa vuelve al estado inicial, junto con las Legendarias.
- La facción ganadora recibe títulos y apariencias de prestigio, y en su capital se levanta un **monumento con los nombres** de quienes más aportaron.
- **Cada temporada trae un evento que cambia el mundo** (por ejemplo, una invasión del Abismo o una tormenta en Arenas y Mares), con zonas, monstruos e ingredientes nuevos.

### Rango de guerra (propuesta)

Como en MLBB, la meta de seguir jugando es **subir de rango**, no solo de nivel.

- **Rango personal por temporada**, con nombres propios de cada facción. Por ejemplo, en el Imperio: Recluta → Soldado → Sargento → Capitán → Comandante → Mariscal → Leyenda del Imperio (el equivalente a Mítico).
- **Se sube con puntos de mérito en la guerra**, y cuentan todos los roles: capturar, defender, matar, asistir, curar, aguantar, construir y reparar. El soporte y el Constructor suben igual que el asesino.
- **El rango no da poder.** Da apariencias, títulos y estandartes, y los rangos altos pueden marcar objetivos en el mapa para guiar a su facción.
- **Reinicio suave al cambiar de temporada**, como en MLBB: bajás algunos escalones, pero no volvés a cero.
- **Las batallas se siguen armando por tramo de nivel** (en un mapa abierto no se puede emparejar por rango). El emparejamiento por rango queda para la **arena** (1 vs 1 y 3 vs 3), con su propio rango por temporada.

### Medallas y títulos de guerra (decidido)

Al terminar cada batalla se premia a los mejores de cada categoría, como las medallas de MLBB. El aporte queda visible en el nombre.

| Categoría | Qué mide | Títulos (ejemplos, de menor a mayor) |
| --- | --- | --- |
| Bajas | Kills y asistencias | Cazador → Verdugo → Azote del frente |
| Daño | Daño a jugadores y a fortificaciones | Guerrero → Devastador → Furia de la guerra |
| Control | Tiempo de aturdimientos, ralentizaciones e interrupciones | Táctico → Domador de ejércitos → Maestro del campo |
| Curación | Curación y escudos efectivos (sin contar la curación de más) | Sanador → Gran Sanador → Santo del frente |
| Aguante | Daño absorbido y aliados protegidos | Escudo → Muralla → Bastión inquebrantable |
| Objetivos | Santuarios capturados y defendidos | Caballero → Conquistador → Leyenda |
| Obra | Asedio usado, muros levantados y reparados | Zapador → Ingeniero → Arquitecto de la guerra |

- **Por batalla:** medalla de oro, plata o bronce por categoría, y un **MVP de la batalla**. Cada medalla da puntos de mérito para el rango de guerra.
- **Los títulos se ganan juntando medallas** de esa categoría. Elegís cuál mostrar sobre tu nombre, junto al ícono de tu rango.
- **Se compara dentro del mismo frente y tramo.** No se suman números inflados: la curación de más no cuenta y las bajas se reparten con quienes asistieron.
- **Los títulos de rango máximo son por temporada** (por ejemplo, "Santo del frente · T3") y quedan para siempre en el perfil.

## Duelos y arenas (decidido)

- **No se puede atacar a alguien de tu facción**, salvo en un duelo pactado entre los dos.
- **Hay dos tipos de duelo:**
  - **Práctica:** sin nada en juego.
  - **Con apuesta:** cada uno pone su apuesta (Oro u objetos) y el servidor la retiene con un contrato con garantía, como en los oficios. Al terminar, el servidor le paga al ganador. *(Propuesta: solo Oro y objetos, nunca Diamantes, y sin apuestas de espectadores, para no acercarse a los juegos de azar con dinero real.)*
- **Dos lugares para pelear:**
  - **Mundo abierto:** se pelea donde están y se usa lo que haya alrededor (pasto para quemar, agua para el rayo, paredes para empujar).
  - **Arena:** también es mundo vivo, pero con un **mapa fijo**: siempre el mismo árbol, el mismo charco, la misma pared. Se aprende y se usa como estrategia, como un mapa de MOBA. Todo vuelve a su estado al empezar cada duelo.
- **Propuesta para las arenas:** que sean simétricas, con varias arenas que rotan por temporada. La arena con ranking (1 vs 1 y 3 vs 3) y la defensa de Legendarias se juegan ahí.

## PvP abierto y muerte

- **Decidido:** se puede atacar a jugadores de otras facciones en el mundo abierto, cualquier día.
- **Decidido:** al morir en PvP se cae parte del equipo (gemas y armas), según la suerte, y puede caer hasta el arma Legendaria.
- **Reglas del drop (decidido): solo se cae equipo cuando te mata alguien de otra facción, y solo si su nivel es igual o menor al tuyo. Si te mata alguien de más nivel, no se te cae nada. Zonas (decidido): las seguras (capital y región de inicio) no tienen PvP; en las normales se cae poco (propuesta: 1 gema al azar); en la frontera se cae más y hay muy poca probabilidad de perder la Legendaria (propuesta: 2–5%). La defensa de Legendarias en duelo sigue igual. Parte de lo que se cae se destruye (propuesta) y no pasa entero al que te mató. Matar a alguien de menor nivel te convierte en Proscrito (decidido): tu propia facción te puede atacar sin duelo (ver la conversación para los detalles**).

**Legítima defensa (decidido):** el que pega primero queda marcado como agresor contra esa persona durante 60 segundos (se renueva con cada golpe). Si el atacado lo mata, aunque el agresor sea de menor nivel, no hay infracción ni Proscrito. Excepción (decidido): si atacaste primero, aceptás el riesgo. Si te matan, se te cae equipo aunque te haya matado alguien de más nivel. Nadie se pasa de vivo.

## Endgame PvE (decidido)

Como el equipo no sube sin parar, el PvE necesita su propia escalera, igual que la guerra y la arena.

- **Dificultad escalonada**, al estilo Mítica+ de WoW: cada mazmorra tiene niveles +1, +2, +3… sin techo. Cada nivel suma vida a los enemigos y un **modificador** que cambia la pelea (más zonas avisadas, enemigos que explotan al morir, jefes más rápidos).
- **Contra reloj:** si terminás a tiempo, subís de nivel.
- **Ranking por temporada y títulos de PvE** (por ejemplo, "Conquistador del Abismo +20 · T3").
- **Gana la habilidad del grupo, no el equipo:** esquivar, interrumpir y coordinar las 6 clases.
- **Una raid nueva por temporada**, ligada al evento que cambia el mundo.
- **Cada mazmorra nueva trae su set de apariencia** (armas, armaduras, monturas). Las versiones más vistosas salen en los niveles más altos y no se compran: muestran hasta dónde llegaste. También deja materiales para el Armero.
- **Riesgo:** todo depende de que haya gente. Conviene tener pocos servidores bien llenos.

### Endgame casual (decidido)

El casual nivel 90 tiene cuatro cosas: la zona nueva de cada temporada para explorar, los niveles bajos de las mazmorras escalonadas, la guerra de a ratos (el mérito cuenta cualquier rol) y el sistema de Mentor.

**Sistema de Mentor:**

- **Se activa solo:** si estás en un grupo con jugadores de un tramo menor y la sincronización te baja, quedás como Mentor. Opcional: marcarte "disponible como mentor" en el buscador de mazmorras.
- **Juega bajado al nivel del contenido:** acompaña, no lleva de la mano.
- **Gana reputación de Mentor** cuando el nuevo avanza con él (primera mazmorra, sube de nivel, primer santuario capturado) y, sobre todo, con el "pulgar arriba" del nuevo al terminar.
- **Recompensas:** títulos (Guía, Mentor, Maestro de la facción), insignia, capa y apariencias de Mentor. Nunca maestría ni poder.
- **El nuevo gana** experiencia y botín extra cuando juega con un Mentor.
- **Contra las trampas:** no cuenta si el nuevo es de tu mismo dispositivo o red, solo suma cuando el nuevo avanza de verdad y hay un tope de reputación por semana.

## Imperio de la Luz: ciudades de inicio (decidido)

El Imperio tiene **dos ciudades de inicio, con 3 clases cada una**. Los dos grupos se encuentran cerca del nivel 10 con una misión en común.

- **Lumen, la capital (la fe y la espada):** Tanque (Guardia de primera línea), Luchador (Cazademonios) y Soporte (Sacerdotisa).
- **Sapientia, la ciudad del conocimiento (el ingenio y la técnica), al oeste, hacia el cañadón:** Mago (Electromante), Tirador (Artillera) y Asesino (**Agente secreto**: humo, garra arrojadiza y camuflaje como artilugios de espía).

Mapa del corazón del Imperio (1 × 1 km, en la demo de Godot): Lumen en el centro, cordillera nevada al norte, río y lago al este, bosque al este, cañadón al oeste y campos al sur. Tiene pasto alto para esconderse (se quema y se corta con espada), muros que bloquean el paso pero no los dash, y árboles que se rompen según el daño (los chicos vuelven a crecer a los 2 minutos y los medianos a los 5; los grandes no se rompen).

## Bestiario y comportamiento de monstruos (decidido)

El mundo se ordena por franjas de nivel, y cada monstruo tiene su hábitat y su costumbre, como en BotW y en *Mazmorras y tragones*. Varios se cocinan: lo que sueltan son ingredientes para el Cocinero.

| Franja | Dónde | Monstruos | Ingredientes |
| --- | --- | --- | --- |
| Nv 1–15 · animales | Praderas alrededor de las ciudades | Conejo cornudo, jabalí, lobo, oso pardo | Carne tierna, panceta de jabalí, zarpa de oso |
| Nv 15–35 · humanoides | Caminos, en empalizadas con arco de piedra | Bandido, arquero bandido, jefe bandido | — |
| Nv 35–45 · orcos y goblins | Fronteras, en empalizadas oscuras | Goblin, goblin hondero, orco, ogro | Hígado de ogro |
| Nv 45+ · cumbres | Montañas del norte, entre ruinas | Gólem de piedra, espectro, troll de las nieves | Musgo de gólem, grasa de troll |

**Percepción.** Cuando un monstruo te ve se llena un medidor de sospecha ("?"); al llenarse aparece "!" y ataca. De espaldas te ve menos, y en el pasto alto casi nada. Si te pierde de vista, va a buscarte al último lugar donde te vio, mira alrededor y vuelve a su campamento.

**Sigilo.** Golpear a un monstruo que no te vio o que duerme hace daño doble (ataque sigiloso).

**Campamentos.** Parte del grupo duerme junto al fuego; el vigía ve más lejos. El primero que te descubre da la alerta y despierta al resto.

**Costumbres por especie:**

- Conejo cornudo: huye, nunca ataca.
- Jabalí: neutral; solo pelea si lo atacás, embiste en línea y huye casi muerto.
- Lobos: cazan en manada, te rodean y entran de a uno; huyen heridos.
- Oso: territorial, solo ataca si te acercás mucho.
- Goblins: huyen cuando están heridos y escapan si cae el ogro del campamento.
- Gólem: duerme como roca hasta que lo pisás.
- Espectro: casi invisible de lejos, se teletransporta a tu alrededor.
- Troll: se regenera si dejás de pegarle; el fuego lo frena.

## Vetas de mineral (decidido)

Como en BotW, hay rocas con cristales que se rompen a golpes, con habilidades o con explosiones. Rinden minerales para el Alquimista, y los preciosos también le sirven al Joyero. Cada veta vuelve a aparecer a los 5 minutos y cualquiera la puede romper; no hace falta tener el oficio.

| Veta | Dónde | Minerales |
| --- | --- | --- |
| Piedra (gris) | En todo el reino | Pedernal, sal de roca (también para el Cocinero) |
| Azufre (amarilla) | Cañadón del oeste | Azufre, ámbar |
| Cristal (celeste, brilla) | Montañas del norte | Cuarzo, luminita |
| Preciosa (roja, brilla, muy rara) | Cumbres del norte | Rubí ígneo, zafiro helado, diamante (rarísimo) |

## Minerales, piedras y gemas (propuesta)

Funciona como los items de MLBB: **los minerales se tallan en piedras básicas (los componentes) y varias piedras se combinan en una gema final con su pasiva.** **El catálogo es uno solo para todo el juego y cualquiera se puede equipar cualquier gema o piedra (decidido)**, como en MLBB. Lo que cambia por facción es lo fácil o difícil que es conseguir cada una. Las 6 ranuras aceptan gemas finales o piedras básicas sueltas (más débiles y sin pasiva): a niveles bajos lo normal es andar con piedras incompletas, como cuando en MLBB llevás un componente a medio armar.

**Quién hace qué (propuesta):** el Alquimista talla los minerales en piedras básicas y el Joyero combina las piedras en gemas finales. Así los dos oficios se necesitan.

**Cada facción tiene algunos minerales y no todos.** Por eso en cada facción unas gemas son fáciles y otras difíciles: los minerales que faltan se consiguen en el Puerto libre o en las vetas extranjeras de la frontera, que se pelean en la guerra.

| Mineral | Dónde está en el Imperio de la Luz |
| --- | --- |
| Cuarzo solar | Praderas y montañas (abundante) |
| Cobre | Bosque del Este y praderas |
| Luminita | Montañas del norte |
| Cristal de hielo | Cumbres nevadas |
| Ámbar | Cañadón y vetas de plata (poco) |
| Azufre | Cañadón y desierto del oeste |
| Sal de roca | Playas del Lago Espejo |
| Rubí ígneo | No hay (viene de Tierras Salvajes, la frontera o el Puerto libre) |
| Obsidiana del vacío | No hay (viene de Abismo, la frontera o el Puerto libre) |
| Jade de viento | No hay (viene de Reinos de Oriente, la frontera o el Puerto libre) |
| Perla de marea | No hay (viene de Arenas y Mares, la frontera o el Puerto libre) |
| Turquesa | No hay (viene de Arenas y Mares, la frontera o el Puerto libre) |

**Catalizadores para subir de nivel** (hay en todas las facciones, uno por tramo): Nv 1 pedernal · Nv 2 hierro · Nv 3 plata · Nv 4 mithril · Nv 5 oricalco · Nv 6 estelarita. La gema mantiene su pasiva y gana stats.

### Piedras básicas (16)

⚠ = lleva un mineral que el Imperio no tiene.

| Piedra | Categoría | Receta | Efecto |
| --- | --- | --- | --- |
| Piedra de filo | Ataque | Cobre + Pedernal | +ataque físico |
| Piedra de mira | Ataque | Cuarzo solar + Cobre | +probabilidad de crítico |
| Piedra de furia | Ataque | Rubí ígneo + Azufre ⚠ | +velocidad de ataque |
| Piedra arcana | Magia | Luminita + Pedernal | +poder mágico |
| Piedra de eco | Magia | Cristal de hielo + Luminita | −enfriamiento de habilidades |
| Piedra del vacío | Magia | Obsidiana del vacío + Luminita ⚠ | +penetración mágica |
| Piedra de muralla | Defensa | Cuarzo solar + Pedernal | +defensa física |
| Piedra de vida | Defensa | Ámbar + Sal de roca | +vida máxima |
| Piedra de calma | Defensa | Perla de marea + Cuarzo solar ⚠ | +defensa mágica |
| Piedra de paso | Movimiento | Cobre + Ámbar | +velocidad de movimiento (poca) |
| Piedra de viento | Movimiento | Jade de viento + Pedernal ⚠ | +velocidad de movimiento |
| Piedra del cazador | PvE | Ámbar + Colmillo de monstruo | +daño a monstruos |
| Piedra de presa | PvE | Azufre + Sal de roca | +robo de vida contra monstruos |
| Piedra de guía | Soporte | Luminita + Cuarzo solar | +regeneración de energía |
| Piedra de amparo | Soporte | Perla de marea + Ámbar ⚠ | +curación y escudos que das |
| Piedra de temple | Soporte | Turquesa + Cobre ⚠ | +resistencia al control |

### Gemas finales (51, las mismas para todas las facciones)

MLBB tiene 57 items finales; acá hay 51 y se pueden sumar más. Las de Movimiento son botas: solo una.

| Gema | Categoría | Piedras | Stats | Pasiva | Dificultad en el Imperio |
| --- | --- | --- | --- | --- | --- |
| Hoja del alba | Ataque | filo + filo + mira | Ataque, crítico | Después de un crítico, tu próximo básico hace +20%. | Fácil |
| Ojo del tirador | Ataque | mira + filo | Ataque, crítico | Acertar la H1 desde lejos potencia el próximo básico. | Fácil |
| Furia carmesí | Ataque | furia + filo | Ataque, vel. de ataque | Cada básico al mismo objetivo da +3% de velocidad de ataque (hasta 5 veces). | Difícil (Rubí ígneo) |
| Cuchilla del ocaso | Ataque | filo + mira + furia | Ataque, penetración | +15% de daño a enemigos con menos del 40% de vida. | Difícil (Rubí ígneo) |
| Sed de sangre | Ataque | filo + vida | Ataque, vida | Robo de vida físico del 12%. | Fácil |
| Martillo de asedio | Ataque | filo + muralla + muralla | Ataque, defensa | +30% de daño a estructuras (guerra y asedio). | Fácil |
| Lanza del juicio | Ataque | furia + eco | Ataque, vel. de ataque | Después de una habilidad, tu próximo básico atraviesa en línea. | Difícil (Rubí ígneo) |
| Rompeescudos | Ataque | mira + muralla | Ataque, crítico | Tus golpes le sacan un 30% extra al escudo del enemigo. | Fácil |
| Daga de la bruma | Ataque | mira + viento | Crítico, velocidad | Al salir del pasto, tu primer golpe hace +25%. | Difícil (Jade de viento) |
| Ojo del vacío | Magia | arcana + vacío | Poder mágico, penetración | Tus habilidades queman un % de la vida del objetivo. | Difícil (Obsidiana del vacío) |
| Cetro del sol | Magia | arcana + arcana + mira | Poder mágico | Cada 6 s tu próxima habilidad deja una zona de luz que quema. | Fácil |
| Corona de escarcha | Magia | eco + arcana | Poder mágico, enfriamiento | Tus habilidades ralentizan un 15%. | Fácil |
| Tomo del eco | Magia | eco + eco | Enfriamiento | Acertar una habilidad le resta 1 s a las demás. | Fácil |
| Cristal de tormenta | Magia | arcana + eco + eco | Poder mágico, enfriamiento | Tus rayos saltan a un enemigo más. | Fácil |
| Velo del vacío | Magia | vacío + eco | Penetración, enfriamiento | +12% de daño mágico a objetivos con más del 50% de vida. | Difícil (Obsidiana del vacío) |
| Lámpara del erudito | Magia | arcana + guía | Poder mágico, energía | Mientras más lejos estés del objetivo, más daño mágico (hasta +15%). | Fácil |
| Grimorio sangrante | Magia | arcana + vida | Poder mágico, vida | Robo de vida con habilidades del 10%. | Fácil |
| Prisma solar | Magia | arcana + mira | Poder mágico, crítico | Las reacciones elementales (fuego, agua, rayo) que provocás hacen +15%. | Fácil |
| Coraza de espinas | Defensa | muralla + muralla | Defensa física | Devuelve parte del daño de los básicos. | Fácil |
| Égida del alba | Defensa | muralla + calma | Defensa física y mágica | Al bajar del 40% de vida ganás un escudo (cada 60 s). | Difícil (Perla de marea) |
| Corazón de roble | Defensa | vida + vida | Vida | Si no recibís daño por 5 s, regenerás un 2% de vida por segundo. | Fácil |
| Manto de calma | Defensa | calma + vida | Defensa mágica, vida | Los controles te duran un 20% menos. | Difícil (Perla de marea) |
| Bastión inmortal | Defensa | muralla + vida + calma | Vida, defensas | Al morir, revivís con el 20% de vida (cada 3 min). | Difícil (Perla de marea) |
| Cinturón del trueno | Defensa | muralla + vida | Vida, defensa física | Cada 4 s tu próximo básico hace daño extra según tus defensas. | Fácil |
| Yelmo del centinela | Defensa | muralla + temple | Defensa física, enfriamiento | Después de un control, ganás +30% de defensa por 2 s. | Difícil (Turquesa) |
| Coraza antigua | Defensa | muralla + filo | Defensa física, ataque | Al pegarle con una habilidad, el enemigo pierde un 8% de ataque por 2 s. | Fácil |
| Hielo dominante | Defensa | calma + eco | Defensa mágica, enfriamiento | Los enemigos cerca tuyo se curan un 30% menos. | Difícil (Perla de marea) |
| Sandalias del rayo | Movimiento | paso + guía | Velocidad, enfriamiento | Corrés más rápido después de usar la definitiva. | Fácil |
| Botas de guerrero | Movimiento | paso + muralla | Velocidad, defensa física | Recibir básicos te da más defensa física (hasta 5 veces). | Fácil |
| Botas firmes | Movimiento | paso + calma | Velocidad, defensa mágica | Los controles te duran un 30% menos. | Difícil (Perla de marea) |
| Botas arcanas | Movimiento | paso + arcana | Velocidad, penetración mágica | — | Fácil |
| Botas veloces | Movimiento | paso + furia | Velocidad, vel. de ataque | — | Difícil (Rubí ígneo) |
| Botas del viento | Movimiento | viento + viento | Mucha velocidad | Fuera de combate corrés un 20% más. | Difícil (Jade de viento) |
| Botas del eco | Movimiento | paso + eco | Velocidad, enfriamiento | — | Fácil |
| Sello del cazador | PvE | cazador + filo | Ataque, vel. de ataque | Cada monstruo que matás te devuelve un 5% de vida. | Fácil |
| Piedra matajefes | PvE | cazador + cazador | Ataque | +15% de daño a jefes de mazmorra y de mundo. | Fácil |
| Ojo del guardián | PvE | cazador + vida | Vida, defensa | Generás el doble de amenaza. | Fácil |
| Coraza de la cripta | PvE | presa + muralla | Defensa | Recibís un 15% menos de daño de monstruos. | Fácil |
| Diente del gourmet | PvE | cazador + presa | Ataque | Los monstruos sueltan ingredientes con +25% de probabilidad. | Fácil |
| Martillo del minero | PvE | cazador + muralla | Ataque | Rompés vetas y árboles el doble de rápido. | Fácil |
| Brújula del explorador | PvE | presa + paso | Velocidad | +15% de velocidad en el mundo abierto (no cuenta en PvP). | Fácil |
| Estandarte de guerra | Soporte | guía + filo | Ataque, energía | Los aliados cerca tuyo hacen un 6% más de daño. | Fácil |
| Lazo protector | Soporte | amparo + vida | Vida, curación | Tus curas y escudos rinden un 20% más. | Difícil (Perla de marea) |
| Marca del guía | Soporte | guía + temple | Energía, resistencia al control | El enemigo que controlás queda marcado: tus aliados le pegan un 8% más. | Difícil (Turquesa) |
| Pluma del rescate | Soporte | amparo + paso | Curación, velocidad | Si curás a un aliado por debajo del 30%, también le das un escudo. | Difícil (Perla de marea) |
| Campana del santuario | Soporte | amparo + guía | Curación, energía | Al usar tu definitiva, los aliados cerca se limpian de controles. | Difícil (Perla de marea) |
| Lámpara del peregrino | Soporte | guía + guía | Energía, enfriamiento | Los aliados cerca recuperan sus habilidades un 10% más rápido. | Fácil |
| Velo de bruma | Soporte | temple + calma | Resistencia al control, defensa mágica | Los aliados cerca siguen ocultos en el pasto después de su primer ataque. | Difícil (Perla de marea, Turquesa) |
| Lanza del eclipse | Ataque·Magia | filo + arcana | Ataque, poder mágico | Alternar básico y habilidad potencia el siguiente golpe un 10%. | Fácil |
| Corona invernal | Defensa·Magia | muralla + eco | Defensas, enfriamiento | Te congelás: inmune a todo por 2 s (cada 2 min). | Fácil |
| Sable del cielo | Ataque·Magia | filo + mira + arcana | Ataque, poder mágico | Tus golpes ejecutan a enemigos con menos del 8% de vida. | Fácil |

**Lo que deja esto:** el Imperio arma fácil defensa física, vida, magia arcana y de enfriamiento, crítico y PvE; le cuestan la velocidad de ataque, la penetración mágica, la defensa mágica, las botas del viento y el soporte de curación. Cada facción va a tener su perfil.

## Biomas y flora (decidido)

Como las regiones de Hyrule, cada bioma tiene su flora y sus vetas. La flora se junta y vuelve a crecer a los 3 minutos; sirve para cocinar, para la alquimia o para las dos cosas.

| Bioma | Flora | Vetas |
| --- | --- | --- |
| Praderas centrales | Hierba dulce (cocina), hierba de vida (alquimia), bayas silvestres (cocina), trigo silvestre (cocina) | Piedra, cobre, cuarzo solar |
| Bosque del Este | Hongo del bosque (cocina), hongo luminoso (alquimia), bayas, hierba de vida | Cobre |
| Campos del Sur | Zanahoria silvestre, calabaza, trigo, hierba dulce (cocina) | Piedra, cuarzo solar |
| Cañadón rojo | Pimiento ardiente (cocina y alquimia), fruta de cactus (cocina) | Piedra, azufre |
| Desierto de Arena Blanca | Fruta de cactus, pimiento ardiente | Azufre, sal |
| Playas del Lago Espejo | Coco (cocina), alga del lago (cocina y alquimia) | Sal |
| Montañas del norte | Menta glacial (cocina), hongo del bosque | Cuarzo solar, luminita |
| Cumbres nevadas | Flor de escarcha (alquimia), menta glacial | Cristal de hielo, mithril |

Hierro, plata y las vetas extranjeras dependen de la franja de nivel. Los golpes pesados y las explosiones rompen las vetas al doble y la magia a la mitad. Cuando se sumen las otras facciones, cada una tiene sus propios biomas (por ejemplo, Arenas y Mares con costas de perla y turquesa).

## Densidad del mundo (decidido)

Como en BotW, cada 30–60 segundos de caminata tiene que aparecer algo que hacer o que mirar, y desde los lugares altos se tienen que ver varios puntos llamativos a la vez.

- **Santuarios:** un haz de luz los marca de lejos hasta que los descubrís; después sirven de viaje rápido desde el mapa.
- **Cofres:** uno en cada campamento, que se abre al vaciarlo, y otros escondidos.
- **Vetas de mineral, posadas con establo, fogatas de viajeros para cocinar, puentes, carteles y arcos de piedra** como puntos de referencia.
- **Vida ambiente:** bandadas de pájaros y viajeros (mercader, peregrina, cartógrafo, cazadora) que van y vienen por los caminos.

## Menú (decidido)

Estilo BotW: fondo oscuro, pestañas arriba, la grilla de objetos a la izquierda con el seleccionado marcado en dorado, el héroe girando en el centro sobre un pedestal, tus stats a la derecha y la descripción del objeto abajo con sus acciones. El juego se pausa mientras está abierto.

- **Armas:** el arma que llevás y su ataque básico.
- **Equipo:** las 6 piezas con lo que tienen engarzado. Tocás una pieza y elegís qué gema o piedra le ponés.
- **Gemas:** tus gemas y piedras listas para engarzar.
- **Oficio:** las herramientas y acciones de tu oficio (cocinar, tallar, combinar, forjar, domar, construir).
- **Materiales:** minerales.
- **Comida:** ingredientes y flora.

Pendiente: una pestaña de Objetos clave (llaves, mapas, reliquias) y la de Apariencias (guardarropa).

## Oficios en el juego (decidido)

**Una cuenta normal elige un oficio; la cuenta GM tiene todos.** Cada oficio trae su herramienta, tiene un lugar donde trabaja y sus propias acciones, como la cocina de BotW pero para los seis.

| Oficio | Herramienta | Dónde | Acciones |
| --- | --- | --- | --- |
| Cocinero | Olla de campaña | En una fogata | Cocina hasta 5 ingredientes: el tipo que más hay le pone nombre al plato, la curación se suma y los efectos también (dos efectos distintos se anulan). Efectos: picante (+ataque), fuerte (+defensa), veloz (+velocidad), luminoso (−enfriamiento), revitalizante (regenera vida) y curativo. Solo PvE. |
| Alquimista | Mortero | En cualquier lado | Talla minerales en piedras básicas; destila aceite de fuego, aceite de rayo y cargas del frasco. |
| Joyero | Lupa | En cualquier lado | Combina piedras en gemas y las sube de nivel. Con la lupa siente las vetas cercanas. |
| Armero | Martillo de forja | En la forja de una ciudad | Forja apariencias de armadura y accesorio; la gema engarzada no se toca. Tiñe (pendiente). |
| Criador | Lazo y silbato | En el campo | Doma caballos salvajes con verduras y los llama para montar. Más adelante: entrenar y criar mascotas. |
| Constructor | Caja de herramientas | Fuera de las ciudades | Construye fogatas y empalizadas con madera y piedra. Más adelante: base del gremio, fortificaciones y asedio. |

**Lo que puede hacer cualquiera:** comer crudo y asar un ingrediente en una fogata (cura más que crudo). Los platos con efecto son del Cocinero, y los demás se los compran.

**Cambiar de oficio:** por definir (por ejemplo, con un costo o una espera).

## Equilibrio de oficios y clima

**Regla (decidido):** cada oficio aporta en tres frentes (algo de poder, algo de comodidad y algo de estética), cada uno en su terreno, para que se elija por gusto y no porque uno sea más útil.

| Oficio | Poder | Comodidad | Estética |
| --- | --- | --- | --- |
| Joyero | Gemas | Lupa para encontrar vetas | Gemas con brillo especial |
| Alquimista | Piedras, aceites, frascos | Antídotos | Efectos de color para habilidades |
| Cocinero | Platos con buffs (PvE) | Protección contra el clima | Banquetes de gremio |
| Armero (propuesta) | Engarces: la pieza decide el nivel de gema que acepta (1 a 6) | Reparar y mejorar piezas | Apariencias y tintes |
| Criador (propuesta) | Monturas de guerra con stats y mascotas útiles | Caballos rápidos; perro que encuentra cofres y vetas | Pelajes raros |
| Constructor (propuesta) | Asedio y fortificaciones en la guerra | Campamentos (fogata y cama que sirven de punto de reaparición) | Casas y muebles |

**Engarces del Armero (propuesta):** la armadura sigue sin dar stats, pero cada pieza tiene un nivel de engarce del 1 al 6, y una gema solo entra en una pieza con engarce igual o mayor. En cada tramo todos necesitan al Armero. La tienda vende apariencias que se ponen encima de cualquier pieza; el engarce solo lo hace el Armero.

**Clima (decidido):**

- No hay trajes con resistencia: la armadura es solo apariencia.
- La protección contra el frío o el calor viene de una gema de PvE (permanente, pero ocupa una de las 6 ranuras) o de un plato del Cocinero (temporal, se gasta, deja las ranuras libres).
- El clima molesta pero no bloquea: sin protección perdés vida de a poco o vas más lento.
- Las zonas se ponen más duras en cada tramo; en las extremas no alcanza con una sola fuente de protección.

**Aclimatados (decidido):** en el territorio de tu facción no sufrís el clima de las zonas duras. En las zonas extremas de tu territorio tenés ventaja pero no total: el clima te afecta menos que a un extranjero, y el Cocinero sigue sirviendo. En territorio enemigo el clima te pega entero. En la frontera y en el Puerto libre nadie juega de local. Así defender tiene ventaja y atacar exige prepararse.

## Mapa del mundo (decidido)

Las cinco facciones rodean un **Mar Interior**. En el centro está la isla del **Puerto libre**, el lugar neutral de comercio entre facciones. Al norte está el **Océano Exterior** y al sur el **Estrecho de los Mares**. Cada facción tiene una capital tierra adentro o en la costa, y un puerto sobre el Mar Interior.

| Facción | Ubicación | Capital | Otra ciudad / puerto | Regiones |
| --- | --- | --- | --- | --- |
| Imperio de la Luz | Noroeste | Lumen (puerto sobre el Mar Interior) | Sapientia | Praderas de la Luz, Desierto del Oeste, Cumbres Nevadas |
| Tierras Salvajes | Norte | Garraviva | Bahía Brasa | Campos Volcánicos, Bosque Tóxico |
| Reinos de Oriente | Este | Tenkai | Jinhai | Bosque de Bambú, Picos de Viento |
| Arenas y Mares | Sur y sudeste | Dunaria | Solmar | Dunas Doradas, Manglares |
| Abismo | Sudoeste | Umbral | Cenizal | Grieta del Vacío, Tierra Quemada |

### Biomas y efecto del clima en extranjeros (decidido)

Los locales están aclimatados a su territorio; en las zonas extremas tienen ventaja pero no total. Los extranjeros sufren el efecto de la facción.

| Facción | Biomas | Efecto en extranjeros |
| --- | --- | --- |
| Imperio de la Luz | Pradera, bosque templado, glaciar y tundra en el noroeste, desierto al oeste | Frío |
| Tierras Salvajes | Bosque tóxico (65 %), campos volcánicos en la cordillera, algo de selva | Veneno y calor |
| Reinos de Oriente | Bosque de bambú (58 %), bosque húmedo, praderas, picos de viento | Aumento del enfriamiento de habilidades |
| Arenas y Mares | Dunas (64 %), sabana, manglares y costa tropical en todo el borde | Lentitud y calor |
| Abismo | Tierra quemada (63 %), grieta del vacío en manchas grandes, algo de desierto | Oscuridad |

**Cómo protegerse (propuesta):** cada efecto se contrarresta con un plato del Cocinero, una gema de PvE (que ocupa una ranura) o un preparado del Alquimista.

| Efecto | Plato del Cocinero | Del Alquimista |
| --- | --- | --- |
| Frío | Picante (pimiento ardiente) | — |
| Calor | Fresco (menta glacial) | — |
| Veneno | — | Antídoto (hierba de vida + sal de roca) |
| Aumento del enfriamiento | Luminoso (hongo luminoso) | — |
| Lentitud | Veloz (bayas o zanahoria) | — |
| Oscuridad | — | Farol de luminita (luminita + ámbar) |

**Escala (decidido):** el mapa es el plano y se multiplica por 4. Cada facción mide unos 4 km y el mundo entero unos 10 km, parecido a Hyrule pero repartido en cinco reinos. Se construye de a una facción, empezando por el Imperio de la Luz.

## Imperio de la Luz: el plano (decidido)

Unos 14 km² (la escala ×4 del mapa del mundo). Limita al norte con el Océano Exterior, al noreste con las Tierras Salvajes, al este con el Mar Interior y al sur con el Abismo.

&#91;image: Imperio de la Luz: mapa general con biomas, ciudades, pueblos, mazmorras y torre\]

&#91;image: Imperio de la Luz: franjas de nivel, campamentos de monstruos y mazmorras\]

&#91;image: Imperio de la Luz: 24 santuarios y la Torre del Imperio\]

**Regiones:** Praderas de la Luz (el centro), Bosque del Este, Cumbres Nevadas (glaciar, tundra y taiga a lo largo del norte), Cañadón, Desierto del Oeste, humedal en la costa noroeste y Llanos del Sur en la frontera con el Abismo.

**Ciudades y pueblos:**

- **Lumen**, la capital, puerto sobre el Mar Interior.
- **Sapientia**, la ciudad del conocimiento, al pie del cañadón.
- Pueblos: **Vado del Alba** (sobre el camino real entre las dos ciudades), **Robledal** (al pie de las cumbres), **Pozo Blanco** (en el desierto), **Atalaya del Sur** (cerca de la frontera con el Abismo) y **Muelle del Espejo** (en la península del Mar Interior).

**Mazmorras:**

| Mazmorra | Dónde | Nivel |
| --- | --- | --- |
| Catacumbas de la Luz | Noreste, cerca de las Tierras Salvajes | 16–30 |
| Ruinas del Sol Hundido | Punta suroeste del desierto | 31–45 |
| Fortaleza de la Brecha | Frontera con el Abismo | 46–60 |
| Cripta del Glaciar | Cumbres Nevadas | 61–75 |

**Viaje:** 24 santuarios (teletransporte y prueba) repartidos por todo el reino y la **Torre del Imperio** en las Cumbres Nevadas, que revela el mapa de la región. El camino real une Sapientia, Vado del Alba y Lumen; hay caminos secundarios a cada pueblo y senderos a las mazmorras.

**Franjas de nivel:** 1–15 animales (alrededor de Lumen y Sapientia y en el centro), 16–35 bandidos (desierto norte, Robledal, Muelle del Espejo), 36–45 orcos y goblins (sur y desierto), 46–60 cumbres y frontera, y una franja nueva, **61–75 alta montaña**, en lo más alto de las Cumbres Nevadas.

**Torre (decidido):** la Torre del Imperio se movió al pie de las Cumbres Nevadas, sobre Robledal (zona de nivel \~18), con vista a todo el reino. Así la usa un jugador nuevo, como la primera torre de BotW.

**Alcance de la región (decidido, comparado con WoW):** el Imperio mide como 5 o 6 zonas de WoW Classic. El problema no es el espacio sino la densidad de contenido entre los niveles 16 y 60. Por eso la región propia cubre bien del 1 al 45; del 46 en adelante el contenido es compartido: frentes de guerra, frontera, Puerto libre, jefes de mundo y raids.

**Corazón y frentes (decidido):** el Corazón del Imperio (unas 3 cuartas partes del reino, con Lumen, Sapientia y los pueblos) no se puede conquistar. Hay dos franjas disputables a lo largo de la frontera: el Frente del Abismo (Llanos del Sur) y el Frente de los Volcanes (noreste, contra las Tierras Salvajes). De los 24 santuarios, 5 son disputables: 4 frente al Abismo y 1 frente a las Tierras Salvajes.

**Puntos de misiones nuevos (propuesta):** para llenar los niveles 16 a 45 se suman el Campamento de la Veta (minería, en el Cañadón) y el Puesto del Guardabosques (Bosque del Este, camino a las Catacumbas). Ya hay 9 asentamientos conectados por caminos.

**Vetas en el mapa (decidido):**

| Mineral | Dónde |
| --- | --- |
| Cuarzo solar | Praderas (2) y montaña (1) |
| Cobre | Bosque del Este y praderas |
| Luminita | Montañas del norte (2) |
| Cristal de hielo | Glaciar de las Cumbres (2) |
| Ámbar | Cañadón (escaso) |
| Azufre | Cañadón y Desierto del Oeste |
| Sal de roca | Salinas en la costa del Mar Interior y en la costa noroeste |
| Catalizadores | Pedernal (nv 1) en praderas, hierro (nv 2) en Robledal y Bosque del Este, plata (nv 3) en el Cañadón, mithril (nv 4) en el Frente del Abismo, oricalco (nv 5) en la alta montaña |

El estelarita (nv 6) no está en el Imperio: es del contenido compartido del tramo 76–90.

**Recursos para oficios (propuesta):** pimiento ardiente en el desierto, menta glacial en las laderas de las Cumbres, hierba de vida en praderas y humedal, hongo luminoso en el Cañadón y el Bosque del Este, bayas en el Bosque del Este, huertas de zanahoria en Vado del Alba, madera en Robledal y el Bosque del Este, y lana y cuero en los pastizales.

**Jefe de mundo (propuesta):** el Coloso de Ámbar, un gólem gigante que duerme en el fondo del Cañadón (nivel 65–75). Aparece con horario, pide grupos grandes y deja ámbar y plata.

**Santuarios (decidido):** cada santuario es, por fuera, un punto de viaje rápido que se activa al llegar, como en BotW. Por dentro es una instancia personal: se entra solo o con el grupo, así nadie arruina el acertijo ni roba el premio. La primera vez que se completa da un **Orbe de Luz**; con 4 orbes se cambia una mejora chica a elegir (por ejemplo +1 carga de poción o un poco más de aguante). Con 24 santuarios son 6 mejoras como máximo: se notan, pero no rompen el equilibrio.

**Tema del Imperio, acertijos de luz:** cada facción tiene su propio estilo de acertijos. El del Imperio son haces de luz, espejos, prismas y sombras, y se resuelven con las habilidades del jugador: un skillshot a un espejo lo gira, el cuerpo corta un haz, una habilidad de fuego enciende un cristal. Así el acertijo también enseña a apuntar.

| Tipo | Cant. | Qué es |
| --- | --- | --- |
| Tutorial («la Meseta») | 4 | Cerca de Lumen. Enseñan a apuntar, esquivar, usar el contrarresto de clima y trepar o planear |
| Acertijo de luz | 10 | Espejos, prismas, sombras, peso y cristal de hielo que refracta |
| Prueba de combate | 4 | Una pelea con una mecánica: esquivar en patrón, pegar solo por la espalda, etc. |
| Prueba de clima | 2 | Una en el glaciar y otra en el desierto; sin el contrarresto no se llega al final |
| Grupal | 2 | Necesitan 2 jugadores (uno en cada palanca o espejo); dan un orbe a cada uno |
| Oculto | 2 | La entrada está escondida y se encuentra con una pista del mundo, como los santuarios de misión de BotW |

**Santuarios disputables:** el acertijo de adentro es igual a los demás. Cambia el viaje rápido: si el Abismo controla ese frente, los jugadores del Imperio no pueden teletransportarse ahí, pero el enemigo sí. Por eso conviene defenderlos.

**Contra las soluciones en internet:** el desafío pesa más en la ejecución (apuntar bien, tiempo justo) que en la adivinanza, y cada acertijo tiene 2 o 3 variantes de posición que salen al azar.

**Los 24 santuarios del Imperio (decidido):**

| Nombre | Tipo | Dónde | Qué hay adentro |
| --- | --- | --- | --- |
| del Primer Destello | Tutorial | Bosque, al oeste de Lumen | Apuntar: disparar a cristales para abrir puertas |
| del Paso Ligero | Tutorial | Bosque del Este | Esquivar: pasillo de haces que se mueven |
| de la Brasa y la Escarcha | Tutorial | Praderas, junto a Vado del Alba | Usar el contrarresto de clima: una sala fría y una caliente |
| del Ala Blanca | Tutorial | Praderas del sur, junto al lago | Trepar y planear |
| del Espejismo | Acertijo | Desierto, junto a Pozo Blanco | Reflejos falsos: encontrar el espejo verdadero |
| de la Lente Rota (disputable) | Acertijo | Llanos del Sur | Juntar trozos de lente para concentrar el haz |
| del Reloj de Sol | Acertijo | Desierto del norte | Mover el sol para que la sombra marque la hora justa |
| de las Sombras Largas | Acertijo | Bosque central | Caminar solo por la sombra; la luz quema |
| del Prisma Roto | Acertijo | Cañadón | Separar un haz en colores para abrir 3 puertas |
| del Cristal Helado | Acertijo | Tundra, junto a la Torre | El hielo refracta; derretirlo cambia el ángulo |
| de los Tres Espejos | Acertijo | Praderas del norte | Girar 3 espejos con skillshots |
| de la Balanza Dorada (disputable) | Acertijo | Llanos del Sur | Peso y contrapeso para subir o bajar espejos |
| del Faro Hundido | Acertijo | Desierto del sur | Encender un faro piso por piso |
| de la Aurora | Acertijo | Taiga del norte | Luz que cambia de color con el tiempo |
| de la Guardia del Ocaso (disputable) | Combate | Desierto, frontera oeste | Guardián que solo recibe daño cuando está iluminado |
| del Centinela (disputable) | Combate | Bosque, frente del Abismo | Torreta de luz: acercarse cubriéndose |
| de la Llama Vigía (disputable) | Combate | Noreste, frente de los Volcanes | Pelea con fuego en el piso, en patrón |
| del Juicio Blanco | Combate | Glaciar del este | Duelo contra un caballero de luz (golpe por la espalda) |
| de la Ventisca Eterna | Clima | Cumbre del glaciar | Frío extremo: sin contrarresto no se llega |
| del Sol Implacable | Clima | Desierto profundo del oeste | Calor extremo con zonas de sombra |
| de los Dos Haces | Grupal | Praderas, junto a Atalaya del Sur | Dos jugadores dirigen dos haces a la vez |
| del Eclipse | Grupal | Tundra, junto a la Torre | Uno tapa la luz y el otro cruza |
| del Bosque Velado | Oculto | Taiga del norte | La entrada aparece solo con la luz del amanecer |
| de la Grieta Azul | Oculto | Glaciar del oeste | Se entra por una grieta en el hielo; la pista la da un ermitaño |

**Densidad del Imperio (medido en el mapa):** desde cualquier punto hay algo a menos de 170 m en la mitad del territorio (unos 25 s a pie) y a menos de 300 m en el 90 % (unos 45 s). En santuarios por km² está a la par de BotW (unos 1,7 por km²).

**Lugares de relleno (propuesta):** para tapar los huecos más grandes se agregaron las Ruinas de la Vieja Calzada y el campamento de Saqueadores del desierto (nv 40) en el desierto del suroeste, la Torre derruida del Alba en los Llanos del Sur (punto de evento) y el Mirador de la Llama en el noreste (vista y cofre escondido).

**Mini-secretos (propuesta):** como las semillas de kolog de BotW, una capa de 60 a 80 secretos chicos sin ícono en el mapa: una piedra que brilla, un cristal para disparar, un cofre en un techo, un mirador. Dan monedas o materiales chicos, nunca orbes, para no competir con los santuarios.

**Falta:** definir la capa de mini-secretos en detalle, los eventos en los caminos y el estilo de acertijos de las otras cuatro facciones.

**Falta definir:** qué servicio hay en cada ciudad y pueblo (armería, mercader, almacén, establo, tablón de encargos, maestros de oficio), de dónde sale cada arma común, la cadena de misiones de la facción y los eventos en los caminos.

## Mazmorras con estrategia (decidido)

**Regla:** la mazmorra se gana entendiéndola, no con más nivel ni mejores gemas. Un equipo fuerte que juega mal pierde. Funciona con grupos chicos, así que no depende de que haya mucha gente conectada.

**Lo que no queremos (lo que falla en Metin2):**

- Pasar el tiempo buscando drops o llaves para poder entrar.
- Romper piedras para juntar un buff y que el jefe sea solo una prueba de stats.
- Tanquear y pegar sin pensar, donde lo único que importa es no morirse.

**Cómo se logra:**

- **Elementos y mundo vivo:** el fuego quema pasto y madera, el agua conduce el rayo, el hielo se derrite. Los puzles y los jefes usan esas reglas, como en BotW.
- **Skillshots de verdad:** jefes con puntos débiles que hay que acertar, escudos que solo rompe una habilidad bien apuntada y ataques telegrafiados que hay que esquivar.
- **Roles con trabajo propio:** interrumpir a tiempo, controlar a los monstruos chicos, llevar la luz o la llave, curar en el momento justo. No es solo "el tanque recibe y el resto pega".
- **El terreno:** pasto para esconderse, muros que los dashes atraviesan, columnas y árboles que se rompen.
- **Sigilo:** salas donde conviene no despertar a los monstruos, que duermen y dan la alarma.
- **Más de un camino:** rutas cortas y peligrosas o largas y seguras, y secretos opcionales.
- **Se entra sin llaves ni farmeo previo.** La recompensa viene por terminarla y por cómo la jugaste. Sigue la escalera tipo Mítica+ con sets de apariencia por mazmorra.

**Mazmorras del Imperio:**

| Mazmorra | Nivel | Mecánica central |
| --- | --- | --- |
| Catacumbas de la Luz | 16–30 | Espejos y rayos de luz: girar espejos para abrir puertas y debilitar a los no-muertos. El jefe solo es vulnerable cuando recibe luz. |
| Ruinas del Sol Hundido | 31–45 | Arena que tapa y destapa pasillos y trampas de calor. El grupo se divide para activar mecanismos al mismo tiempo. |
| Fortaleza de la Brecha | 46–60 | Defensa por oleadas contra el Abismo: levantar barricadas, cuidar puntos y decidir qué muro sacrificar. Encaja con el Constructor. |
| Cripta del Glaciar | 61–75 | Frío que se acumula si te quedás quieto, hielo que patina y fuego para abrir paso; el agua derretida conduce los rayos del jefe. |

**Tamaño del grupo (decidido):** crece con el nivel. Propuesta de números: 3 jugadores en 16–30, 4 en 31–45, 5 de 46 en adelante y raids de 8 a 10 cuando llegue el tramo 76–90.

**Roles (decidido):** no se exige ningún rol para entrar. Al armar el grupo, el juego recomienda los roles que faltan según el tipo de mazmorra (por ejemplo: "esta mazmorra tiene muchos controles: conviene un Soporte").

**Inspiración: el Templo del Agua de Ocarina of Time (decidido).** Es la mazmorra que más le costó a David, y la idea es tomar lo bueno sin lo tedioso:

- **Lo bueno:** la mazmorra entera cambia de estado (subir o bajar el agua abre y cierra caminos) y hay que pensar en 3D dónde ir. El duelo contra Link Oscuro, una sombra que copia lo que hacés, es inolvidable.
- **Lo que evitamos:** volver mil veces sobre lo mismo, perderse sin saber qué falta y cambiar de equipo en un menú a cada rato. Para eso: un mapa claro de la mazmorra, indicadores visibles del estado (por ejemplo, el nivel del agua), atajos que se abren al avanzar y, en grupo, cada jugador controla una parte del mecanismo.
- **Dónde va:** las **Ruinas del Sol Hundido**, en la punta suroeste junto al mar, pueden ser el "templo del agua" del Imperio: ruinas medio hundidas donde la marea sube y baja, mezclada con la arena del desierto. Y la sombra que copia a un jugador puede ser el jefe de las **Catacumbas de la Luz**, que ya juegan con luz y espejos.

**Separarse y juntarse (decidido):** la estrategia está en organizarse. No hace falta que el grupo ande siempre junto: hay partes donde conviene separarse (cada uno activa un mecanismo, cubre una entrada o sigue un camino distinto al mismo tiempo) y otras donde hay que juntarse porque solo no se puede (un jefe que necesita varios roles a la vez, una puerta que se abre entre varios, una oleada que nadie aguanta solo). El diseño de cada mazmorra alterna los dos momentos, y para lograrlo hay que hablar y repartirse.

**Que siga siendo un reto aunque se repita (decidido):**

- **Acertijos que cambian en cada entrada:** las reglas son las mismas, pero cambia el orden (qué espejos girar, por dónde sube la marea, qué mecanismo abre qué puerta). Entendés cómo funciona, pero tenés que resolverlo cada vez.
- **Que pensar no alcance:** además de saber la solución, hay que coordinar y ejecutar bajo presión (monstruos encima, tiempo límite).
- **Variantes en la escalera Mítica+:** cada nivel suma una regla nueva (oscuridad, agua que sube más rápido, enemigos que copian).
- **Premiar el descubrimiento:** la primera vez que tu grupo la resuelve deja una recompensa especial (título o apariencia), y los secretos opcionales cambian de lugar.

**Preparación: consumibles y equipo (decidido).** Cada mazmorra pide ir preparado, como en BotW, pero es preparación, no prueba de stats: sin lo adecuado se puede pasar, pero cuesta mucho más. Eso le da trabajo a todos los oficios.

| Mazmorra | Conviene llevar |
| --- | --- |
| Catacumbas de la Luz | Faroles de luminita (Alquimista) para las salas oscuras; platos luminosos (Cocinero) para tener las habilidades listas cuando el jefe recibe luz |
| Ruinas del Sol Hundido | Platos frescos contra el calor; cargas del frasco; gemas de Movimiento para cruzar antes de que suba la marea |
| Fortaleza de la Brecha | Materiales del Constructor para barricadas; aceite de fuego contra las criaturas del Abismo |
| Cripta del Glaciar | Platos picantes y gemas de resistencia al frío; aceite de fuego para derretir hielo (con cuidado del agua y los rayos) |

## Estilos del Imperio de la Luz: de Inicial a Legendaria (propuesta)

30 estilos: 6 clases × 5 rarezas. El estilo sale de facción + clase + rareza del arma, y la rareza sube la complejidad: Inicial es fácil de aprender y Legendaria pide mucha habilidad. Cada estilo toma la *fantasía* de un héroe de MLBB como referencia, pero las habilidades y los nombres son propios (excepto los 6 iniciales, que todavía usan nombres parecidos a los de MLBB y conviene renombrar si algún día se muestra en público).

### Tanque · espada y escudo

| Rareza | Estilo (referencia) | Pasiva | H1 | H2 | H3 | Definitiva |
| --- | --- | --- | --- | --- | --- | --- |
| Inicial | Guardia de primera línea (Tigreal) | Bloqueo | Onda de choque | Carga de escudo | Muralla | Implosión |
| Común | Carcelero (Franco) | Grillete: lo que controlás no puede usar dash por 2 s | Cadena de luz: engancha y te trae al enemigo | Golpe de pomo: golpe corto que ralentiza | Postura firme: −30% de daño y no te empujan | Celda solar: jaula de 3 s; solo se sale con un dash |
| Rara | Bastión reflectante (Lolita) | Espejo: cada 6 s el escudo devuelve el próximo proyectil | Escudo alzado: bloqueás proyectiles en un arco | Embestida de espejo: dash que empuja | Golpe de borde: aturde adelante | Gran espejo: muro de luz que frena proyectiles enemigos 5 s |
| Épica | Ancla del firmamento (Atlas) | Gravedad: los enemigos cerca van 10% más lento | Salto de ancla: cae y levanta enemigos | Cadenas múltiples: engancha hasta 3 | Peso muerto: te volvés inamovible y atraés un poco | Caída del cielo: marca un área, junta a todos y los arrastra con vos |
| Legendaria | Arquitecto de muros (Grock) | Cimientos: cerca de un muro ganás defensa | Pilar: levanta un pilar que corta el paso | Embate: dash; contra un muro aturde el doble | Fortaleza: escudo a aliados cerca de tus muros | Gran muralla: muro largo que separa al enemigo; tus aliados lo atraviesan |

### Luchador · espada larga

| Rareza | Estilo (referencia) | Pasiva | H1 | H2 | H3 | Definitiva |
| --- | --- | --- | --- | --- | --- | --- |
| Inicial | Cazademonios (Alucard) | Persecución | Golpe sísmico | Torbellino | Paso veloz | Onda de fisión |
| Común | Remolino de acero (Balmond) | Ímpetu: cada giro te cura un poco | Tajo cruzado: corte en cono | Giro continuo: girás 3 s mientras te movés | Patada: empuje corto | Ejecución: pega más cuanta menos vida tiene el objetivo |
| Rara | Lanza del amanecer (Zilong) | Tercer golpe: cada 3er básico levanta al enemigo | Estocada: dash que atraviesa | Barrido ascendente: levanta en cono | Pirueta: esquive que da velocidad de ataque | Tormenta de cortes: atrapás a uno en el aire y lo golpeás varias veces |
| Épica | Doble guardia (Lapu-Lapu) | Dos posturas: espada (daño) o escudo (aguante); las habilidades cambian | Hoja giratoria: va y vuelve | Corte en cruz / Bloqueo | Avance / Retroceso | Cambio de postura: onda de choque y cambio |
| Legendaria | Jinete del sol (Leomord) | Corcel: montado, tus básicos barren amplio | Carga a caballo / Golpe de lanza | Pisotón | Desmonte acrobático: salto que aturde | Llamado del corcel: invocás un corcel de luz y arrollás; sos imparable |

### Asesino · garras

| Rareza | Estilo (referencia) | Pasiva | H1 | H2 | H3 | Definitiva |
| --- | --- | --- | --- | --- | --- | --- |
| Inicial | Agente secreto (Natalia) | Instinto | Zarpazo | Bomba de humo | Garra arrojadiza | Cacería |
| Común | Hojas danzantes (Saber) | Desgarro: cada golpe baja 3% la defensa (se acumula) | Garras voladoras: 3 hojas orbitan y cortan | Salto mortal: dash con retroceso | Marca: el próximo golpe al marcado es crítico | Torbellino de garras: inmoviliza a uno y lo ataca en ráfaga |
| Rara | Destello (Helcurt) | Deslumbrar: al salir del camuflaje encandila a los cercanos | Salto de luz: blink hacia un objetivo | Destello: encandilados no ven indicadores 2 s | Garras gemelas | Apagón: área donde los enemigos casi no ven (vos sí) 4 s |
| Épica | Corredora de muros (Ling) | Altura: corrés por muros y techos; desde arriba hacés +20% | Trepar: saltás a un muro cercano | Picada: desde el muro caés en área | Hojas en abanico | Lluvia de garras: zona de cortes donde sos intocable |
| Legendaria | Sombra de mediodía (Hayabusa) | Reflejo: cada habilidad deja un clon de luz 3 s | Estrella de luz: marca al que toca | Intercambio: cambiás de lugar con tu clon | Corte ascendente | Danza de reflejos: tus clones atacan a todos los marcados |

### Mago · libro

| Rareza | Estilo (referencia) | Pasiva | H1 | H2 | H3 | Definitiva |
| --- | --- | --- | --- | --- | --- | --- |
| Inicial | Electromante (Eudora) | Superconductor | Rayo bifurcado | Bola de rayo | Paso eléctrico | Ira del trueno |
| Común | Escarcha del norte (Aurora) | Congelación: 4 golpes de hielo congelan 1 s | Lanza de hielo | Suelo helado: zona resbalosa que ralentiza | Armadura de escarcha | Glaciar: un bloque de hielo cae y congela el área |
| Rara | Viento de las cumbres (Vale) | Corriente: tus habilidades te dan velocidad | Cuchilla de viento: corte en línea | Ráfaga: empuja (contra un muro, aturde) | Elevación: te levanta y planeás corto | Tornado: lo dirigís y arrastra enemigos |
| Épica | Sombrilla solar (Kagura) | Lazo: tus habilidades salen desde la sombrilla, esté donde esté | Lanzar la sombrilla: queda en el lugar y daña | Recuperar: vuelve dañando en línea | Saltar a la sombrilla | Danza de luz: la sombrilla gira y atrae |
| Legendaria | Eclipse (Lunox) | Dos formas: Solar (área y curación) y Lunar (daño único y blink); alternar da energía | Rayo solar / Estrella lunar | Halo / Blink | Cambio de forma | Eclipse: 6 s usando las dos formas a la vez |

### Tirador · cañón

| Rareza | Estilo (referencia) | Pasiva | H1 | H2 | H3 | Definitiva |
| --- | --- | --- | --- | --- | --- | --- |
| Inicial | Artillera (Layla) | Arma maléfica | Bomba incendiaria | Proyectil del vacío | Rodada | Ráfaga ardiente |
| Común | Carambola (Bruno) | Rebote: tus básicos rebotan en los muros | Bala rebotadora: pega y vuelve | Barrida: te deslizás | Mina de luz | Disparo encadenado: rebota entre 4 enemigos |
| Rara | Francotiradora (Lesley) | Paciencia: 5 s sin recibir daño y el próximo básico tiene doble alcance y crítico | Camuflaje 3 s, aunque no haya pasto | Granada aturdidora | Paso atrás | Cuatro disparos: apuntás lejos y tirás 4 balas |
| Épica | Pólvora elemental (Kimmy) | Mezcla: tus disparos alternan fuego, rayo y agua | Disparar en movimiento | Frasco explosivo | Salto propulsado | Gran reacción: provoca la reacción elemental en área |
| Legendaria | Tambor de seis (Granger) | Sexta bala: cargador de 6; la sexta siempre es crítica | Ráfaga de 3 | Rodada que recarga | Mira | Cañonazo del alba: disparo enorme y lento que cruza el mapa y marca |

### Soporte · báculo

| Rareza | Estilo (referencia) | Pasiva | H1 | H2 | H3 | Definitiva |
| --- | --- | --- | --- | --- | --- | --- |
| Inicial | Sacerdotisa (Rafaela) | Resurrección divina | Luz de castigo | Curación sagrada | Sello de luz | Bautismo sagrado |
| Común | Vínculo de vida (Estes) | Fuente: al curar te curás un 20% | Lazo curativo: te unís a un aliado y lo curás mientras estén cerca | Círculo de luz: zona que ralentiza | Bendición rápida | Lazo múltiple: te unís a todos los aliados cercanos |
| Rara | Farol de la peregrina (Floryn) | Brasas: cada aliado curado carga tu próximo regalo | Farol: cura aliados, daña enemigos y rebota | Ofrenda: le das a un aliado un frasco que usa cuando quiere | Polvo de luz: ralentiza | Amanecer: escudo y curación a todos los aliados, estén donde estén |
| Épica | Relojera (Diggie) | Reloj: al caer, seguís como espíritu que ralentiza | Búho mecánico: mina que explota | Retroceso: un aliado vuelve a donde estaba hace 3 s | Pulso que rebota | Instante sagrado: limpia controles e inmunidad 2 s a los cercanos |
| Legendaria | Ángel guardián (Angela) | Afecto: tus habilidades marcan; a la 5ª marca, inmovilizás | Hilo: proyectil que ralentiza y marca | Hilos de luz: atás a los cercanos; si se alejan, quedan inmovilizados | Corazón: curación a un aliado | Guardiana: te metés en un aliado en cualquier parte del mapa, le das escudo y usás tus habilidades desde él |

## Próximos pasos

- [x] Elegir cuántas facciones jugables: 5, armadas desde las regiones del mapa
- [x] Cerrar la lista de clases: Tanque, Luchador, Asesino, Mago, Tirador, Soporte
- [x] Modelo de armas: armas únicas coleccionables; la misma arma da kits distintos según la clase
- [ ] Validar cómo se agrupan las regiones en las 5 facciones
- [ ] Armar la primera lista de armas únicas y qué clases admite cada una
- [ ] Llenar la plantilla de los primeros 5 kits
- [ ] Ponerles nombre y lore propios
