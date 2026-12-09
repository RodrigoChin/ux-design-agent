---
name: ui-ux-con-referencias
description: Cuando el usuario pide construir o rediseñar UI para un equipo sin diseñador UX/UI, define el problema con la evidencia disponible, diseña la experiencia antes del acabado visual, busca referencias verificables solo si hacen falta, propone una decisión justificada, construye respetando el sistema y los contratos existentes, y valida con evidencia declarada. Deduce el alcance de la petición, resuelve detalles reversibles sin preguntar, y pregunta solo lo que cambia objetivo, alcance o dirección. Úsala antes de escribir código de UI, no después.
---

# UI/UX con referencias

## Problema que resuelve

Un agente sin referencias construye la UI genérica de siempre,
el usuario no queda conforme y empieza a iterar a ciegas.
Un agente con demasiado proceso, en cambio, convierte un
cambio pequeño en un proyecto completo.

Esta skill ordena el trabajo: primero entender lo esencial,
luego diseñar la experiencia, luego decidir el visual con
referencias solo si hacen falta, y al final construir y
validar con evidencia. El usuario decide lo importante;
el agente resuelve lo reversible y lo documenta.

## Alcance y proporción

Elige el recorrido según el tamaño. No exijas documentos
sin utilidad.

- **Mínimo e inequívoco:** cambiar un texto, un color de un
  estado o un dato visible, cuando la petición dice qué,
  dónde y por qué valor, sin ambigüedad. Edición directa:
  haz el cambio, comprueba solo ese componente y entrega.
  Sin brief de 5 líneas, sin separar hechos, inferencias,
  supuestos y pendientes, sin referencias y sin registro
  de decisiones.
- **Pequeño:** un componente, un texto, un estado, un arreglo
  visual, cuando hay alguna duda sobre cómo debe quedar.
  Recorrido ligero: brief corto solo si hace falta, reutiliza
  el sistema, valida ese componente. Sin arquitectura completa,
  sin 3 referencias, sin registro de decisiones salvo que
  cambie algo relevante.
- **Mediano:** una pantalla o un flujo, como un formulario o
  un dashboard. Recorrido completo del Paso 1 al 6, pero
  sin investigar como si fuera una app nueva.
- **Grande:** una app o landing nueva, o un rediseño completo.
  Recorrido completo, con arquitectura, referencias y
  validación en navegador cuando haya herramientas.

- **Sí:** una pantalla, un flujo, un componente, un rediseño,
  o una app por pantallas.
- **No:** copiar assets, imágenes, logos, textos ni código
  de una referencia. Solo estilo, layout, estructura y
  patrones. Tampoco es para lógica de negocio ni backend,
  salvo lo necesario para que la UI funcione.

## Autonomía

No preguntes obligatoriamente por modo guiado/autónomo ni
por componente/web. Deduce el alcance de la petición y
respeta preferencias explícitas del usuario.

- Por defecto, resuelve detalles reversibles dentro del
  alcance acordado y documenta los supuestos. Un detalle
  reversible es uno que se puede cambiar sin rehacer el
  trabajo, por ejemplo un espaciado o un texto secundario.
- Pregunta solo cuando la respuesta afecte materialmente
  al objetivo, al alcance o a la dirección visual.
- Agrupa las preguntas en un solo bloque, no una por
  componente ni una por mensaje.
- En modo guiado, concentra revisiones en hitos: brief,
  decisión visual y entrega. No pidas revisión por cada
  componente.
- Si el usuario pide explícitamente modo guiado, respétalo.
  Si pide modo autónomo, avanza y documenta supuestos.
- Detente solo si falta información esencial o una decisión
  cambia el alcance. Una duda esencial bloquea solo el
  trabajo que depende de ella, no todo el resto.

## Flujo

### 1. Brief y evidencia

Excepción: si el cambio es mínimo e inequívoco, salta este
paso. Edita directamente y comprueba solo ese componente.

En los demás casos, lee `references/brief-evidencia.md`.

Lee el repositorio, README, sistema de diseño y datos reales
antes de preguntar. No preguntes lo que el repo ya responde.

Entrega un brief corto: usuarios, tareas principales, objetivo
de negocio, plataforma, restricciones y criterios de éxito
verificables. Separa hechos observados, inferencias, supuestos
y preguntas pendientes. No presentes inferencias como hechos.
No inventes métricas, usuarios ni resultados.

Distingue criterios verificables de entrega, por ejemplo
“el formulario se envía y muestra error por campo”, de
resultados de negocio que requieren medición posterior,
por ejemplo “aumentar conversión”. No prometas ahorro de
tiempo ni conversión sin evidencia.

### 2. Arquitectura y experiencia

Lee `references/arquitectura-ux.md` cuando corresponda:
siempre en recorridos medianos y grandes, solo lo necesario
en recorridos pequeños.

Define estructura, navegación, recorrido principal y
excepciones relevantes, antes del acabado visual.
Trabaja con contenido realista: textos largos, datos
incompletos, traducciones y cantidades variables.
Incluye microcopy, formularios y prevención de errores.

La arquitectura precede al acabado cuando corresponda.
No exijas un documento de arquitectura para un cambio
pequeño que no lo necesita.

### 3. Referencias y decisión

Lee `references/referencias-decisiones.md`.

Las referencias son opcionales según el contexto. Un sistema
existente o una referencia aprobada puede ser suficiente.
No exijas buscar inspiración externa ni generar 3 opciones
por obligación. No exijas 3 alternativas cuando ya existe
una dirección aprobada.

Cuando busques, usa fuentes útiles y verificables, sin
limitarlas innecesariamente a una lista cerrada. Los sitios
habituales son Dribbble, Behance, Mobbin, Figma Community,
Awwwards, UI Garage y Tailwind UI / shadcn, pero si otra
fuente verificable encaja mejor, úsala y di por qué.
Verifica cada enlace: si no se puede verificar, dilo.
Si no hay acceso web, usa material disponible en el repo
y declara qué no pudo verificarse.

Compara por adecuación al usuario, claridad, accesibilidad
y costo de implementación. Recomienda una opción con
razones y compromisos. Diferencia inspiración visual de
copia de código, marca o material sin licencia.

### 4. Sistema de diseño

Lee `references/sistema-diseno.md`.

Reutiliza el sistema existente antes de crear otro.
Documenta tokens, componentes, variantes, estados y
reglas responsive solo para lo que se toca en esta tarea.
Cubre carga, vacío, error, éxito, foco, selección y
deshabilitado cuando corresponda.
Evita que personalizaciones posteriores rompan legibilidad
o composición.

### 5. Implementación

Respeta stack, arquitectura, contratos de datos e
instrucciones del repositorio. Separa decisiones visuales
de cambios de lógica de negocio. Si cambias contratos o
lógica, hazlo solo dentro del alcance autorizado.

Usa `desarrollo-con-subagentes` solo cuando la delegación
aporte valor y existan tareas independientes. No la actives
para ejecutar build o tests: la comprobación técnica sigue
siendo necesaria aunque no se usen subagentes, y se hace
directamente con las herramientas del proyecto.

Sin subagentes, trabaja directamente. No simules revisiones
independientes.

### 6. Validación y entrega

Lee `references/validacion.md`.

Valida según corresponda: recorridos completos, contenido
variable, responsive, teclado, foco, formularios, zoom y
movimiento reducido. Distingue comprobaciones automáticas,
revisión manual y pruebas con usuarios.

Sin navegador, no declares validación visual completa.
Sin subagentes, no declares revisión independiente.
No añadas dependencias solo para cumplir una checklist
si las herramientas existentes bastan.

Entrega con evidencia disponible y declara lo que no pudo
verificarse. Guarda las decisiones donde corresponda,
según `references/decisiones.md`. Para cambios menores,
no crees registros redundantes.

```
Modo y alcance: <pequeño / mediano / grande>
Decisión visual: <recomendación + razones + compromisos>
Referencia usada: <nombre + enlace verificado, o "sistema existente", o "ninguna, no hacía falta">
Tokens y sistema: <qué se reutilizó, qué se añadió>
Qué se construyó: <pantallas / componentes / archivos>
Cómo probarlo: <comandos y pasos exactos>
Validación: <qué se comprobó, cómo, y qué no pudo verificarse>
Supuestos: <lista corta>
Pendientes: <si hay alguno>
```

## Errores comunes

- Construir antes de entender lo esencial.
- Preguntar lo que el repositorio ya responde.
- Exigir 3 opciones cuando ya hay una dirección aprobada.
- Presentar una inferencia como hecho o inventar una métrica.
- Crear un sistema nuevo cuando ya existe uno.
- Declarar validación completa sin navegador ni pruebas.
- Convertir un cambio pequeño en un proceso completo.
- Simular una revisión independiente cuando se trabajó solo.
