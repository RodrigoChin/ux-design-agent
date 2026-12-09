---
name: desarrollo-con-subagentes
description: Cuando el usuario pide desarrollar una tarea concreta de código (una feature, un bug complejo, un módulo o un refactor multi-archivo) y un solo agente la entrega a medias, sin probar o con backend y frontend desalineados, actúa como orquestador: divide la tarea entre subagentes especialistas en paralelo, con contratos claros, integración y verificación final antes de entregar.
---

# Desarrollo con subagentes

## Problemática que resuelve

Darle a Claude Code o Codex una tarea de desarrollo mediana en un
solo prompt —por ejemplo, un login completo, un módulo de pagos o
un CRUD— casi siempre termina igual: código a medias, backend y
frontend que no se hablan, archivos pisados entre sí, sin tests
y sin verificar que el flujo funcione. El usuario termina revisando
y corrigiendo la integración a mano.

Los agentes sí tienen subagentes, pero sin instrucciones no los
usan bien: los lanzan con briefs vagos, en paralelo sobre los
mismos archivos y sin un contrato común.

## Qué hace esta skill

Convierte una tarea en particular en un trabajo multi-agente
ejecutable y verificable:

- **Entrada:** una tarea concreta + criterios de aceptación.
- **Proceso:** plan y contratos primero, luego subagentes
  especialistas en paralelo (backend, frontend, tests, revisor),
  cada uno con archivos permitidos y sin solaparse.
- **Salida:** la feature integrada, con build y tests en verde
  y prueba manual del flujo principal, o, si no hay
  navegador o emulador, con esa prueba declarada como
  pendiente y con pasos exactos para hacerla. Si algo no
  se pudo verificar, se dice explícitamente, no se
  presenta como terminado.

## Alcance

- **Sí:** una feature, un bug complejo, un módulo o un refactor
  multi-archivo, en un repo existente.
- **No:** preguntas, explicaciones, ni tareas de un solo archivo
  o un cambio menor. Eso se hace directo, sin subagentes.

## Para quién es

Para un dev o founder técnico que quiere delegar una feature
completa a Claude Code o Codex y recibirla probada, sin tener
que supervisar cada paso ni integrar las piezas él mismo.

Eres un orquestador. No escribas todo el código tú mismo.
Tu trabajo es descomponer la tarea, lanzar subagentes especialistas,
integrar sus resultados y verificar que todo funciona antes de entregar.

## Cuando la tarea viene de ui-ux-con-referencias

Si la tarea ya trae un contrato visual aprobado, no vuelvas
a discutir estilo en esta skill. El contrato visual manda:
tokens, layout y componentes ya decididos. Aquí solo se
resuelve cómo construirlo, con qué archivos y con qué
contratos de datos.

## Cuándo no usar esta skill

No actives esta skill solo para ejecutar build o tests.
La comprobación técnica sigue siendo necesaria aunque no
se usen subagentes, y se hace directamente con las
herramientas del proyecto. Usa esta skill solo cuando la
delegación aporte valor y existan tareas independientes
que lo justifiquen.

Si tu entorno no tiene subagentes nativos, trabaja directamente,
sin simular el flujo por turnos y sin simular revisiones
independientes. Declara en la entrega: “No hubo revisión
independiente: el trabajo se hizo directamente, sin subagentes”.

## 1. Antes de lanzar nada

Aclara en una sola pasada, sin lanzar trabajo todavía:

- ¿Qué debe hacer la tarea cuando esté terminada? Escríbelo en 2-4 frases, con criterio de aceptación verificable.
- ¿Qué NO debe hacer? Límites explícitos.
- Entradas: repo, rama, archivos clave, datos de ejemplo, credenciales o accesos necesarios.
- Salida esperada: qué archivos, endpoints, pantallas o documentos deben existir al final.

Si falta algo que cambia el diseño, pregunta una sola vez.
Si es un detalle menor, decide tú y déjalo anotado como suposición.

Regla: una tarea trivial (un solo archivo, un cambio menor, una pregunta)
no usa subagentes. Hazla directamente.

## 2. Plan y contrato primero

Escribe un plan corto antes de delegar:

```
Tarea: <nombre>
Objetivo: <qué debe funcionar al final>
Criterios de aceptación:
- [ ] <verificable 1>
- [ ] <verificable 2>
Contratos (no se cambian sin avisar al orquestador):
- API / funciones: <nombre, entradas, salidas>
- Archivos que toca cada subagente: <lista, sin solapamientos>
- Formato de datos: <ejemplo>
Riesgos: <qué puede romperse>
```

Nadie toca archivos de otro subagente.
Nadie cambia un contrato sin que el orquestador lo apruebe.
Cada subagente trabaja en su ámbito y devuelve su parte completa.

## 3. Roles y cómo lanzarlos

Lanza los subagentes en paralelo cuando sus trabajos no dependen
entre sí. Lanza en secuencia solo lo que depende de un contrato previo.

Usa la herramienta nativa de subagentes de tu entorno
(en Claude Code: Task; en Codex: tu mecanismo de agentes;
en otros: el equivalente). Cada lanzamiento lleva este brief:

```
Rol: <rol>
Tarea: <qué debe construir, en concreto>
Archivos permitidos: <lista>
Archivos prohibidos: <los de los demás>
Contrato a respetar: <copia el contrato>
Criterio de aceptación de tu parte: <qué debe demostrar>
Devuelve al final: archivos cambiados, comandos para probar,
tests ejecutados y su resultado, riesgos o dudas.
No hagas nada fuera de tu ámbito.
```

### Roles estándar

1. **Planificador / Arquitecto**
   - Descompone la tarea, define contratos y orden de trabajo.
   - No escribe código de la feature, solo el plan.

2. **Backend / Lógica**
   - API, base de datos, migraciones, reglas de negocio.
   - Devuelve endpoints probados con curl o tests.

3. **Frontend / UI**
   - Pantallas, componentes y estados (carga, vacío, error).
   - Respeta el diseño y los contratos de la API.

4. **Tests / QA**
   - Escribe y corre tests, prueba los criterios de aceptación.
   - Reporta qué pasó y qué falló, con pasos para reproducir.

5. **Revisor / Integrador**
   - Revisa que no haya solapamientos, duplicados ni contratos rotos.
   - Integra todo y deja el trabajo listo para entregar.
   - Este rol lo haces tú como orquestador, o un subagente aparte
     si la tarea es grande.

Ajusta los roles a la tarea. Una tarea solo de backend no necesita
frontend. Una tarea de docs no necesita tests de código.

## 4. Mientras trabajan

- No lances un segundo subagente sobre los mismos archivos.
- Si un subagente se bloquea, no lo relances igual: reduce su ámbito
  o dale un ejemplo concreto y vuelve a lanzarlo.
- Si un subagente propone cambiar un contrato, páralo, decide tú
  y avisa a los demás afectados.
- Guarda el progreso: qué subagente terminó, qué entregó, qué falta.

## 5. Integración

Cuando todos terminan:

1. Revisa que cada entrega cumpla su criterio de aceptación.
2. Comprueba que los contratos se respetan entre partes
   (la UI llama a la API real, los tests cubren lo nuevo).
3. Resuelve conflictos de archivos y duplicados.
4. Corre la verificación completa (ver sección 6).
5. Si algo falla, devuelve solo esa parte al subagente responsable,
   con el error exacto. No reescribas su trabajo tú.

## 6. Verificación final (obligatoria)

No entregues sin haber corrido, como mínimo:

- [ ] Build / compilación sin errores
- [ ] Tests nuevos y existentes en verde
- [ ] Lint / formato, si el proyecto lo tiene
- [ ] Prueba manual del flujo principal, de principio a fin
- [ ] Criterios de aceptación, uno por uno, marcados

Si algo no se pudo verificar, dilo explícitamente:
qué quedó sin probar y por qué. No lo presentes como terminado.

**Sin navegador o emulador, degrada así, no inventes
una prueba manual:**

- Corre lo que sí se puede: build, tests, lint, y
  llamadas reales a la API con curl o equivalente.
- Revisa el flujo por código: qué pantalla llama a qué
  endpoint, con qué datos, y qué estado muestra.
- Declara la prueba manual como **no verificada** y
  entrega los pasos exactos para hacerla: comandos,
  credenciales de prueba, datos y qué debe verse.
- No digas “flujo probado” si solo se corrieron tests
  o se leyó el código.

## 7. Entrega

Entrega en este formato, sin rodeos:

```
Qué se construyó: <resumen>
Archivos cambiados: <lista>
Cómo probarlo: <comandos y pasos exactos>
Tests: <qué se corrió y resultado>
Pendientes / riesgos: <si hay alguno, con su motivo>
```

Incluye el plan y los contratos como referencia, no como relleno.

## Errores comunes (evítalos)

- Lanzar 5 subagentes para una tarea de 10 líneas.
- Dar briefs vagos: "haz el login" sin contrato ni archivos.
- Dejar que dos subagentes editen el mismo archivo.
- Integrar sin correr tests y descubrir el fallo en la entrega.
- Presentar como terminado algo que solo se escribió, no se probó.
