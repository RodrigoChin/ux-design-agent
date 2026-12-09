# desarrollo-con-subagentes

Skill portable para Claude Code, Codex y otros agentes con subagentes.
Resuelve esto: una tarea mediana de código en un solo prompt sale
a medias — backend y frontend no se hablan, se pisan archivos,
no hay tests y nadie verifica el flujo. Tú terminas integrando
a mano.

Esta skill convierte esa tarea en un trabajo multi-agente:
plan y contratos primero, subagentes especialistas en paralelo,
integración y verificación final antes de entregar.

## Instalación

Desde el repo `ux-design-agent`:

```bash
bash install.sh --skill desarrollo-con-subagentes
```

O manual:

```bash
cp -r skills/desarrollo-con-subagentes ~/.claude/skills/
cp -r skills/desarrollo-con-subagentes ~/.codex/skills/
```

No depende de ninguna herramienta propietaria. Solo usa la
herramienta nativa de subagentes de cada entorno.

Cuando la tarea viene de `ui-ux-con-referencias`, el contrato
visual ya está aprobado y no se vuelve a discutir estilo aquí.
No actives esta skill solo para ejecutar build o tests: esa
comprobación se hace directamente, con o sin subagentes.
Úsala solo cuando haya tareas independientes que justifiquen
delegar.

## Cuándo usarla / cuándo no

- **Sí:** una feature, un bug complejo, un módulo o un refactor
  multi-archivo, en un repo existente. Ej: login completo,
  módulo de pagos, CRUD.
- **No:** preguntas, explicaciones, ni tareas de un solo archivo
  o un cambio menor. Eso se hace directo, sin subagentes.

## Cómo usarla

Pídele al agente que use la skill y describe la tarea con
criterios de aceptación verificables. Sin criterios, el
agente los tiene que aclarar antes de lanzar subagentes.

## Ejemplos concretos

### Ejemplo 1 — Login con cambio de contraseña obligatoria (FitFlow)

Copia y pega, cambiando solo repo y rama si hace falta:

> Usa la skill desarrollo-con-subagentes para construir esto en
> FitFlow, rama `develop`, backend Laravel + PostgreSQL, app Flutter:
>
> Al crear un miembro, el admin solo pone nombre y email.
> El backend genera una contraseña temporal, la envía por correo
> y marca `must_change_password`. Al iniciar sesión, si la marca
> está activa, la app obliga a cambiar la contraseña antes de
> entrar. La contraseña temporal nunca se devuelve en la respuesta.
>
> Criterios de aceptación:
> - [ ] Crear miembro genera contraseña temporal y correo, sin exponerla en la API
> - [ ] Login devuelve `must_change_password: true` para ese miembro
> - [ ] La app muestra la pantalla de cambio de contraseña sin botón de atrás
> - [ ] Tras cambiarla, el login ya no exige el cambio

Qué debe devolver el agente: plan y contratos, reparto por
subagente (backend, Flutter, tests), archivos cambiados,
cómo probarlo con comandos exactos, tests corridos y su
resultado. Detalle completo en `examples/ejemplo-fitflow-login.md`.

### Ejemplo 2 — Módulo de pagos que extiende la membresía (FitFlow)

> Usa la skill desarrollo-con-subagentes para construir el
> pago de membresía en FitFlow, rama `develop`, Laravel + Vue 3:
>
> Un pago registrado extiende la membresía por la duración del
> plan elegido (Mensual 30 días, Trimestral 90 días). Si no hay
> plan, 30 días. El pago queda en el historial del miembro.
>
> Criterios de aceptación:
> - [ ] POST /admin/payments crea el pago y extiende `membership_ends_at`
> - [ ] GET /admin/members/{id} muestra el historial de pagos
> - [ ] Pagar dos veces no duplica la extensión por error
> - [ ] El CRM muestra la nueva fecha de vencimiento sin recargar a mano

### Ejemplo 3 — Bug complejo: la API devuelve HTML en vez de JSON

> Usa la skill desarrollo-con-subagentes para corregir esto en
> FitFlow, rama `develop`:
>
> Las respuestas de `/api/*` a veces devuelven HTML en errores
> 404 y 500. Deben devolver siempre JSON.
>
> Criterios de aceptación:
> - [ ] GET /api/ruta-inexistente devuelve JSON 404, no HTML
> - [ ] Un error 500 en /api/* devuelve JSON, no HTML
> - [ ] Los tests existentes siguen en verde

## Qué hace el agente, paso a paso

1. Aclara objetivo y criterios de aceptación.
2. Escribe plan y contratos (API, archivos por subagente, formato de datos).
3. Lanza subagentes en paralelo (backend, frontend, tests, revisor).
4. Integra, verifica (build + tests + prueba manual, o
   declara la prueba manual como pendiente con pasos
   exactos si no hay navegador o emulador) y entrega.
5. Si algo no se pudo verificar, lo dice explícitamente, no lo
   presenta como terminado.

## Ejemplo completo

Ver `examples/ejemplo-fitflow-login.md`.
