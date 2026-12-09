# ux-design-agent

Agent skills for UX/UI design in Claude Code and Codex. Search real UI references, propose alternatives, let the user choose, and build the chosen design with subagents.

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
./install.sh
```

El instalador detecta qué tienes instalado y copia las skills a:

- Claude Code: `~/.claude/skills/<skill>/`
- Codex: `~/.codex/skills/<skill>/`

Opciones:

```bash
./install.sh --claude    # solo Claude Code
./install.sh --codex     # solo Codex
./install.sh --all       # ambos (por defecto, según lo detectado)
./install.sh --list      # ver skills disponibles
./install.sh --skill ui-ux-con-referencias --claude
```

### Opción 2 — una sola línea

```bash
curl -fsSL https://raw.githubusercontent.com/RodrigoChin/ux-design-agent/main/install.sh | bash
```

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

El instalador copia `SKILL.md`, `README.md`, `references/` y `examples/` completos para Claude Code y Codex.

## Añadir una skill nueva

1. Crea `skills/<nombre>/SKILL.md` con frontmatter `name` y `description`.
2. Añade `skills/<nombre>/README.md` con instalación y ejemplo.
3. Añádela a la tabla de arriba y a `install.sh` (se detecta sola desde `skills/`, no hay lista fija que mantener).
4. Prueba `./install.sh --list` y una instalación en limpio.

## Licencia

MIT. Ver `LICENSE`.
