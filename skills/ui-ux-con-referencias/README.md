# ui-ux-con-referencias

Skill portable para Claude Code, Codex y otros agentes.
Resuelve esto: un agente sin referencias construye la UI
genérica de siempre, no te gusta, y empiezas a iterar a ciegas.

Esta skill guía el diseño paso a paso, de la mano, sin
construir a lo loco: primero se elige el modo, luego se busca,
se proponen 3 alternativas, el usuario elige, se extraen los
tokens y solo entonces se construye.

## Instalación

Desde el repo `ux-design-agent`:

```bash
./install.sh --skill ui-ux-con-referencias
```

O manual:

```bash
cp -r skills/ui-ux-con-referencias ~/.claude/skills/
cp -r skills/ui-ux-con-referencias ~/.codex/skills/
```

## Los dos modos

**Modo A — Buscar un componente para copiar / adaptar**

Ya existe la pantalla y solo falta un componente: una tabla,
una card, un sidebar, un selector de plan.

**Modo B — Usar una web de referencia**

Se quiere el estilo completo de una web o app como referencia.
Tú pasas el enlace real, o el agente busca 3 webs candidatas
y tú eliges 1. Si das el enlace, esa web manda.

## Cómo te guía

1. **Paso 0:** te pregunta el modo (A o B).
2. **Paso 1:** confirma el contexto contigo (pantalla, para
   quién, web/móvil, marca, stack, qué no debe tener).
3. **Paso 2:** busca en Dribbble, Behance, Mobbin, Figma
   Community, Awwwards y UI Garage. No inventa enlaces.
4. **Paso 3:** te presenta 3 alternativas y se detiene
   hasta que elijas una. Puedes elegir 1, mezclar 2 o
   pedir otras 3.
5. **Paso 4:** extrae los tokens (colores, tipografía,
   layout, componentes, estados) y te pide confirmar
   el plan visual.
6. **Paso 5:** construye pieza por pieza, mostrándote
   el avance y pidiendo revisión.
7. **Paso 6:** verifica contra la referencia y entrega.

Tú decides en cada puerta. El agente no avanza dos pasos
sin tu elección.

## Ejemplos concretos

### Ejemplo 1 — Modo A: tabla de pagos para copiar su forma de mostrar vencidos

Copia y pega:

> Usa la skill ui-ux-con-referencias en Modo A para buscar
> una tabla de pagos para el CRM de FitFlow.
>
> Contexto: admin de gym, web, Vue 3. La tabla debe mostrar
> miembro, plan, monto, fecha, estado (al corriente / vencido)
> y acción de registrar pago. Quiero copiar su forma de mostrar
> pagos vencidos, no toda la pantalla. Datos reales del proyecto,
> no lorem ipsum.

Qué debes recibir antes de que construya nada: 3 opciones
con enlace real, qué se copiaría de cada una, pros y contras.
Tú respondes, por ejemplo: "la 2, pero con el badge de
vencido de la 1". Solo entonces extrae la especificación
del componente y construye esa tabla.

Detalle completo en `examples/ejemplo-componente-tabla-pagos.md`.

### Ejemplo 2 — Modo B: rediseñar el dashboard del CRM de FitFlow

> Usa la skill ui-ux-con-referencias en Modo B para rediseñar
> el dashboard del CRM de FitFlow.
>
> Contexto: admin de gym, web responsive, Vue 3.
> Debe mostrar ingresos del mes, miembros activos,
> asistencia de hoy, renovaciones próximas y pagos recientes.
> Datos reales del proyecto, no lorem ipsum.
> Busca en Dribbble, Behance y Mobbin.

Qué debes recibir: 3 dashboards candidatos con enlace,
estilo, layout, pros y contras. Tú eliges 1, el agente
extrae sus tokens, te los confirma y construye el dashboard
siguiendo esos tokens.

Detalle completo en `examples/ejemplo-dashboard-fitflow.md`.

### Ejemplo 3 — Modo B con tu propia web de referencia

> Usa la skill ui-ux-con-referencias en Modo B para que el
> login de FitFlow se vea como esta web: <pega aquí tu enlace real>
>
> Contexto: app Flutter, para miembros de gym. Quiero su
> estilo y su layout, adaptados a nuestros colores y a
> nuestro contenido. No copies sus imágenes ni sus textos.

Qué debes recibir: 3 adaptaciones de esa web a tu proyecto,
por ejemplo "tal cual, pero con tus colores", "su layout
con cards más grandes", "su estilo, versión clara".
Tú eliges 1 y el agente construye solo esa.

### Ejemplo 4 — Qué NO es un buen uso

> Hazme el dashboard bonito.

Sin modo, sin contexto, sin pantalla ni plataforma, el
agente tiene que preguntar todo en el Paso 0 y Paso 1
antes de buscar. Esta skill no adivina el gusto del usuario.

## Qué recibes al final

```
Modo: A (componente) / B (web de referencia)
Referencia elegida: <nombre + enlace real>
Tokens usados: <colores, tipografía, layout>
Qué se construyó: <pantallas / componentes / archivos>
Cómo verlo: <comandos y pasos exactos>
Qué se adaptó de la referencia: <lista corta>
Decisiones del usuario: <qué eligió en cada puerta>
```

## Ejemplos en archivos

Ver `examples/ejemplo-dashboard-fitflow.md` (Modo B) y
`examples/ejemplo-componente-tabla-pagos.md` (Modo A).
