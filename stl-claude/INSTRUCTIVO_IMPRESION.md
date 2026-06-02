# Harmonic Beacon — Adaptación a guitarra Ibañez V44MINIE-OPN

Adaptación de las piezas de Martín (diseñadas para una boca de **Ø86.6 mm**) a la
**Ibañez V44MINIE-OPN** (boca **Ø85 mm**, espesor de tapa en el borde **2.9 mm**).

Archivos en esta carpeta (`stl-claude/`):

| Pieza | Archivo | Tarea |
|---|---|---|
| Grip | `Grip_ibanez85.stl` | 1 |
| Pescador | `Pescador_ibanez85.stl` | 1 |
| Tapa | `TAPA_ibanez85.stl` | 2 |
| Body | `Body_ibanez85.stl` | 3 |

---

## Qué se hizo en cada tarea

### Tarea 1 — Adaptar Grip + Pescador a la boca Ibañez (Ø85)
- Medí el borde de asiento del Grip original: círculo perfecto de **R 43.32 → Ø86.6 mm** (la "otra guitarra").
- La Ibañez mide **Ø85 mm** → factor de escala **k = 0.981** (−1.9 %).
- Escalé **Grip y Pescador en el plano XY** (Z intacto, para no tocar la luz de 2.9 mm de la
  madera ni las alturas de montaje).
- **Verificado:** el asiento del Grip quedó en **Ø85.01 mm**. Los 2 tornillos quedan **Ø3.33 (M3)**
  con separación **71 mm**, idéntica en Grip y Pescador → siguen calzando entre sí **y con el Body**.

### Tarea 2 — Encastre de la Tapa para que no se salga
- La Tapa es un **canal en C** que envuelve el borde de la abertura del Body.
- Le agregué un **encastre tipo snap**: **5 pestañas por ala** (10 en total), de **0.8 mm de resalto
  y 10 mm de largo**, sobre la boca del canal, siguiendo la curva. La pared del Body debe pasar por la
  boca para entrar, así que las pestañas la retienen (clic) y evitan que la tapa se salga.
- **Verificado:** malla cerrada (watertight) y pestañas presentes.
- ⚠️ Es un ajuste a presión: **hacé una prueba de encastre**. Si entra muy duro, limá las pestañas o
  reducí su escala en el slicer; si queda flojo, te regenero con más resalto.

### Tarea 3 — Aberturas en el Body
- **Switch ON/OFF: hueco 20 × 10 mm** sobre la **pared exterior sólida (−X)**, a media altura y
  centrado a lo largo (lejos del brazo de montaje y de las costillas internas).
- **Salida de cable: hueco cuadrado 5 × 5 mm** en la **base** (extremo opuesto al brazo de montaje).
- **Verificado:** material removido exactamente en esas zonas; el resto intacto.
- Nota: el Body (igual que el original de Martín) no es "watertight". **El slicer lo repara solo**
  al cortar — dejá activada la reparación automática (viene activada por defecto en Bambu Studio).

> Medidas nominales exactas (20×10 y 5×5). El PETG encoge ~0.3–0.4 %, así que el hueco queda
> microscópicamente más chico. Si el switch entra justo, escalá ese hueco +0.3 mm en el slicer.

---

## Material elegido: **PETG** (las 4 piezas)

**Por qué PETG y no PLA:**
- **Grip y Pescador** son una **abrazadera estructural**: trabajan a tensión con los tornillos y
  flexan al calzar en la boca. El PLA es rígido pero **frágil** (las puntas/brazos podrían partirse).
  El PETG es tenaz y flexible → no se quiebra.
- La **Tapa** tiene pestañas snap que **deben flexar** para encastrar: el PETG las soporta sin fisurar.
- **Resistencia a temperatura**: una guitarra dentro de un estuche o un auto al sol pasa fácil los
  50–60 °C; el PLA empieza a ablandarse (~55 °C), el PETG aguanta (~75–80 °C).

> Si preferís imprimir más fácil, el **Body** puede ir en **PLA** sin problema (es la caja rígida).
> Pero **Grip, Pescador y Tapa** conviene dejarlos en **PETG** sí o sí.

---

## Configuración Bambu Studio — Bambu Lab H2D (PETG)

**Perfil base:** Generic PETG / Bambu PETG HF · boquilla **0.4 mm**

| Parámetro | Grip | Pescador | Tapa | Body |
|---|---|---|---|---|
| Altura de capa | 0.16 mm | 0.20 mm | 0.20 mm | 0.20 mm |
| Perímetros (walls) | 4 | 4 | 3 | 3 |
| Relleno (gyroid) | 40 % | 35 % | 20 % | 15–20 % |
| Capas sólidas top/bottom | 4 / 4 | 4 / 4 | 4 / 4 | 3 / 3 |
| Brim | 5 mm | 5 mm | 5 mm | 5 mm |
| Soportes | No | **Sí (tree)** | Sí (auto) | Sí (auto, internos) |

**Temperaturas / general (PETG):**
- Boquilla **250–260 °C** · Cama **70–80 °C** (usar el preset de PETG del H2D).
- Ventilador **30–50 %** (no más: PETG necesita poca refrigeración para buena adhesión entre capas).
- Velocidad: dejá el perfil PETG estándar (no acelerar de más; PETG hace stringing).
- Secá el filamento si estuvo abierto (PETG absorbe humedad → stringing).

**Orientación recomendada:**
- **Grip:** plano sobre la cama (cara grande abajo, 4.5 mm de alto). Sin soportes. Trivial.
- **Pescador:** parado como viene el STL (apoyado en las patas). Activá **soportes tipo árbol** para
  los ganchos/brazos en voladizo. Brim sí (pieza alta y de base chica).
- **Tapa:** apoyada con la **cara curva exterior hacia abajo** (el canal en C abre hacia arriba, las
  pestañas quedan arriba). Soportes solo si el slicer marca voladizos en las alas.
- **Body:** con la **boca abierta (+X) hacia arriba**, para que la cavidad y los postes internos
  impriman sin soporte interno difícil. Brim sí. Dejá soportes automáticos para los voladizos internos.
- En todos: usá **"Auto-orient"** y revisá la vista de soportes/voladizos antes de imprimir.

**Ferretería necesaria (no se imprime):**
- **2 × tornillos M3** (para Grip ↔ Pescador). Sirven autorroscantes M3 o M3 con tuerca.
  Los agujeros quedaron Ø3.33 mm (paso para M3).

---

## Orden de armado sugerido
1. Imprimí y verificá **Grip** y **Pescador**; probá que asienten en la boca de la guitarra (Ø85).
2. Atornillá Grip + Pescador prensando la madera de la tapa de la guitarra (2.9 mm) con los M3.
3. Montá el **Body** en el brazo del conjunto.
4. Colocá el **switch** (hueco 20×10) y pasá el **cable** por la salida 5×5 de la base.
5. Encastrá la **Tapa** (snap). Probá el ajuste; tuneá pestañas si hace falta.
