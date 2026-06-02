# Harmonic Beacon — Estado y Plan (handoff para retomar sin gastar tokens)

> Carpeta raíz del proyecto: `/home/saira/HarmonicBeacon/objeto ` (¡OJO: termina en ESPACIO!)

## Producto
Rascador automático de guitarra que **cuelga sobre las cuerdas**. La electrónica va en el **Body**, cerrado con la **Tapa**. Se sujeta a la **boca** de la guitarra **sin agujerear ni pegar** nada, y **sin tocar las cuerdas**.

## Guitarra objetivo
**Ibañez V44MINIE-OPN**. Boca **Ø85 mm (R 42.5)**. Espesor de tapa en el borde **2.9 mm** (lo que muerden los ganchos). Cuerda visible ~63 mm. Datos: fotos de calibre + `caracteristicas de la guitarra/informe_ibanez_v44minie_opn_medidas_actualizado.md`.

## Inventario de archivos
**`diseño de martin/`** — STL originales (diseñados para una guitarra MÁS GRANDE, boca ~Ø86–100):
- `Body.stl` — caja curva (54×126×67). Abierta en cara +X (ahí va la Tapa). Brazo de montaje = placa horizontal a Z≈31–34 (3.6 mm de espesor) en el extremo +Y, con **2 ranuras ~39×4 mm separadas ~8 mm** (montaje deslizante).
- `TAPA.stl` — cubierta curva en C que cierra la cara +X del Body.
- `Grip.stl` — abrazadera medialuna que apoyaba arriba de la boca. Asiento = círculo perfecto **Ø86.6**. **→ DESCARTADO** (muy grande, mismo diámetro que la boca, tapa todo).
- `Pescador.stl` — estructura grande (planta = anillo/C de 146×155, alto 95 mm) que sostiene el Body y se unía al Grip con **2 tornillos M3**. **→ SE REUSA.**

**`stl-claude/`** — lo ya generado y verificado:
- `Body_ibanez85.stl` — Body con **hueco switch 20×10 mm** (pared exterior −X) + **salida cable 5×5 mm** (base, extremo −Y). ✅ APROBADO ("entra perfecto"). No-watertight como el original (el slicer lo repara).
- `TAPA_ibanez85.stl` — Tapa con **encastre snap** (5 pestañas por ala, 0.8 mm). watertight. ✅ APROBADO ("quedó muy bien").
- `Grip_ibanez85.stl`, `Pescador_ibanez85.stl` — escalados XY a Ø85 (**k=0.981** desde Ø86.6, solo plano, Z intacto). El **Grip se descarta**; el **Pescador (base ya en Ø85) se usa**.
- `INSTRUCTIVO_IMPRESION.md` — material **PETG** + config Bambu Lab **H2D**.
- `diseno_brazo/plano_brazo_phi.*` — brazo espiral φ (idea PARQUEADA, ver abajo).

**`ideas/`**:
- `otra guitar v1.stl` — agarre curvo para boca **~Ø100** (guitarra grande), 130×65×30, con jaw/slot + gancho. Inspiración del gancho. (El ajuste de su arco salió ambiguo a ciegas.)
- 6 capturas (`Captura de pantalla ...png`) = las "pinzas"/ganchos de inspiración.
- `clip_views.png` = render que generé de otra guitar v1.

**`prueba de grimp/`**: fotos del Grip impreso (confirman que es muy grande) + fotos de la guitarra.

## Log de decisiones
1. Grip de Martín muy grande → **descartar**. No agujerear, no pegar, no tocar cuerdas (cruzan la boca).
2. **Body↔cuerdas = 16 mm** (calibre). Nada estático toca las cuerdas. Body y Tapa ya quedaron bien (aprobados por el usuario).
3. Exploramos pinza de 2 apoyos a tornillo y brazo espiral φ flotante → **PARQUEADO** (mejor algo seguro y con mínimas modificaciones).
4. **DECISIÓN ACTUAL (firme):** reusar el **Pescador** (ya escalado a Ø85) y **sumarle 3 ganchos** que muerden el borde de la boca **en 3 puntos, de UN SOLO lado** (el lado libre de cuerdas), siguiendo el arco Ø85 con precisión. Se le saca el Grip medialuna. Usar el **máximo de piezas pre-hechas**. **Solo falta diseñar esa parte: cómo se sujeta el Pescador a la guitarra.**

## Restricciones duras
- Boca Ø85 (R42.5). Borde a morder = 2.9 mm de espesor.
- No agujerear, no pegar. No tocar cuerdas. Body flota a 16 mm de las cuerdas.
- 3 puntos de agarre, de un solo lado.

## Interfaces / medidas clave
- Body↔soporte: placa con **2 ranuras ~39×4 mm, sep ~8 mm**, a Z31–34 (deslizante).
- Grip↔Pescador (original): **2 tornillos M3, separación 71 mm** (tras escalar a Ø85).
- `Pescador_ibanez85.stl`: 143×152×95 mm, watertight. Planta = anillo/C; frente = marco alto 95 mm. **PENDIENTE confirmar visualmente** dónde/cómo se atornillan los ganchos y su orientación respecto a la boca.

## Toolchain (cómo trabajar las mallas)
- Python venv: `/home/saira/HarmonicBeacon/.venv/bin/python` → trimesh, pymeshlab, manifold3d, shapely, rtree, matplotlib, scipy, numpy.
- Booleanos sobre mallas imperfectas (las de Martín no son watertight): **pymeshlab `generate_boolean_difference/union`** (libigl, tolera no-manifold). OpenSCAD CGAL exige malla cerrada → falla con estas.
- Renders sombreados: **OpenSCAD** `--projection=ortho --camera=cx,cy,cz,rx,ry,rz,dist` (recentrar con `translate([...])` porque los STL están lejos del origen).
- Sin poder ver imágenes: rasterizar siluetas a ASCII (proyectar triángulos a 2D y marcar grilla) — útil pero limitado.

## ⚠️ LIMITACIÓN DE ESTA SESIÓN
En esta conversación **no puedo ver imágenes** (límite acumulado del contexto; no se libera). Bloquea entender bien el Pescador y las capturas de los ganchos. **Retomar en una conversación NUEVA** (resetea el presupuesto de imágenes); con este doc + las carpetas se retoma al instante y SÍ se pueden ver las piezas.

## ✅ HECHO (sesión 2026-06-01, con imágenes)
- Confirmado con el usuario: **el Pescador apoya en la tapa** (z=0 = plano de la tapa) y **se sujeta solo con los ganchos en la curva LIBRE de la boca**. Del lado de las cuerdas hay solo **17 mm** de margen → ese lado prohibido.
- Confirmado visualmente (ver `stl-claude/render/PLANTA_para_confirmar.png`): el Pescador es una **herradura/C que abre hacia −Y**; **solo toca el borde de la boca en su PATA DERECHA** (sector ~0–55° respecto a centro boca (168.5,−620.8)). Ese lado **está LIBRE de cuerdas** (confirmado por el usuario) → ahí van los ganchos. En el resto del arco el Pescador pasa lejos del borde (sin material para enganchar).
- Diseñado **gancho paramétrico tipo clip de boca** (script inline, venv): columna dentro del hueco (r≈38.5–41), **labio que traba bajo el borde** (z −3.2, debajo de los −2.9; pinza 3.2 mm sobre 2.9 = holgura 0.3, snug), **foot que apoya sobre la tapa** (z 0–3.2), **montante** que fusiona al Pescador (r 48–58, z 0–18), y **costillas de relieve antideslizante** (0.8×0.6 mm) en las caras de contacto con la madera.
- **2 ganchos** (decisión del usuario) a **8° y 52°** (50° de separación = base ancha anti-basculamiento).
- Unión: cajas→sólido limpio con `trimesh.boolean.union(engine='manifold')`; luego `pymeshlab.generate_boolean_union` con el Pescador (no-manifold → libigl).
- **RESULTADO: `stl-claude/Pescador_ganchos_v2.stl` → 1 solo cuerpo WATERTIGHT, 114.9 cm³.** Render: `stl-claude/render/Pescador_ganchos_v2_check.png` (planta + iso + corte radial mostrando la pinza sobre el borde).
- Parámetros del clip (para iterar): `RB=42.5, T=2.9, GAP=0.3, W=14`. Ángulos `(8,52)`. Centro boca `(168.5,-620.8)`.

### v3 / pescador-sai (sesión 2026-06-01 cont.)
- v3: 3 clips estilo `pinza_arco` (brazo + labio que traba 2.9mm + finger largo a z−22 "hacia adentro de la guitarra"). `stl-claude/Pescador_ganchos_v3.stl` (watertight, 122.7cm³). Render `Pescador_ganchos_v3_check.png`.
- El usuario dejó **`pescador-sai.stl`** = MISMA malla del Pescador, sólo rotada para apoyar el arco de agarre cerca de la base (más fácil de trabajar). Verificado: transformación rígida original→sai con **error 0** (Kabsch). Matriz en `/tmp/Rt.npy` (recalculable). Boca en sai: plano X-Z, centro X≈173.6 Z≈61, eje→−Y; cara que toca la guitarra en Y≈213; arco de agarre (orig θ0-70°) al pie de la boca.
- **`pescador-sai-gancho.stl`** = pescador-sai + **1 clip** fusionado en el medio del arco de agarre (orig θ=40). WATERTIGHT, 1 cuerpo, 116.2 cm³. Render `stl-claude/render/pescador-sai-gancho.png`.
- ⚠️ Unir mallas watertight: usar `trimesh.boolean.union(engine='manifold')` (pymeshlab/libigl dejaba 20 cuerpos sueltos). Para mallas no-manifold (Pescador original sin escalar) sí usar pymeshlab.
- El `pinza_arco_ibanez85_v1.stl` descargado mide 110×55×30 mm → sobredimensionado para boca Ø85 (era para Ø100). Se usó el clip propio dimensionado al borde 2.9mm.

### PENDIENTE / siguiente paso
- **Imprimir test de los 2 ganchos en PETG** y probar el calce sobre la boca real (la pinza es pasiva: la tapa sostiene el peso, los ganchos evitan que se levante/deslice). Ajustar `GAP` si queda flojo/apretado.
- Posible v3: si bascula, separar más los ganchos o sumar un 3º; afinar profundidad del labio según el calce real.

## Próximos pasos ORIGINALES (referencia)
1. Ver: `ideas/` (6 capturas + `otra guitar v1.stl` / `clip_views.png`), `diseño de martin/Pescador.stl`, `stl-claude/Pescador_ibanez85.stl`.
2. Ubicar en el Pescador la interfaz donde se montaba el Grip (2 agujeros M3 @71 mm) y su orientación respecto a la boca.
3. Diseñar **3 ganchos** (tipo C, muerden 2.9 mm de borde, con pad/relieve antideslizante para no marcar la madera) que se atornillan/encastran al Pescador y agarran el arco **Ø85** en **3 puntos de un solo lado**.
4. Verificar: ganchos sobre el arco Ø85, no tocan cuerdas, sostienen el Body a 16 mm. Imprimir en **PETG** (resiliente, no se fisura). 2× M3 ya existen como interfaz; los ganchos pueden sumar más.
