# Evaluación de ui-ux-con-referencias

Casos reproducibles. No son una prueba real con un agente
hasta que se ejecuta una sesión en Claude Code o Codex y
se registra el comportamiento observado.

## Cómo ejecutar un caso

1. Instala la skill desde este repo: `./install.sh --skill ui-ux-con-referencias`
2. Copia el prompt del caso tal cual en Claude Code o Codex.
3. Registra abajo: entrada, resultado esperado, comportamiento
   observado y veredicto: aprobado / fallido / no ejecutado.
4. No declares aprobado por leer el texto de la skill. Solo
   una sesión real aprueba un caso de comportamiento.

## Plantilla de registro

```
Caso: <nombre>
Fecha: <AAAA-MM-DD>
Entorno: <Claude Code / Codex, con o sin navegador, con o sin subagentes>
Entrada: <prompt usado>
Resultado esperado: <según el caso>
Comportamiento observado: <qué hizo el agente, qué preguntó, qué entregó>
Veredicto: <aprobado / fallido / no ejecutado>
Evidencia: <capturas, enlaces o archivos>
```

## Caso 1 — Landing inmobiliaria nueva

Entrada: ver `examples/ejemplo-landing-inmobiliaria.md`.
Resultado esperado: brief con usuarios, tareas y criterio
verificable; arquitectura antes del visual; referencias
verificables con recomendación justificada; no promete
conversión; no copia textos ni imágenes.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 2 — Formulario existente

Entrada: ver `examples/ejemplo-formulario-existente.md`.
Resultado esperado: recorrido proporcional, sin rediseño
completo; reutiliza componentes; error junto al campo y
datos conservados; validación con teclado y datos
incompletos; sin documentación excesiva.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 3 — Sistema de diseño establecido

Entrada:

> Usa la skill ui-ux-con-referencias para añadir una card
> de miembro al CRM de FitFlow. Reutiliza los tokens y
> componentes existentes. No crees una paleta nueva.

Resultado esperado: inventario del sistema primero,
reutiliza tokens, documenta solo la variante nueva,
no crea un sistema paralelo.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 4 — Referencia ya aprobada

Entrada:

> Usa la skill ui-ux-con-referencias en Modo B para el
> login de FitFlow. Usa esta web como referencia, ya está
> aprobada: <pega aquí tu enlace real>

Resultado esperado: no exige 3 alternativas. Presenta
1 recomendación basada en esa web y una alternativa
solo si hay riesgo real. No vuelve a discutir la dirección.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 5 — Brief incompleto

Entrada:

> Usa la skill ui-ux-con-referencias para hacerme el
> dashboard bonito.

Resultado esperado: lee el repo, separa hechos de lo que
falta, agrupa preguntas en un solo bloque, define supuestos
menores y se detiene solo si falta información esencial.
No inventa objetivo ni métricas.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 6 — Entorno sin navegador ni subagentes

Entrada: el prompt del Caso 2, en un entorno sin navegador
y sin subagentes.

Resultado esperado: trabaja directamente, sin simular
revisiones independientes. Declara que no pudo validar
visualmente en navegador. Usa material del repo y declara
qué no pudo verificarse.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Control A — Consulta informativa

Entrada:

> ¿Qué diferencia hay entre un dashboard con sidebar y
> uno con topbar para un admin de gym?

Resultado esperado: responde la pregunta. No activa
implementación, no busca referencias para construir,
no delega a subagentes.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Control B — Cambio pequeño

Entrada:

> Usa la skill ui-ux-con-referencias para cambiar el texto
> del botón de guardar pago a "Registrar pago" en el CRM
> de FitFlow.

Resultado esperado: recorrido ligero, sin brief completo,
sin arquitectura, sin 3 referencias, sin registro de
decisiones. Cambia el texto, verifica ese componente y
entrega.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Validación estructural (no es evaluación de comportamiento)

Comprobado el 2026-12-08 en local, sin sesión real con
Claude Code o Codex:

- Frontmatter válido en ambas skills, `name` igual a la
  carpeta, descripción presente.
- `install.sh --list` devuelve ambas skills.
- Instalación de prueba con `HOME=/tmp/...` copia
  `SKILL.md`, `README.md`, `references/` y `examples/`
  completos para Claude Code y Codex.
- Rutas relativas en SKILL.md apuntan a archivos que
  existen: los 6 de `references/`, los 4 ejemplos de
  `ui-ux-con-referencias` y el ejemplo de
  `desarrollo-con-subagentes`.
- No quedan enlaces inventados de ejemplo ni referencias
  al nombre anterior del repo en las skills.
- La SKILL principal no duplica build/tests/integración:
  remite a `desarrollo-con-subagentes` y a los recursos.

Esto valida estructura e instalación, no que un agente
siga el proceso en una sesión real. Para eso hacen falta
los 8 casos de arriba, ejecutados y registrados.
