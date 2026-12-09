# desarrollo-con-subagentes

Skill portable para Claude Code, Codex y otros agentes con subagentes.
Le das una tarea concreta de desarrollo y el agente la descompone,
la reparte entre subagentes especialistas, la integra y la verifica
antes de entregarla.

## Instalación

Copia la carpeta `desarrollo-con-subagentes/` a:

- **Claude Code (por proyecto):** `.claude/skills/desarrollo-con-subagentes/`
- **Claude Code (global):** `~/.claude/skills/desarrollo-con-subagentes/`
- **Codex:** `~/.codex/skills/desarrollo-con-subagentes/`
- **Otros agentes:** en su carpeta de skills, con el mismo nombre.

No depende de ninguna herramienta propietaria. Solo usa la
herramienta nativa de subagentes de cada entorno.

## Cómo usarla

Pídele al agente que use la skill y describe la tarea en concreto:

> Usa la skill desarrollo-con-subagentes para construir el
> inicio de sesión con cambio de contraseña obligatoria en
> FitFlow: backend en Laravel, app en Flutter.

O más general:

> Usa la skill desarrollo-con-subagentes para desarrollar
> esta tarea: [pega aquí la tarea, con criterios de aceptación].

El agente debe:
1. Aclarar objetivo y criterios de aceptación.
2. Escribir plan y contratos.
3. Lanzar subagentes en paralelo (backend, frontend, tests, etc.).
4. Integrar, verificar (build + tests + prueba manual) y entregar.

## Ejemplo completo

Ver `examples/ejemplo-fitflow-login.md`.
