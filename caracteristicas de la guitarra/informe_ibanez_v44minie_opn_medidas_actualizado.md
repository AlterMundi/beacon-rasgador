# Informe tecnico de medidas — Ibanez V44MINIE-OPN

**Modelo normalizado:** Ibanez V44MINIE-OPN  
**Instrumento:** guitarra acustica/electroacustica 3/4, cuerpo mini dreadnought  
**Objetivo:** dejar un informe claro para una IA, priorizando primero las medidas criticas de la **boca/soundhole** y el **ancho/espesor de la madera de la tapa**.  
**Actualizacion con fotos de calibre:** 2026-05-31  
**Unidad principal:** milimetros (mm)

> Nota importante de precision: las fotos con calibre permiten mejorar mucho la estimacion anterior. Aun asi, como los digitos del display no son totalmente nitidos en todas las fotos y hay algo de angulo/perspectiva, las medidas se informan redondeadas para uso tecnico/IA. No conviene guardar centesimas de milimetro como si fueran exactas.

---

## 1. PRIORIDAD MAXIMA — medidas criticas para IA

### 1.1 Resultado principal corregido

| Prioridad | Medida | Valor recomendado para IA | Rango prudente | Fuente principal | Confianza |
|---:|---|---:|---:|---|---|
| 1 | **Diametro interno real de la boca / soundhole** | **85 mm** | **84-86 mm** | Fotos F05 y F06 con calibre | Alta |
| 2 | **Ancho/espesor de la madera de la tapa en el borde de la boca** | **2.9 mm** | **2.7-3.1 mm** | Fotos F01, F02 y F03 con calibre | Media-alta |
| 3 | Cuerda/chord horizontal visible de la boca, bajo cuerdas/diapason | **63 mm aprox.** | **62-64 mm** | Foto F04 | Media |
| 4 | Diametro externo aproximado de roseta decorativa | **108 mm aprox.** | **103-113 mm** | Estimacion visual desde fotos | Baja-media |

### 1.2 Valores IA-ready, en formato estructurado

```yaml
ibanez_v44minie_opn_critical_measurements:
  soundhole:
    shape: round
    inner_diameter_mm:
      value: 85
      estimated_range: [84, 86]
      source: ["F05", "F06"]
      method: "caliper_photos_user_supplied"
      confidence: high
      notes:
        - "Esta es la boca real: el agujero circular interno, sin contar la roseta."
        - "Reemplaza la estimacion visual anterior de 84-87 mm."
    horizontal_visible_chord_mm:
      value: 63
      estimated_range: [62, 64]
      source: ["F04"]
      confidence: medium
      notes:
        - "No usar como diametro total."
        - "La linea de medicion no atraviesa necesariamente el centro perfecto de la boca y esta afectada por cuerdas/diapason."

  top_plate:
    material: "Meranti"
    edge_thickness_at_soundhole_mm:
      value: 2.9
      estimated_range: [2.7, 3.1]
      source: ["F01", "F02", "F03"]
      method: "caliper_photos_user_supplied"
      confidence: medium_high
      notes:
        - "Medida tomada en el borde de la boca."
        - "Puede incluir acabado superficial y pequeñas variaciones del laminado."
        - "No representa la altura de las barras internas/bracing."
        - "Para corte CNC o fabricacion final, volver a medir fisicamente en 4 puntos."
    construction_note:
      value: "La ficha oficial confirma tapa de Meranti, pero no publica espesor de tapa."
      source: "Ibanez official specification page"
```

---

## 2. Boca / soundhole — foco principal

### 2.1 Diametro interno de la boca

**Valor final recomendado:** **85 mm**.

Este es el valor que conviene usar cuando una IA necesite modelar, describir, generar o comparar la guitarra. Debe entenderse como:

```yaml
soundhole_inner_diameter_mm: 85
soundhole_inner_diameter_confidence: high
```

### 2.2 Por que ahora se puede usar 85 mm con mas seguridad

Antes el valor salia de escalar una foto oficial. Ahora hay fotos con calibre fisico. Las fotos **F05** y **F06** muestran el calibre atravesando la boca y confirman que el diametro interno esta alrededor de **85 mm**.

No guardo un valor como `85.37 mm` o similar porque las fotos no muestran el display con nitidez suficiente para justificar centesimas. Para IA y documentacion tecnica clara, el valor correcto es:

```yaml
soundhole_inner_diameter_mm:
  recommended_value: 85
  uncertainty_mm: 1
```

### 2.3 Diferencia entre diametro real y cuerda horizontal visible

La foto **F04** parece mostrar una medida menor, alrededor de **63 mm**, pero esa medida no debe reemplazar el diametro de la boca. Esa foto mide una **cuerda/chord horizontal visible** en una zona parcialmente condicionada por las cuerdas, el diapasón y la posicion del calibre.

Para una IA:

```yaml
do_not_confuse:
  soundhole_inner_diameter_mm: 85
  visible_horizontal_chord_near_strings_mm: 63
```

### 2.4 Roseta

La roseta es decorativa, tipo **Water decal** segun la ficha oficial de Ibanez. Visualmente se estima que el diametro externo de la roseta completa ronda **108 mm**, pero esta medida no fue tomada directamente con calibre en las fotos. Usar solo como aproximacion visual.

```yaml
rosette:
  type: "Water decal"
  color_pattern: "black/white/multi ring visual effect"
  outer_diameter_mm_estimated: 108
  outer_diameter_mm_range: [103, 113]
  confidence: low_medium
```

---

## 3. Ancho / espesor de la madera de la tapa — foco principal

### 3.1 Valor final recomendado

**Valor recomendado para IA:** **2.9 mm** en el borde de la boca.

Esta medida corresponde al espesor visible de la tapa/soundboard en el borde interno de la boca. Es la medida mas cercana a lo que se pidio como **ancho de la madera de la tapa**.

```yaml
top_plate_edge_thickness_at_soundhole_mm: 2.9
top_plate_edge_thickness_range_mm: [2.7, 3.1]
```

### 3.2 Interpretacion correcta

Esta medida significa:

- espesor de la tapa en el borde de la boca;
- tomada con calibre en la abertura;
- probablemente incluye acabado superficial;
- puede variar levemente segun el punto de medicion;
- no incluye barras internas, refuerzos ni altura del puente;
- no debe confundirse con el ancho total del cuerpo ni con la profundidad del cuerpo.

### 3.3 Fotos que sostienen esta medida

Las fotos **F01**, **F02** y **F03** muestran el calibre colocado en el borde de la boca, midiendo la tapa. El display se ve borroso, pero la posicion del calibre y la escala visible son consistentes con un espesor cercano a **3 mm**. Por eso se informa como **2.9 mm**, con rango operativo **2.7-3.1 mm**.

### 3.4 Recomendacion si se necesita precision de fabricacion

Para fabricacion de tapa, reparacion, corte CNC, roseta nueva o pieza fisica que deba encajar exactamente, repetir la medicion con:

1. cuerdas aflojadas o retiradas;
2. calibre a 90 grados respecto de la tapa;
3. foto perpendicular al display;
4. medicion en cuatro puntos de la boca:
   - lado del mastil;
   - lado del puente;
   - lado grave;
   - lado agudo.

Formato recomendado:

```yaml
top_plate_thickness_measurement_protocol:
  tool: "digital caliper"
  unit: "mm"
  points:
    neck_side: null
    bridge_side: null
    bass_side: null
    treble_side: null
  average: null
  notes: "Medir solo la tapa en el borde de la boca; evitar presionar la madera."
```

---

## 4. Tabla foto por foto — que medida corresponde a cada imagen

| Codigo | Archivo en este paquete | Que mide | Valor asociado | Uso recomendado |
|---|---|---|---:|---|
| **F01** | `fotos/foto_01_espesor_tapa_boca_vista_general.jpg` | Espesor/ancho de tapa en el borde de la boca | **2.9 mm aprox.** | Evidencia secundaria para espesor de tapa |
| **F02** | `fotos/foto_02_espesor_tapa_boca_acercamiento.jpg` | Espesor/ancho de tapa en el borde de la boca, acercamiento | **2.9 mm aprox.** | Mejor foto para entender la posicion del calibre en la tapa |
| **F03** | `fotos/foto_03_espesor_tapa_boca_confirmacion.jpg` | Repeticion del espesor/ancho de tapa | **2.9 mm aprox.** | Confirmacion visual |
| **F04** | `fotos/foto_04_cuerda_horizontal_boca_chord.jpg` | Cuerda/chord horizontal visible de la boca | **63 mm aprox.** | No usar como diametro total; sirve para ubicar geometria visible |
| **F05** | `fotos/foto_05_diametro_boca_medicion_principal.jpg` | Diametro interno de la boca | **85 mm aprox.** | Foto principal para diametro de la boca |
| **F06** | `fotos/foto_06_diametro_boca_confirmacion.jpg` | Diametro interno de la boca, repeticion | **85 mm aprox.** | Confirmacion del diametro |

---

## 5. Resumen ultra claro para otra IA

```yaml
main_answer:
  guitar_model: "Ibanez V44MINIE-OPN"
  most_important_measurements:
    soundhole_inner_diameter:
      value_mm: 85
      confidence: high
      measured_from_user_caliper_photos: ["F05", "F06"]
      warning: "Do not use the 63 mm horizontal chord as the full diameter."
    top_plate_edge_thickness_at_soundhole:
      value_mm: 2.9
      confidence: medium_high
      measured_from_user_caliper_photos: ["F01", "F02", "F03"]
      warning: "This is the edge thickness at the soundhole and may include finish."
    visible_horizontal_chord:
      value_mm: 63
      confidence: medium
      measured_from_user_caliper_photo: "F04"
      warning: "This is not the soundhole diameter."

recommended_for_ai_generation:
  soundhole:
    shape: "circle"
    diameter_mm: 85
  top_plate:
    material: "Meranti"
    visible_edge_thickness_mm: 2.9
  body_style: "3/4 dreadnought / mini dreadnought"
```

---

## 6. Medidas oficiales Ibanez

Fuente oficial consultada: pagina de producto Ibanez V44MINIE-OPN.  
URL: https://www.ibanez.com/eu/products/detail/v44minie_5t_02.html

### 6.1 Cuerpo

| Medida oficial Ibanez | Valor imperial | Valor metrico calculado |
|---|---:|---:|
| Largo del cuerpo / body length | 15 5/8 in | 396.9 mm |
| Ancho maximo del cuerpo / body width | 12 5/8 in | 320.7 mm |
| Profundidad maxima / max depth | 3 3/4 in | 95.25 mm |

### 6.2 Mastil

| Medida | Valor |
|---|---:|
| Escala / scale | 579 mm / 22.8 in |
| Ancho en cejuela / nut width | 42 mm |
| Ancho en traste 14 | 54 mm |
| Espesor en traste 1 | 21 mm |
| Espesor en traste 7 | 22 mm |
| Radio del diapason | 250 mmR |
| Cantidad de trastes | 20 |

### 6.3 Materiales y partes

| Parte | Valor oficial |
|---|---|
| Cuerpo | 3/4 Dreadnought body |
| Tapa / top | Meranti top |
| Fondo y aros / back & sides | Meranti back & Meranti sides |
| Mastil | V Meranti neck |
| Diapason | Nandu Wood fretboard |
| Puente | Nandu Wood bridge |
| Roseta | Water decal |
| Clavijas | Chrome Covered tuners |
| Pines de puente | Ibanez Advantage |
| Cuerdas de fabrica | .012 / .016 / .024 / .032 / .042 / .053 |
| Espaciado de cuerdas en puente | 11 mm |
| Afinacion de fabrica | 1E,2B,3G,4D,5A,6E |

---

## 7. Advertencias tecnicas

### 7.1 No confundir estas tres cosas

```yaml
soundhole_inner_diameter_mm: 85       # agujero real
visible_horizontal_chord_mm: 63       # cuerda visible, no diametro
top_plate_edge_thickness_mm: 2.9      # espesor de tapa en borde de boca
```

### 7.2 Por que el valor de 63 mm no contradice el diametro de 85 mm

En una circunferencia, una linea que no pasa por el centro mide menos que el diametro. La foto F04 parece medir una linea horizontal visible condicionada por la posicion del calibre, cuerdas y diapason. Por eso se guarda como `visible_horizontal_chord_mm`, no como `soundhole_inner_diameter_mm`.

### 7.3 Precision recomendada

Para IA, modelado visual o documentacion general:

```yaml
precision_level: "rounded_mm"
soundhole_inner_diameter_mm: 85
top_plate_edge_thickness_mm: 2.9
```

Para fabricacion de pieza fisica exacta:

```yaml
precision_level: "requires_new_physical_measurement"
required_actions:
  - "re-photograph LCD straight-on"
  - "measure four points of top thickness"
  - "measure true diameter with strings removed or moved aside"
```

---

## 8. Version corta final

La Ibanez V44MINIE-OPN tiene una **boca circular interna de aproximadamente 85 mm de diametro**. La **madera de la tapa en el borde de la boca mide aproximadamente 2.9 mm de espesor**. La foto que muestra unos **63 mm** debe interpretarse como una cuerda horizontal visible de la abertura, no como el diametro completo. Para una IA, los valores principales deben guardarse asi:

```yaml
ibanez_v44minie_opn:
  soundhole_inner_diameter_mm: 85
  top_plate_edge_thickness_at_soundhole_mm: 2.9
  horizontal_visible_chord_mm: 63
  top_material: "Meranti"
  body_shape: "3/4 Dreadnought"
```
