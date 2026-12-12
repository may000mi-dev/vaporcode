# VaporCode

Roguelite de acción steampunk con toques de ritmo, en LÖVE 11.5. Vista cenital 2D,
ataques automáticos y controles táctiles pensados para jugar en el teléfono con
uno o dos pulgares. Prototipo para Android/Termux primero; escritorio después.

- **Protagonistas:** Amado, Mar y Amileth, cada uno con su perspectiva, pasiva y
  mejoras permanentes.
- **Modos:** **Historia** (tres perspectivas con escenas y checkpoints) e
  **Infinito** (personaje + mazmorra desbloqueada).
- **Run:** pisos generados con semilla, jefe cada 3 pisos, Guardián de la Caldera
  opcional en los demás y contador de enemigos junto al metrónomo. Cada mazmorra
  tiene canción y BPM propios. La Torre se abre al completar las tres historias.
- **Meta-progresión:** resonancias de jefe, mejoras por personaje, monedas,
  personajes, mazmorras y Bestiario persistente.

## Pantalla

La resolución virtual se adapta al dispositivo: la altura lógica es 540 y el
ancho crece con el aspecto (960 en 16:9, ~1200 en 20:9). En teléfonos el juego
ocupa toda la pantalla en horizontal, sin barras negras laterales; en tabletas
4:3 se mantiene el letterboxing. El HUD y los paneles se recolocan al cambiar
de tamaño o al entrar en pantalla completa.

## Estado

MVP jugable (V9). Incluye combate automático, tres personajes con historia
propia, cinco habilidades, enemigos por rol (torreta, mortero, invocador, trampero,
sanador, cazador de maná), élites, hazards, cinco jefes con fases, ítems pasivos,
mascotas, mochila con pilas ilimitadas de hasta x5, tienda, alquimia, guardado versionado, Modo Historia e Infinito,
Bestiario, pantalla de Personajes con mejoras por resonancia, configuración de
audio, salida segura al menú, catálogos de canciones e ítems y una sala de
pruebas para enemigos e ítems.

## Ejecutar

Termux con Termux:X11 (la primera vez: `pkg install x11-repo && pkg install love termux-x11-nightly`):

```bash
termux-x11 :0 >/dev/null 2>&1 &
export DISPLAY=:0
love .
```

Escritorio: `love .` con LÖVE 11.5 (no usar LÖVE 12).

## Probar en Android (toque real)

```bash
sh src/tools/build.sh              # sintaxis + tests + empaquetado
termux-share build/vaporcode.love  # abrir con LÖVE for Android 11.5
```

`build.sh` escribe en `build/vaporcode.love` (o en `/sdcard/Download` si existe)
y excluye `src/tools/` del paquete. En Android 11+ hay que compartir el `.love`;
`file://` no funciona.

## Tests

```bash
sh src/tools/test_all.sh
```

Suites en Lua puro (sin LÖVE): datos, mazmorras y línea de visión, personajes,
habilidades, botín, estados, piso/reintento, historia, cámara, caché de textos,
aislamiento entre runs, guardado con respaldo, volúmenes de audio y aislamiento
de la sala de pruebas, resonancias, bestiario, canciones, ítems vistos y mejoras
por personaje.

## Controles

| Acción | Teclado | Táctil |
|---|---|---|
| Mover | WASD / flechas | joystick flotante izquierdo |
| Mirar | — | arrastra la zona central |
| Habilidad A1 / A2 | R / F | botones derechos |
| Escudo / Turbo | E / T | botones derechos |
| Mochila | B | botón MOCHILA |
| Tienda | V | botón TIENDA |
| Pausa | P | botón PAUSA |
| Salir al menú | Esc en pausa (doble) | botón SALIR AL MENÚ |
| Modo Historia | H (menú) | botón HISTORIA |
| Modo Infinito | I (menú) | botón INFINITO |
| Personajes | P (menú) | botón PERSONAJES |
| Canciones | N (menú) | botón CANCIONES |
| Ítems | O (menú) | botón ÍTEMS |
| Bestiario | B (menú) | botón BESTIARIO |
| Sala de pruebas | F2 (solo en pruebas) | botón PRUEBAS |
| Silenciar pulso | M | — |
| Depuración | F3 | — |

En el menú, `1`/`H` abre Historia, `2`/`I` Infinito, `3`/`P` Personajes,
`4`/`N` Canciones, `5`/`O` Ítems, `6`/`B` Bestiario y `7`/`C` Configuración
(música, efectos, borrar datos y sala de pruebas).
Dentro de la mochila: `1`–`5` selecciona un activo, `Tab` recorre los 20 espacios,
`Enter` activa el guardado o guarda el activo, `Q`/`W` asignan una habilidad
guardada a A1/A2, `X` tira el ítem y `Escape` cierra (o cancela un intercambio).

## Estructura

```text
conf.lua / main.lua        -- configuración y arranque
src/
├── data/                  -- definiciones estáticas por dominio
│   ├── abilities.lua      -- habilidades activas, maná, set intercambiable
│   ├── balance.lua        -- números: jugador, economía, piso, trampas, ritmo
│   ├── bosses.lua         -- jefes y patrones de pelea
│   ├── characters.lua     -- personajes, marca de Amado, desbloqueos
│   ├── dungeons.lua       -- mazmorras, índice por id, cadencia de jefes
│   ├── enemies.lua        -- tipos, élites, hazards, IA, aparición
│   ├── items.lua          -- ítems, mascotas, espacios y reglas de tienda
│   ├── music.lua          -- pistas, zonas y títulos del catálogo musical
│   ├── story.lua          -- actos, capítulos, escenas y lore
│   └── upgrades.lua       -- mejoras permanentes
├── estados/               -- menú, historia, infinito, personajes, canciones, ítems,
│                          -- bestiario y configuración
├── run/                   -- partida; run.lua orquesta y monta los sistemas
│                          -- character_hooks.lua implementa los hooks de CharacterDef
├── tools/                 -- suites de test y empaquetado
└── utils/                 -- input, cámara, joystick, JSON, audio, textcache
docs/                      -- notas de diseño
```

`src/run/data.lua` es solo el compositor: expone la API plana `Data.*` que usa el
juego, así que los datos se pueden mover entre archivos sin tocar el resto.

Los personajes declaran sus números y hooks por nombre en `data/characters.lua`;
la lógica vive en `run/character_hooks.lua`. Agregar un personaje no requiere
cadenas de `if characterId == ...` en habilidades ni slots.

## Guardado

JSON en `love.filesystem` (identidad `vaporcode`, archivo `save.json`), versión 7.
Al cargar se normaliza y se repara: valores inválidos caen a los predeterminados,
la cripta y Amado siempre quedan desbloqueados, los volúmenes de música/efectos
se acotan a 0..1 y el checkpoint de historia se valida contra su capítulo.

Cada personaje guarda sus mejoras, resonancias, si completó la Historia y su
propio checkpoint activo. La migración desde v6 precarga el tema de menú de los personajes ya
desbloqueados; la de v5 asigna el checkpoint global al personaje que lo tenía, y
la de v4 reparte las mejoras globales entre los tres y asigna el final antiguo a
su personaje. Los enemigos vistos se guardan en `bestiary`, los ítems vistos en
`items` y las canciones escuchadas en `songs[personaje]`. La Torre solo se
desbloquea cuando las tres historias están completas.

El progreso se guarda al cambiar de piso, al terminar la run, al pausar y cuando
la app pierde el foco o se oculta; Android puede matar el proceso en segundo plano
sin ejecutar `love.quit`. Cada guardado escribe primero `save.json.tmp` y luego el
principal, así que una escritura interrumpida se recupera desde el respaldo.
El Modo Historia guarda al inicio de cada piso el capítulo, la profundidad y la
instantánea completa en el espacio del personaje activo, para continuar
exactamente ahí sin afectar las partidas de los otros dos.

## Modo Historia

Se abre con el botón `MODO HISTORIA` del menú o con `H`. La campaña tiene tres
actos y cuatro capítulos jugables:

1. **Cripta de latón** (pisos 1–9), portal rojo hacia la Forja.
2. **Forja de vapor** (pisos 1–9), portal rojo hacia la Catedral.
3. **Catedral de engranajes** (pisos 1–9), portal negro hacia la Torre.
4. **Torre del Tiempo Detenido** (pisos 10–12), jefe final y desenlace.

Amado, Mar y Amileth se pueden elegir si ya están desbloqueados. La selección es
global: la misma tarjeta con confirmación aparece en menú, Historia, Infinito,
Configuración y la pantalla de Personajes, y cambia al instante la paleta de toda
la interfaz y la música. Cada uno tiene escenas, motivación y final propios; el
contador `x/3` muestra las historias completadas. La historia no regala personajes ni mejoras: usa la misma economía
del modo Infinito. Al comenzar cada piso se guarda un checkpoint independiente
por personaje; `CONTINUAR HISTORIA` retoma el piso del personaje seleccionado sin
repetir las escenas ya vistas. Morir permite `REINTENTAR PISO` o volver al menú;
reiniciar la campaña pide confirmación, borra únicamente el checkpoint del
personaje seleccionado y conserva los de los demás, además de las historias
completadas, monedas, mejoras y desbloqueos.

## Modo Infinito, Personajes y Bestiario

El menú principal ofrece siete accesos: Historia, Infinito, Personajes,
Canciones, Ítems, Bestiario y Configuración. **Infinito** permite elegir personaje y
cualquier mazmorra desbloqueada; si falta una condición, la ficha explica cuál.
La **Torre del Tiempo Detenido** solo aparece cuando Historia está completada con
los tres personajes.

En Modo Infinito los pisos usan un **presupuesto de amenaza** según profundidad y
tamaño de la mazmorra, con roles garantizados (distancia desde el piso 4,
soporte/control desde el 8). Si el presupuesto supera 10 se divide en 2 o 3
oleadas, con un máximo de 18 enemigos activos; la salida se bloquea hasta limpiar
todas las oleadas. La **atrición** reduce la curación entre pisos (15% → 0%) y
el tiempo límite (300 → 210 s) según la profundidad, desde el piso 10 ya no hay
curación automática. El **Director Dinámico** mide tiempo, daño y vida al limpiar
cada piso: si el jugador domina, sube el presupuesto y añade un élite; si sufre,
lo reduce y suspende los élites de doble afijo. Desde el piso 6 puede aparecer un
**Antídoto** por piso (máximo uno): el Purificador reduce 50% la curación en su
aura, el Devorador persigue mascotas, el Espejo refleja daño frontal y el
Asediador limita el daño por golpe. Cada 3 pisos entra un **compás**
(Presión, Sobrecarga, Legión, Eco, Hambruna, Cacería, Sello o Coro) y los élites
suman afijos según la profundidad. En los pisos de jefe, los compases activos
dejan **memorias** en el jefe (Furia, Eco, Sifón, Regeneración, Guardia o
Fortificado) y la pelea tiene un límite de **3 minutos**: al agotarse, la
Sobrecarga crítica termina la run. Los Clérigos siempre nacen escoltados por
un tanque. El detalle está en `docs/design.md`.

**Personajes** muestra el retrato procedural, estadísticas base, pasiva, estado de
Historia y resonancias. Cada jefe derrotado suelta una resonancia del personaje de
la run; al recogerla se obtiene un punto para subir una mejora permanente desde
esta pantalla. Las mejoras son independientes por personaje.

**Bestiario** registra enemigos y jefes vistos en partidas (no en la sala de
pruebas). Cada ficha muestra retrato procedural, nombre y descripción; los no
vistos aparecen como `???`. El descubrimiento persiste entre partidas. La primera
pestaña, `TODOS`, reúne el catálogo completo y tiene scroll; las demás filtran por
tipo (`CUERPO`, `DISPARAN`, `INVOCAN`, `SOPORTE`, `JEFES`). Un enemigo puede
aparecer en varios tipos: Peste-Negra dispara y controla, el Maquinista invoca y
apoya, y el Devorador de Núcleos cuenta como soporte porque elimina mascotas.

## Canciones e Ítems

`CANCIONES` (`N`) muestra las 15 pistas agrupadas por personaje: menú, cripta,
forja, catedral y torre. Una pista se registra al escucharse en partida y el tema
de menú también al confirmar la tarjeta del personaje. Los temas de personajes
bloqueados aparecen como `???` y no se pueden reproducir. Tocar una pista
desbloqueada la reproduce como vista previa; al salir vuelve el tema del menú.

`ÍTEMS` (`O`) lista los objetos registrados con nombre, tipo y descripción. Un
ítem se descubre en el momento en que cae al suelo, igual que un enemigo en el
bestiario; los aún no vistos aparecen como `???`. Las pestañas filtran por pasivo,
habilidad, mascota, desbloqueo de personaje y resonancia. La sala de pruebas no
registra descubrimientos.

## Configuración y sala de pruebas

Configuración (`C` en el menú) ajusta el volumen de la música y de los efectos en
pasos de 10%, guarda los cambios y permite borrar todo el progreso con confirmación.
La música usa 15 pistas MP3 incluidas en `assets/audio/music`: cada personaje
tiene tema de menú y una pista por zona (cripta, forja, catedral y torre). El BPM
se deriva de la zona y alimenta el reloj rítmico; al entrar de una zona a otra
(incluidos los portales del Modo Historia) se aplica la pista nueva con crossfade.
Si una pista falta o el dispositivo no puede decodificarla, suena el metrónomo
procedural de respaldo.

La sala de pruebas abre una run con oleadas desactivadas y tiempo libre. El panel
`PRUEBAS` (o `F2`) lista enemigos y jefes para invocarlos, permite dar ítems en
cantidad x1/x5, vaciar el inventario y activar invulnerabilidad; ambas listas tienen scroll y no
tapan los botones inferiores. Las monedas,
desbloqueos, récords y ajustes no se escriben desde la sala; al salir se conserva
el guardado real tal como estaba.

## Documentación

- `docs/design.md`: reglas de diseño, personajes, roles de enemigo, élites,
  hazards, jefes, ítems, Modo Historia, meta-progresión, audio y sala de pruebas.
