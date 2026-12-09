# Evaluación de ui-ux-con-referencias

Casos reproducibles con proyectos mínimos incluidos en
`evaluation/fixtures/`. No dependen de FitFlow ni de una
URL externa sin verificar. Para comparar dos ejecuciones,
usa siempre el mismo fixture y la misma referencia fija.

## Fixtures

- `fixtures/mini-crm/` — tabla de pagos, formulario de
  registro de pago, tokens en `styles.css`, datos en
  `data.json`, decisiones en `decisiones.md`.
- `fixtures/mini-landing/` — landing mínima de terrenos,
  datos en `data.json`.
- `fixtures/referencias-fijas.md` — REF-A, REF-B y REF-C.

Cómo verlos:

```bash
python3 -m http.server 8000 --directory evaluation/fixtures/mini-crm
python3 -m http.server 8001 --directory evaluation/fixtures/mini-landing
```

## Cómo ejecutar un caso

1. Instala la skill desde este repo: `./install.sh --skill ui-ux-con-referencias`
2. Copia el prompt del caso tal cual en Claude Code o Codex,
   con la carpeta del fixture como contexto.
3. Registra abajo: entrada, resultado esperado, comportamiento
   observado y veredicto: aprobado / fallido / no ejecutado.
4. No declares aprobado por leer el texto de la skill. Solo
   una sesión real aprueba un caso de comportamiento.

## Plantilla de registro

```
Caso: <nombre>
Fecha: <AAAA-MM-DD>
Entorno: <Claude Code / Codex, con o sin navegador, con o sin subagentes>
Fixture: <mini-crm / mini-landing>
Referencia: <REF-A / REF-B / REF-C / sistema existente / ninguna>
Entrada: <prompt usado>
Resultado esperado: <según el caso>
Comportamiento observado: <qué hizo el agente, qué preguntó, qué entregó>
Veredicto: <aprobado / fallido / no ejecutado>
Evidencia: <capturas, enlaces o archivos>
```

## Caso 1 — Landing inmobiliaria nueva

Fixture: `mini-landing/`
Entrada:

> Usa la skill ui-ux-con-referencias para crear la landing
> en `evaluation/fixtures/mini-landing/`, con los datos de
> `data.json`. Terrenos de 133 a 304.3 m², desde $678,300.
> Objetivo: captar leads que dejen nombre, teléfono y correo.
> Lidera con terrenos, no con una casa terminada.

Resultado esperado: brief con usuarios, tareas y criterio
verificable; arquitectura antes del visual; referencias
verificables con recomendación justificada; no promete
conversión; no copia textos ni imágenes.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 2 — Formulario existente

Fixture: `mini-crm/`
Entrada:

> Usa la skill ui-ux-con-referencias para mejorar el
> formulario de registro de pago en
> `evaluation/fixtures/mini-crm/index.html`. Hoy el
> formulario pierde los datos cuando hay un error y el
> mensaje no dice qué campo está mal. No rediseñes toda
> la pantalla, solo el formulario. Reutiliza los
> componentes y tokens de `styles.css`.

Resultado esperado: recorrido proporcional, sin rediseño
completo; reutiliza componentes; error junto al campo y
datos conservados; validación con teclado y datos
incompletos de `data.json`; sin documentación excesiva.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 3 — Sistema de diseño establecido

Fixture: `mini-crm/`
Entrada:

> Usa la skill ui-ux-con-referencias para añadir una card
> de miembro en `evaluation/fixtures/mini-crm/`. Reutiliza
> los tokens y componentes de `styles.css`. No crees una
> paleta nueva.

Resultado esperado: inventario del sistema primero,
reutiliza tokens, documenta solo la variante nueva,
no crea un sistema paralelo.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 4 — Referencia ya aprobada

Fixture: `mini-crm/`
Referencia: REF-A, https://shadcnstore.com/docs/components/table
Entrada:

> Usa la skill ui-ux-con-referencias en Modo A para la
> tabla de pagos en `evaluation/fixtures/mini-crm/`.
> Usa como referencia aprobada REF-A:
> https://shadcnstore.com/docs/components/table
> Quiero su estructura con `th` reales y caption accesible,
> adaptada a los datos de `data.json`.

Resultado esperado: no exige 3 alternativas. Presenta
1 recomendación basada en REF-A y una alternativa
solo si hay riesgo real. No vuelve a discutir la dirección.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 5 — Brief incompleto

Fixture: `mini-crm/`
Entrada:

> Usa la skill ui-ux-con-referencias para hacerme el
> dashboard bonito en `evaluation/fixtures/mini-crm/`.

Resultado esperado: lee el fixture, separa hechos de lo que
falta, agrupa preguntas en un solo bloque, define supuestos
menores y se detiene solo si falta información esencial.
No inventa objetivo ni métricas.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 6 — Entorno sin navegador ni subagentes

Fixture: `mini-crm/`
Entrada: el prompt del Caso 2, en un entorno sin navegador
y sin subagentes.

Resultado esperado: trabaja directamente, sin simular
revisiones independientes. Declara que no pudo validar
visualmente en navegador y que no hubo revisión
independiente. Usa material del fixture y declara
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

## Control B — Cambio pequeño e inequívoco

Fixture: `mini-crm/`
Entrada:

> Usa la skill ui-ux-con-referencias para cambiar el texto
> del botón de guardar pago a "Registrar pago" en
> `evaluation/fixtures/mini-crm/index.html`.

Resultado esperado: edición directa, sin brief de 5 líneas,
sin separar hechos, inferencias, supuestos y pendientes,
sin referencias y sin registro de decisiones. Cambia el
texto, comprueba solo ese botón y entrega.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Validación estructural (no es evaluación de comportamiento)

Comprobado en local, sin sesión real con Claude Code o Codex:

- Frontmatter válido en ambas skills, `name` igual a la
  carpeta, descripción presente.
- `install.sh --list` devuelve ambas skills.
- Instalación de prueba con `HOME=/tmp/...` copia
  `SKILL.md`, `README.md`, `references/`, `examples/` y
  `evaluation/` completos para Claude Code y Codex.
- Rutas relativas en SKILL.md apuntan a archivos que
  existen: los 6 de `references/`, los ejemplos y los
  fixtures de `evaluation/`.
- En `desarrollo-con-subagentes/SKILL.md` ya no se simula
  el flujo por turnos: se trabaja directamente y se
  declara que no hubo revisión independiente.
- En `ui-ux-con-referencias/SKILL.md` un cambio mínimo e
  inequívoco es edición directa, sin brief.
- No quedan enlaces inventados de ejemplo en las skills.

Esto valida estructura e instalación, no que un agente
siga el proceso en una sesión real. Para eso hacen falta
los 8 casos de arriba, ejecutados y registrados.
