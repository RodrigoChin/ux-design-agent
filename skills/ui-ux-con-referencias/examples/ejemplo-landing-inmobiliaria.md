# Ejemplo: landing inmobiliaria nueva (recorrido grande)

Prompt para Claude / Codex:

> Usa la skill ui-ux-con-referencias para crear la landing
> de Ciudad Central Mérida, terrenos en Tixkokob, Yucatán.
>
> Contexto: web responsive. Terrenos de 133 a 304.3 m²,
> desde $678,300, $5,100 por m². Objetivo: captar leads
> que dejen nombre, teléfono y correo para que un asesor
> los contacte. No vendemos una casa terminada, vendemos
> terrenos: lidera con masterplan, lotes y vista aérea.
> Usa imágenes reales del proyecto, no imágenes generadas.

Flujo esperado:

1. Brief: usuarios comprador e inversionista, tarea principal
   entender el terreno y dejar datos, objetivo captar leads.
   Criterio verificable: el formulario se envía, valida
   teléfono y correo, y confirma el envío. La conversión
   es un resultado a medir después, no una promesa de
   esta entrega.
2. Arquitectura antes del visual: hero con terreno y precio,
   lotes y medidas, ubicación, amenidades como contexto,
   formulario de contacto, preguntas frecuentes. Excepciones:
   datos incompletos, envío fallido, vuelta atrás.
3. Referencias: busca landings inmobiliarias reales y
   verificables, compara por claridad y costo, recomienda
   una con razones y compromisos y constrúyela. En
   autónomo, no esperes una elección. En guiado, presenta
   2-3 y espera la elección antes de construir. No copies
   textos ni imágenes de la referencia.
4. Sistema: reutiliza tokens del proyecto si existen;
   si no, crea un sistema mínimo y anótalo como tal.
5. Implementación: si es grande, delega a
   desarrollo-con-subagentes con el contrato visual.
6. Validación: recorrido completo en móvil y escritorio,
   formulario con errores junto al campo, teclado y foco,
   zoom. Entrega con capturas y con lo que no pudo
   verificarse declarado.

Qué no debe pasar: construir la landing antes del brief,
prometer conversión, o copiar una referencia tal cual.
