# ui-ux-con-referencias

Skill portable para Claude Code, Codex y otros agentes.
Guía el diseño paso a paso, de la mano, sin construir a lo loco:
primero se elige el modo, luego se busca, se proponen 3
alternativas, el usuario elige, se extraen los tokens y solo
entonces se construye.

## Los dos modos

**Modo A — Buscar un componente para copiar / adaptar**

Ya existe la pantalla y solo falta un componente: una tabla,
una card, un sidebar, un selector de plan.

> Usa la skill ui-ux-con-referencias en Modo A para buscar
> una tabla de pagos para el CRM de FitFlow. Quiero copiar
> su forma de mostrar pagos vencidos.

**Modo B — Usar una web de referencia**

Se quiere el estilo completo de una web o app como referencia.

> Usa la skill ui-ux-con-referencias en Modo B para rediseñar
> el dashboard del CRM de FitFlow. Quiero usar como referencia
> esta web: https://ejemplo.com

Si no das una web, el agente busca 3 webs candidatas y tú
eliges 1. Si das el enlace, esa web manda.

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

## Cómo te guía

1. **Paso 0:** te pregunta el modo (A o B).
2. **Paso 1:** confirma el contexto contigo.
3. **Paso 2:** busca en Dribbble, Behance, Mobbin, Figma
   Community, Awwwards y UI Garage.
4. **Paso 3:** te presenta 3 alternativas y se detiene
   hasta que elijas una.
5. **Paso 4:** extrae los tokens y te pide confirmar el
   plan visual.
6. **Paso 5:** construye pieza por pieza, mostrándote
   el avance y pidiendo revisión.
7. **Paso 6:** verifica contra la referencia y entrega.

Tú decides en cada puerta. El agente no avanza dos pasos
sin tu elección.

## Ejemplos

Ver `examples/ejemplo-dashboard-fitflow.md` (Modo B) y
`examples/ejemplo-componente-tabla-pagos.md` (Modo A).
