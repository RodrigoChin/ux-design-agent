# ui-ux-con-referencias

Skill portable para Claude Code, Codex y otros agentes.
Resuelve esto: un agente sin referencias construye la UI
genérica de siempre, no te gusta, y empiezas a iterar a ciegas.
Y un agente con demasiado proceso convierte un cambio
pequeño en un proyecto completo.

Esta skill define el problema con evidencia, diseña la
experiencia antes del visual, busca referencias solo si
hacen falta, propone una decisión justificada, construye
respetando el sistema existente y valida con evidencia
declarada.

## Instalación

Desde el repo `ux-design-agent`:

```bash
bash install.sh --skill ui-ux-con-referencias
```

O manual:

```bash
cp -r skills/ui-ux-con-referencias ~/.claude/skills/
cp -r skills/ui-ux-con-referencias ~/.codex/skills/
```

El instalador copia `SKILL.md`, `README.md`, `references/`,
`examples/` y `evaluation/` completos. Si ya existe una
copia instalada, la mueve a `<skill>.bak-<fecha>` antes
de sustituirla, no la borra.

## Cómo trabaja

No pregunta obligatoriamente por modo guiado/autónomo ni
por componente/web. Deduce el alcance de la petición y
respeta tus preferencias explícitas.

- Por defecto, resuelve detalles reversibles y documenta
  supuestos. Pregunta solo lo que cambia objetivo, alcance
  o dirección, y agrupa las preguntas en un solo bloque.
- En modo guiado, revisa en hitos: brief, decisión visual
  y entrega. No pide revisión por cada componente.
- Elige el recorrido según el tamaño: ligero para un
  cambio pequeño, completo para una pantalla o flujo,
  completo con arquitectura y validación para una app
  o landing nueva.

Pasos: 1 Brief y evidencia, 2 Arquitectura y experiencia,
3 Referencias y decisión, 4 Sistema de diseño,
5 Implementación, 6 Validación y entrega.

Los recursos de cada paso viven en `references/` y se
cargan solo cuando tocan: `brief-evidencia.md`,
`arquitectura-ux.md`, `referencias-decisiones.md`,
`sistema-diseno.md`, `validacion.md` y `decisiones.md`.

## Los dos modos de referencia

No se preguntan: se deducen de tu petición. Si pides un
componente concreto, Modo A; si pides el estilo de una
web o app, o pasas un enlace, Modo B; si no pides ninguno,
no hay modo.

**Modo A — Un componente para adaptar**

Ya existe la pantalla y solo falta un componente: una tabla,
una card, un sidebar, un selector de plan.

**Modo B — Usar una web de referencia**

Se quiere el estilo completo de una web o app como referencia.
Tú pasas el enlace real, o el agente busca candidatas
verificables. Si das el enlace, esa web manda.

“Copiar / adaptar” significa tomar el patrón visual:
layout, jerarquía, estructura y estados. Nunca copiar
código, imágenes, logos, textos, marca ni material sin
licencia.

Las referencias son opcionales. Un sistema existente o una
referencia aprobada puede ser suficiente. No se exigen 3
opciones por obligación.

**Decisión visual y elección:** por defecto, en modo
autónomo, el agente recomienda una opción justificada y
la construye sin esperar. En modo guiado, o cuando pides
opciones, presenta 2-3 alternativas en el hito de
decisión visual, espera tu elección y construye solo
después de ella.

## Ejemplos concretos

### Ejemplo autónomo — tabla de pagos

> Usa la skill ui-ux-con-referencias en Modo A para buscar
> una tabla de pagos para el CRM de FitFlow.
>
> Contexto: admin de gym, web, Vue 3. La tabla debe mostrar
> miembro, plan, monto, fecha, estado (al corriente / vencido)
> y acción de registrar pago. Quiero copiar su forma de mostrar
> pagos vencidos, no toda la pantalla. Datos reales del proyecto,
> no lorem ipsum. Avanza sin preguntarme por cada detalle,
> documenta supuestos y pregúntame solo si algo cambia el
> alcance.

Qué debes recibir: 1 recomendación justificada con enlace
real, qué patrón se adaptaría de ella, pros y contras,
y la tabla construida, sin esperar tu elección. Es
autónomo: avanza sin preguntar por cada detalle, como
dice el prompt. Si quieres elegir entre opciones, pide
modo guiado o pide opciones explícitamente.

Detalle en `examples/ejemplo-componente-tabla-pagos.md`.

### Ejemplo guiado — dashboard de FitFlow

> Usa la skill ui-ux-con-referencias en Modo B, en modo
> guiado, para rediseñar el dashboard del CRM de FitFlow.
>
> Contexto: admin de gym, web responsive, Vue 3.
> Debe mostrar ingresos del mes, miembros activos,
> asistencia de hoy, renovaciones próximas y pagos recientes.
> Datos reales del proyecto, no lorem ipsum.
> Busca en Dribbble, Behance y Mobbin. Revísame el brief
> y la decisión visual antes de construir.

Qué debes recibir: brief confirmado, 3 dashboards candidatos
con recomendación justificada, tokens confirmados, y
construcción solo después de tu visto bueno en esos hitos.

Detalle en `examples/ejemplo-dashboard-fitflow.md`.

### Ejemplo grande — landing inmobiliaria

> Usa la skill ui-ux-con-referencias para crear la landing
> de Ciudad Central Mérida, terrenos en Tixkokob, Yucatán.
> Terrenos de 133 a 304.3 m², desde $678,300. Objetivo:
> captar leads. Lidera con terrenos, no con una casa.

Detalle en `examples/ejemplo-landing-inmobiliaria.md`.

### Ejemplo de otro stack — tabla de pedidos en React + Next.js

> Usa la skill ui-ux-con-referencias en Modo A para una
> tabla de pedidos del admin de una tienda en línea,
> React + Next.js + Tailwind CSS. Adapta su forma de
> mostrar el estado, no toda la pantalla. Datos reales,
> no lorem ipsum. Avanza sin preguntar por cada detalle.

Detalle en `examples/ejemplo-tabla-pedidos-react.md`.

### Ejemplo mediano — formulario existente

> Usa la skill ui-ux-con-referencias para mejorar el
> formulario de registro de pago del CRM de FitFlow.
> Hoy pierde los datos cuando hay un error. No rediseñes
> toda la pantalla, solo el formulario. Reutiliza los
> componentes existentes.

Detalle en `examples/ejemplo-formulario-existente.md`.

## Qué recibes al final

```
Modo y alcance: <pequeño / mediano / grande>
Decisión visual: <recomendación + razones + compromisos>
Referencia usada: <nombre + enlace verificado, o "sistema existente", o "ninguna, no hacía falta">
Tokens y sistema: <qué se reutilizó, qué se añadió>
Qué se construyó: <pantallas / componentes / archivos>
Cómo probarlo: <comandos y pasos exactos>
Validación: <qué se comprobó, cómo, y qué no pudo verificarse>
Supuestos: <lista corta>
```

## Evaluación

Los casos reproducibles están en `evaluation/casos.md`:
landing nueva, formulario existente, sistema establecido,
referencia aprobada, brief incompleto, entorno sin navegador
ni subagentes, más dos controles: consulta informativa y
cambio pequeño e inequívoco, que es edición directa sin
brief. La skill es general, no trae proyectos de prueba:
cada caso es una plantilla que se aplica a tu propio
proyecto, con sus datos reales y la referencia que tú
apruebes. Dos ejecuciones se comparan cuando usan el
mismo proyecto, los mismos datos y la misma referencia.
Cada caso registra entrada, resultado esperado, comportamiento
observado y aprobado / fallido / no ejecutado. Una lectura
del texto no demuestra que la skill funcione: hace falta
una sesión real con un agente.
