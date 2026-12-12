# VaporCode — Plan maestro y análisis de estado

> **Versión baseline:** 2026-12-12 (sábado)
> **Autor:** May000mi
> **Ritmo de revisión:** cada sábado se actualiza este documento.
> **Entregable final:** VaporCode publicado en **Google Play** y **Steam**.
> **App Store:** en espera hasta contar con una Mac o un iPhone para probar de verdad; no está en la ruta crítica.

Este documento es la única fuente de verdad del avance. Cada semana se actualiza la
columna **Estado** de las tareas, se llena la **bitácora semanal** y se ajustan las fechas
solo si hubo un bloqueo real. No se agregan tareas sin fecha ni “por hacer” sin dueño.

Leyenda de estado: `Pendiente` · `En curso` · `Hecho` · `Bloqueado` · `Pausado`.

---

## 1. Diagnóstico al 12/12/2026

### 1.1 Resumen ejecutivo

VaporCode ya **no es un prototipo**: es un **MVP V9 jugable y empaquetable**. Tiene ~26,500
líneas de Lua, 35 suites de test en verde, 3 personajes, 17 tipos de enemigo, 5 jefes,
4 mazmorras jugables + sala de pruebas, 18 ítems, 5 habilidades, 8 compases, 7 afijos de
élite, 6 memorias de jefe, Modo Historia e Infinito, guardado v7 con migraciones y
catálogos in-game. La arquitectura (datos en `src/data/`, partida orquestada en
`src/run/run.lua`, presentación en `src/estados/`) es sana para su tamaño.

Lo que lo separa de ser **comercialmente atractivo** no es más contenido, sino **tres
bloqueos estructurales** y un **salto de producción de arte y audio**:

1. **Arte prestado y procedural.** Los 3 personajes usan sprites LPC
   (`assets/characters/*`) con licencias mezcladas **CC-BY-SA 3.0 / GPL 3.0 / OGA-BY**
   (ver `assets/characters/CREDITS.csv` y `assets/characters/LICENSE`). Enemigos, ítems y
   jefes se dibujan con formas procedurales (`src/run/enemy.lua:811`). Para vender hace
   falta arte propio o licencias compatibles con uso comercial.
2. **Audio insostenible.** 15 pistas MP3 mezcladas (~61 MB) sin stems originales. El
   patrón “5 pistas por personaje” no escala a 30 personajes (~610 MB). Ya está decidido
   migrar a **una base por mazmorra + leitmotifs en OGG** (ver `docs/resumen_y_roadmap.md`
   §6.3), pero **aún no está implementado** en `src/data/music.lua` ni en
   `src/utils/audio.lua`.
3. **Deuda de determinismo y singleton.** `Run` es un singleton y parte del RNG usa
   `love.math.random`; esto bloquea replays, seeds compartidas y cualquier online futuro.

### 1.2 Métricas de partida (baseline)

| Métrica | Valor al 12/12/2026 | Meta para lanzamiento |
|---|---:|---:|
| Motor | LÖVE 11.5 (fijo en `conf.lua`) | LÖVE 11.5 |
| Líneas de Lua | ~26,500 | — |
| Suites de test | 35, todas en verde | 35+ con CI |
| Personajes jugables | 3 | 4+ (piloto nuevo antes de escalar) |
| Tipos de enemigo | 17 (13 regulares + 4 antídotos + invocado) | con sprites propios |
| Jefes | 5 | con sprites propios |
| Mazmorras | 4 jugables + sandbox | 4–5 con tileset propio |
| Ítems / habilidades | 18 / 5 | — |
| Pistas de audio | 15 MP3, ~61 MB | OGG por base + motivos (~decenas de MB) |
| Guardado | v7 con migraciones v4→v7 | v8 si hay capítulos/nuevos personajes |
| Arte de personajes | Sprites LPC 64×64, 4 dir, licencia mixta | Arte propio o CC0/CC-BY |
| Enemigos/jefes | Procedurales (círculos) | Sprites animados |
| Fuentes | Por defecto de LÖVE | Bitmap pixel propia |
| SFX | Solo clics procedurales | Biblioteca de efectos |
| Localización | Solo español hardcodeado | ES + EN |
| CI / builds | `.love` desde script local | CI + Win/Linux/Android |
| Plataformas objetivo | Android + PC (Steam) | Play Store + Steam |

### 1.3 Bloqueos y riesgos

| Riesgo | Impacto | Mitigación | Dueño/Fecha |
|---|---|---|---|
| Licencias de arte LPC (CC-BY-SA/GPL) | Alto (bloquea venta) | Filtrar a CC0/CC-BY o reemplazar por arte propio; documentar créditos | Fase 1, W4 |
| Audio MP3 sin stems, 61 MB | Alto | Bases OGG + leitmotifs; Demucs solo para reciclar | Fase 2 |
| `Run` singleton + RNG parcial | Resuelto W2 | `Run.new(...)` + `Rng` por sistema | Hecho |
| 24 archivos > 300 líneas (`enemy.lua` 985, `run.lua` 801) | Medio | Partir al tocar cada dominio | Continuo |
| IDs de personaje hardcodeados (`"amado"`, `"mar"`, `"amileth"`) | Resuelto W3 | `CharacterDef.hooks`: sin comparaciones de ID en habilidades/slots | Hecho |
| Docs desincronizadas (`design.md` v6, 12 enemigos) | Resuelto W1 | T0.1 corrigió versión y tope en docs y guía | Hecho |
| Sin CI ni wrappers por plataforma | Medio | GitHub Actions + builds por SO | Fase 6 |
| Sin pooling real | Bajo/Medio | Pooling en Fase 5 | W19 |
| App Store requiere macOS/Xcode | Medio (fuera de ruta) | Posponer hasta tener Mac/iPhone | Pausado |

---

## 2. Calendario de fases y fechas objetivo

Hoy es **sábado 2026-12-12**. La ejecución arranca la semana del **lunes 2026-12-14**.
La revisión semanal se hace los **sábados**. Fechas objetivo = sábado de cierre de cada tarea.

| Fase | Alcance | Semanas | Fecha fin objetivo |
|---|---|---|---:|
| 0 | Sanidad técnica y contratos de contenido | W1–W3 | 2027-01-02 |
| 1 | Identidad visual propia (sprites, tilesets, fuentes, VFX) | W4–W9 | 2027-02-13 |
| 2 | Audio: bases + leitmotifs OGG + SFX | W10–W13 | 2027-03-13 |
| 3 | Onboarding y retención | W14–W16 | 2027-04-03 |
| 4 | UX, accesibilidad y localización | W17–W18 | 2027-04-17 |
| 5 | Rendimiento y estabilidad | W19–W20 | 2027-05-01 |
| 6 | Distribución (Steam + Google Play) | W21–W24 | 2027-05-29 |
| 7 | Contenido piloto, beta y marketing | W25–W30 | 2027-07-10 |
| 8 | Buffer, correcciones y lanzamiento | W31–W33 | **2027-07-31** (colchón a 2027-08-31) |

### 2.1 Tabla de semanas

| Semana | Inicio (lun) | Revisión (sáb) |
|---|---|---|
| W0 | — | 2026-12-12 (baseline) |
| W1 | 2026-12-14 | 2026-12-19 |
| W2 | 2026-12-21 | 2026-12-26 |
| W3 | 2026-12-28 | 2027-01-02 |
| W4 | 2027-01-04 | 2027-01-09 |
| W5 | 2027-01-11 | 2027-01-16 |
| W6 | 2027-01-18 | 2027-01-23 |
| W7 | 2027-01-25 | 2027-01-30 |
| W8 | 2027-02-01 | 2027-02-06 |
| W9 | 2027-02-08 | 2027-02-13 |
| W10 | 2027-02-15 | 2027-02-20 |
| W11 | 2027-02-22 | 2027-02-27 |
| W12 | 2027-03-01 | 2027-03-06 |
| W13 | 2027-03-08 | 2027-03-13 |
| W14 | 2027-03-15 | 2027-03-20 |
| W15 | 2027-03-22 | 2027-03-27 |
| W16 | 2027-03-29 | 2027-04-03 |
| W17 | 2027-04-05 | 2027-04-10 |
| W18 | 2027-04-12 | 2027-04-17 |
| W19 | 2027-04-19 | 2027-04-24 |
| W20 | 2027-04-26 | 2027-05-01 |
| W21 | 2027-05-03 | 2027-05-08 |
| W22 | 2027-05-10 | 2027-05-15 |
| W23 | 2027-05-17 | 2027-05-22 |
| W24 | 2027-05-24 | 2027-05-29 |
| W25 | 2027-05-31 | 2027-06-05 |
| W26 | 2027-06-07 | 2027-06-12 |
| W27 | 2027-06-14 | 2027-06-19 |
| W28 | 2027-06-21 | 2027-06-26 |
| W29 | 2027-06-28 | 2027-07-03 |
| W30 | 2027-07-05 | 2027-07-10 |
| W31 | 2027-07-12 | 2027-07-17 |
| W32 | 2027-07-19 | 2027-07-24 |
| W33 | 2027-07-26 | 2027-07-31 |

---

## 3. Lista de tareas con fecha objetivo

Cada fila es una tarea con su semana y fecha de cierre. La columna **Estado** se actualiza
cada sábado. El criterio de aceptación define cuándo pasa a `Hecho`.

### Fase 0 — Sanidad técnica y contratos (W1–W3 · fin 2027-01-02)

| ID | Tarea | Semana | Fecha objetivo | Estado | Criterio de aceptación |
|---|---|---|---|---|---|
| T0.1 | Sincronizar docs: v6→v7 en `docs/design.md:420`, 12→18 enemigos en `:532`, `GuiaVaporCode/` | W1 | 2026-12-19 | Hecho | Docs sin datos v5/v6 ni límites viejos |
| T0.2 | Auditar y unificar RNG bajo un `Rng` por sistema | W1 | 2026-12-19 | Hecho | Test de reproducibilidad con misma semilla |
| T0.3 | Convertir `Run` a instancia `Run.new(seed, mode, characterId)` | W2 | 2026-12-26 | Hecho | Dos runs aisladas simultáneas y test verde |
| T0.4 | Contrato `CharacterDef` con hooks y migrar Amado/Mar/Amileth | W3 | 2027-01-02 | Hecho | Sin `if characterId == ...` en habilidades/slots |
| T0.5 | Regenerar `build/vaporcode.love` y actualizar README | W3 | 2027-01-02 | Hecho | Build nuevo + `test_all.sh` en verde |

### Fase 1 — Identidad visual propia (W4–W9 · fin 2027-02-13)

| ID | Tarea | Semana | Fecha objetivo | Estado | Criterio de aceptación |
|---|---|---|---|---|---|
| T1.1 | Resolver licencias de arte: filtrar LPC a CC0/CC-BY o reemplazar por arte propio | W4 | 2027-01-09 | Pendiente | Inventario de licencias firmado; sin GPL/CC-BY-SA en arte de venta |
| T1.2 | Pipeline Aseprite CLI → `meta.json` para `character_sprites.lua` | W5 | 2027-01-16 | Pendiente | Export automático reproducible de una hoja |
| T1.3 | Sprites de los 17 enemigos (reemplaza `enemy.lua:811`) | W6–W7 | 2027-01-30 | Pendiente | Todos los enemigos con sprite y estados |
| T1.4 | Sprites/animación de los 5 jefes | W7–W8 | 2027-02-06 | Pendiente | 5 jefes legibles y animados |
| T1.5 | Tilesets de las 4 mazmorras + props WFC (LDtk/Tiled) | W8–W9 | 2027-02-13 | Pendiente | Run completa sin arte placeholder |
| T1.6 | Fuente pixel propia + iconos de ítems/habilidades | W9 | 2027-02-13 | Pendiente | HUD legible a 540p |
| T1.7 | VFX/juice base: partículas, shake, hitstop, números de daño, telegrafía | W9 | 2027-02-13 | Pendiente | Combate con feedback claro; 60 FPS A55 |

### Fase 2 — Audio: bases + leitmotifs + SFX (W10–W13 · fin 2027-03-13)

| ID | Tarea | Semana | Fecha objetivo | Estado | Criterio de aceptación |
|---|---|---|---|---|---|
| T2.1 | Registrar prompts y contrato de metadatos de bases/motivos (§6.3) | W10 | 2027-02-20 | Pendiente | Esquema documentado y validado |
| T2.2 | POC: base de cripta + `core`/`combate`/`jefe` de Amado en OGG | W10–W11 | 2027-02-27 | Pendiente | 8 compases, loop limpio, BPM correcto |
| T2.3 | Implementar `Music.bases`/`Music.motifs` + scheduler en `Audio.update` | W11–W12 | 2027-03-06 | Pendiente | Sin allocs por frame; motivos a compás |
| T2.4 | Migrar MP3→OGG (o reciclar con Demucs) y eliminar duplicados | W12 | 2027-03-06 | Pendiente | Peso de audio drásticamente menor |
| T2.5 | Biblioteca de SFX + bus de efectos | W13 | 2027-03-13 | Pendiente | Golpes, habilidades, pickups, jefe |
| T2.6 | Medición en A55: alineación, clics, RAM, FPS | W13 | 2027-03-13 | Pendiente | Plan B de premezcla si falla sincronía |

### Fase 3 — Onboarding y retención (W14–W16 · fin 2027-04-03)

| ID | Tarea | Semana | Fecha objetivo | Estado | Criterio de aceptación |
|---|---|---|---|---|---|
| T3.1 | Tutorial jugable de los primeros 10 minutos | W14 | 2027-03-20 | Pendiente | Jugador nuevo completa piso 1 sin ayuda |
| T3.2 | Revisar curva de dificultad y economía temprana | W15 | 2027-03-27 | Pendiente | Primera muerte y primera mejora bien medidas |
| T3.3 | Claridad de meta-progresión y resonancias | W15 | 2027-03-27 | Pendiente | El jugador entiende qué desbloquea qué |
| T3.4 | Feedback visual/sonoro del “perfecto” rítmico (±120 ms) | W16 | 2027-04-03 | Pendiente | Acierto evidente sin mirar F3 |

### Fase 4 — UX, accesibilidad y localización (W17–W18 · fin 2027-04-17)

| ID | Tarea | Semana | Fecha objetivo | Estado | Criterio de aceptación |
|---|---|---|---|---|---|
| T4.1 | Remapeo de controles + mando/teclado/touch | W17 | 2027-04-10 | Pendiente | Los tres esquemas funcionan |
| T4.2 | Opciones: tamaño de texto, daltonismo, reducir flashes | W17 | 2027-04-10 | Pendiente | Ajustes persisten |
| T4.3 | i18n ES/EN (tabla de strings) | W18 | 2027-04-17 | Pendiente | Sin recortes en 16:9 ni 20:9 |
| T4.4 | Slots de guardado + exportar/importar progreso | W18 | 2027-04-17 | Pendiente | Migración y respaldo probados |

### Fase 5 — Rendimiento y estabilidad (W19–W20 · fin 2027-05-01)

| ID | Tarea | Semana | Fecha objetivo | Estado | Criterio de aceptación |
|---|---|---|---|---|---|
| T5.1 | Pooling de proyectiles/enemigos/FX + atlases | W19 | 2027-04-24 | Pendiente | Sin allocs por frame en combate |
| T5.2 | Perfil en A55: 60 FPS, RAM, arranque, batería | W20 | 2027-05-01 | Pendiente | 60 FPS sostenidos, <250 MB RSS |
| T5.3 | Test de corrupción y recuperación de guardado | W20 | 2027-05-01 | Pendiente | `.tmp` recupera escritura interrumpida |

### Fase 6 — Distribución: Steam + Google Play (W21–W24 · fin 2027-05-29)

| ID | Tarea | Semana | Fecha objetivo | Estado | Criterio de aceptación |
|---|---|---|---|---|---|
| T6.1 | CI (GitHub Actions): lint + tests + builds | W21 | 2027-05-08 | Pendiente | Build reproducible por plataforma |
| T6.2 | Steam: Steamworks, Cloud para `save.json`, logros, Deck | W22–W23 | 2027-05-22 | Pendiente | Build offline y con Cloud probados |
| T6.3 | Android AAB con `love-android`, keystore fuera del repo | W22–W23 | 2027-05-22 | Pendiente | Firma y 64-bit correctos |
| T6.4 | Fichas de tienda: trailer, capturas 16:9/20:9, textos, clasificación | W24 | 2027-05-29 | Pendiente | Material listo para revisión |
| T6.5 | Checklist “listo para tienda” (roadmap §8.5) | W24 | 2027-05-29 | Pendiente | Todos los puntos marcados |

### Fase 7 — Contenido piloto, beta y marketing (W25–W30 · fin 2027-07-10)

| ID | Tarea | Semana | Fecha objetivo | Estado | Criterio de aceptación |
|---|---|---|---|---|---|
| T7.1 | Personaje 4 piloto: contrato + base + 4 motivos + mascota + evolución de enemigo | W25–W27 | 2027-06-19 | Pendiente | Patrón validado en teléfono antes de escalar |
| T7.2 | Capítulo 2 con un solo personaje piloto | W27–W28 | 2027-06-26 | Pendiente | Contenido nuevo sin romper final del cap. 1 |
| T7.3 | Beta cerrada en Play y Steam | W29 | 2027-07-03 | Pendiente | Feedback recolectado y priorizado |
| T7.4 | Demo pública + press kit + devlog | W30 | 2027-07-10 | Pendiente | Material y demo listos |

### Fase 8 — Buffer y lanzamiento (W31–W33 · fin 2027-07-31)

| ID | Tarea | Semana | Fecha objetivo | Estado | Criterio de aceptación |
|---|---|---|---|---|---|
| T8.1 | Correcciones de beta y pulido final | W31–W32 | 2027-07-24 | Pendiente | Cero bugs bloqueantes abiertos |
| T8.2 | **Lanzamiento Google Play + Steam** | W33 | 2027-07-31 | Pendiente | Publicado y monitoreado (colchón a 2027-08-31) |

### Fuera de ruta crítica — App Store (iOS)

| ID | Tarea | Condición | Fecha objetivo | Estado |
|---|---|---|---|---|
| T9.1 | Port/wrapper iOS y pruebas en dispositivo | Requiere Mac o iPhone | Cuando exista hardware (estimado 2027-Q4 / 2028) | Pausado |

---

## 4. Estrategia de plataformas

- **Google Play (primaria móvil):** el juego ya está pensado para touch y 16:9/20:9. Es la
  plataforma natural para el prototipo real. Se construye con `love-android` desde laptop/CI,
  nunca desde Termux.
- **Steam (primaria PC):** el mismo `.love` con wrapper por SO. Aprovechar que el juego ya
  corre a 960×540 adaptable y a 60 FPS; apuntar también a **Steam Deck**.
- **App Store (pospuesta):** requiere macOS + Xcode y pruebas en dispositivo real. No entra
  a la ruta crítica; se agenda solo cuando haya Mac/iPhone disponibles.
- **Regla:** el núcleo `.love` debe ser idéntico entre tiendas; cada plataforma solo aporta
  wrapper, firmas y metadatos.

---

## 5. Bitácora semanal (llenar cada sábado)

Instrucción: cada sábado agrega una fila con fecha, qué se completó, qué quedó en curso,
bloqueos y una nota. No borres filas anteriores: es el historial del proyecto.

| Semana | Fecha | Completado | En curso | Bloqueos | Notas / decisión |
|---|---|---|---|---|---|
| W0 | 2026-12-12 | Análisis baseline y plan maestro | — | Licencias de arte LPC; audio sin stems | Punto de partida. Ruta: Fase 0 → … → Steam/Play 2027-07-31 |
| W1 | 2026-12-12 | T0.1 docs sincronizados (v7, 18 enemigos, audio MP3); T0.2 `src/utils/rng.lua` con streams loot/combat/boss/pet/enemy y `test_rng` | — | Licencias LPC; audio sin stems | Trabajo adelantado al sábado de baseline. 36/36 tests en verde; simulación determinista separada de lo cosmético |
| W2 | 2026-12-12 | T0.3 `Run.new(seed, mode, characterId)`: estado pristino copiado, métodos enlazados por upvalue y `Run:begin`; dos instancias aisladas en `test_run_state` | — | Licencias LPC; audio sin stems | Singleton `Run` intacta para `estados.lua`; instancias solo en tests/futuro. Lua y LuaJIT en verde |
| W3 | 2026-12-12 | T0.4 `CharacterDef.hooks` (`resonanceDisplace`, `onAbilityActivated`, `onShadowSwap`), `characterDash` y registro `src/run/character_hooks.lua`; T0.5 build `.love` regenerado (61 MB) y README con el contrato | — | Licencias LPC; audio sin stems | Habilidades/slots ya no comparan IDs. Hook desconocido rompe el test. Fase 0 cerrada; Lua y LuaJIT en verde |
| W4 | | | | | |

### 5.1 Indicadores semanales (KPI)

Actualizar estos números cada semana para ver la tendencia:

| Indicador | W0 (baseline) | W1 | W2 | W3 | Meta |
|---|---:|---:|---:|---:|---:|
| Suites de test en verde | 35 / 35 | 36 / 36 | 36 / 36 | 36 / 36 | 35+ con CI |
| Enemigos con sprite propio | 0 / 17 | 0 / 17 | 0 / 17 | 0 / 17 | 17 / 17 |
| Jefes con sprite propio | 0 / 5 | 0 / 5 | 0 / 5 | 0 / 5 | 5 / 5 |
| Mazmorras con tileset propio | 0 / 4 | 0 / 4 | 0 / 4 | 0 / 4 | 4 / 4 |
| Audio en OGG (bases + motivos) | 0 | 0 | 0 | 0 | base + 4 motivos por personaje |
| Peso de audio | ~61 MB | ~61 MB | ~61 MB | ~61 MB | decenas de MB |
| FPS en A55 (combate denso) | por medir | por medir | por medir | por medir | 60 sostenidos |
| RAM RSS en A55 | por medir | por medir | por medir | por medir | < 250 MB |
| Pantallas localizadas (ES/EN) | ES hardcodeado | ES hardcodeado | ES hardcodeado | ES hardcodeado | ES + EN completos |
| Plataformas con build | `.love` local | `.love` local | `.love` local | `.love` local | Win + Linux + Android |
| Tareas de fase completadas | 0 / 45 | 2 / 45 | 3 / 45 | 5 / 45 | 45 / 45 |

---

## 6. Definición de “listo para vender” (checklist de lanzamiento)

- [ ] Arte 100% propio o con licencias compatibles con uso comercial, con créditos completos.
- [ ] Enemigos y jefes con sprites animados; mazmorras con tileset propio.
- [ ] Audio en OGG: base por mazmorra + leitmotifs por personaje; sin MP3 duplicados.
- [ ] Tutorial y primeros 10 minutos probados con jugadores nuevos.
- [ ] ES/EN, remapeo de controles y opciones de accesibilidad.
- [ ] Guardado robusto con migraciones y export/import.
- [ ] 60 FPS y <250 MB RSS en el A55; arranque y batería aceptables.
- [ ] Builds reproducibles por CI para Windows, Linux y Android.
- [ ] Steam: Steamworks, Cloud, logros y prueba en Steam Deck.
- [ ] Google Play: AAB firmado, target SDK, 64-bit, horizontal, privacidad.
- [ ] Fichas de tienda, trailer, capturas y clasificación por edad listos.
- [ ] Sin secretos ni keystores en el repositorio.
- [ ] Lanzamiento en **Google Play** y **Steam**; App Store pendiente de hardware Apple.

---

## 7. Próximos pasos inmediatos (cierre Fase 0 / arranque Fase 1)

1. **Fase 0 cerrada:** T0.1–T0.5 hechos; docs, RNG, `Run.new(...)`, `CharacterDef.hooks` y build `.love` en verde.
2. **T1.1 (W4):** auditar licencias LPC y filtrar a CC0/CC-BY o reemplazar por arte propio; sin esto no hay venta.
3. **T1.2:** pipeline Aseprite CLI → `meta.json` reproducible para las hojas de personaje.

> Este documento se revisa y actualiza cada sábado. La versión baseline es la del
> **2026-12-12**; cualquier cambio de alcance, stack o fecha se registra en la bitácora.
