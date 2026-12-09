# ux-design-agent

Agent skills for UX/UI design in Claude Code and Codex. Search real UI references, propose a justified decision, and build it — with options for you to choose when you ask for them.

> El nombre es histórico: esto son skills, no un agente
> que corre solo. No se renombra el repo para no romper
> enlaces e instalaciones existentes.

Skills in formato Agent Skills (SKILL.md), sin dependencias de herramientas propietarias.

## Skills

| Skill | Qué hace |
|---|---|
| `ui-ux-con-referencias` | **Problema:** el agente construye una UI genérica que al usuario no le gusta, y se itera a ciegas. **Solución:** define el problema con evidencia, diseña la experiencia antes del visual, busca referencias solo si hacen falta, propone una decisión justificada, reutiliza el sistema existente y valida con evidencia declarada. Proceso proporcional: ligero para cambios pequeños, completo para pantallas y proyectos nuevos. |
| `desarrollo-con-subagentes` | **Problema:** una tarea mediana en un solo prompt sale a medias, sin probar y con backend/frontend desalineados. **Solución:** la reparte entre subagentes especialistas (backend, frontend, tests, revisor), con contratos, integración y verificación final antes de entregar. Apoya a la skill de UI/UX en la construcción, solo cuando delegar aporte valor. |

## Instalación

### Opción 1 — instalador (recomendada)

```bash
git clone https://github.com/RodrigoChin/ux-design-agent.git
cd ux-design-agent
bash install.sh
```

Usa `bash install.sh`, no `./install.sh`: un clon fresco
puede traer el script sin permiso de ejecución.

El instalador detecta qué tienes instalado y copia las skills a:

- Claude Code: `~/.claude/skills/<skill>/`
- Codex: `~/.codex/skills/<skill>/`

Opciones:

```bash
bash install.sh --claude    # solo Claude Code
bash install.sh --codex     # solo Codex
bash install.sh --all       # ambos (por defecto, según lo detectado)
bash install.sh --list      # ver skills disponibles
bash install.sh --skill ui-ux-con-referencias --claude
```

### Opción 2 — una sola línea

```bash
TMP=$(mktemp -d) && git clone https://github.com/RodrigoChin/ux-design-agent.git "$TMP/ux-design-agent" && bash "$TMP/ux-design-agent/install.sh" && rm -rf "$TMP"
```

Clona el repo a un temporal y corre el instalador desde
ahí, con `bash`. No uses `curl ... | bash` con
`install.sh`: el script necesita la carpeta `skills/`
junto a él y falla con `BASH_SOURCE[0]: unbound variable`
si se ejecuta por tubería.

### Opción 3 — manual

```bash
git clone https://github.com/RodrigoChin/ux-design-agent.git
cp -r ux-design-agent/skills/ui-ux-con-referencias ~/.claude/skills/
cp -r ux-design-agent/skills/ui-ux-con-referencias ~/.codex/skills/
```

### Opción 4 — Claude Code como plugin

```bash
/plugin marketplace add RodrigoChin/ux-design-agent
/plugin install ux-design-agent
```

## Uso

Después de instalar, pídele al agente que use la skill:

> Usa la skill ui-ux-con-referencias para rediseñar el dashboard del CRM de FitFlow, para admin de gym, web, con los datos reales que ya tiene.

Ver el README de cada skill en `skills/<skill>/README.md` para ejemplos completos.

La skill principal `ui-ux-con-referencias` es una orquestadora breve. Los procedimientos especializados viven en `skills/ui-ux-con-referencias/references/` y se cargan solo cuando tocan: brief y evidencia, arquitectura, referencias y decisiones, sistema de diseño, validación y plantilla de decisiones. Los casos de evaluación reproducibles están en `skills/ui-ux-con-referencias/evaluation/casos.md`.

El instalador copia `SKILL.md`, `README.md`, `references/`, `examples/` y `evaluation/` completos para Claude Code y Codex. Si ya existe una copia instalada de la skill, la mueve a `<skill>.bak-<fecha>` antes de sustituirla, no la borra.

## Añadir una skill nueva

1. Crea `skills/<nombre>/SKILL.md` con frontmatter `name` y `description`.
2. Añade `skills/<nombre>/README.md` con instalación y ejemplo.
3. Añádela a la tabla de arriba y a `install.sh` (se detecta sola desde `skills/`, no hay lista fija que mantener).
4. Prueba `bash install.sh --list` y una instalación en limpio.

## Licencia

MIT. Ver `LICENSE`.
