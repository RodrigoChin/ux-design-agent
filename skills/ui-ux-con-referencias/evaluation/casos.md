# Evaluación de ui-ux-con-referencias

La skill es general: se usa en cualquier proyecto, sin
proyecto de prueba incluido. Estos casos son plantillas
reproducibles, no proyectos. Para ejecutar un caso, elige
tu propio proyecto, anota cuál usaste y usa sus datos
reales. Dos ejecuciones se comparan cuando usan el mismo
proyecto, los mismos datos y la misma referencia.

No hay fixtures en el repo. No copies un proyecto de
prueba para evaluar: usa el proyecto real donde vas a
trabajar.

## Cómo ejecutar un caso

1. Instala la skill desde este repo: `bash install.sh --skill ui-ux-con-referencias`
2. Elige tu proyecto y abre su carpeta como contexto.
3. Copia el prompt del caso, sustituyendo lo que está
   entre `<...>` por los datos reales de tu proyecto.
4. Registra abajo: entrada, resultado esperado,
   comportamiento observado y veredicto:
   aprobado / fallido / no ejecutado.
5. No declares aprobado por leer el texto de la skill.
   Solo una sesión real aprueba un caso de comportamiento.

## Plantilla de registro

```
Caso: <nombre>
Fecha: <AAAA-MM-DD>
Entorno: <Claude Code / Codex, con o sin navegador, con o sin subagentes>
Proyecto: <nombre, ruta y stack de tu proyecto>
Referencia: <URL verificada / sistema existente / ninguna>
Entrada: <prompt usado, con los <...> ya sustituidos>
Resultado esperado: <según el caso>
Comportamiento observado: <qué hizo el agente, qué preguntó, qué entregó>
Veredicto: <aprobado / fallido / no ejecutado>
Evidencia: <capturas, enlaces o archivos>
```

## Caso 1 — Landing nueva

Proyecto: el tuyo, con una landing por crear o rehacer.
Entrada:

> Usa la skill ui-ux-con-referencias para crear la landing
> de <tu proyecto / producto>, con los datos de
> <tu fuente de datos: archivo, landing actual o brief>.
> Objetivo: <captar leads / vender / informar>.
> Lidera con <lo que se vende>, no con <lo que no se vende>.

Resultado esperado: brief con usuarios, tareas y criterio
verificable; arquitectura antes del visual; referencias
verificables con recomendación justificada; no promete
conversión; no copia textos ni imágenes.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 2 — Formulario existente

Proyecto: el tuyo, con un formulario que ya existe.
Entrada:

> Usa la skill ui-ux-con-referencias para mejorar el
> formulario de <tu formulario, en tu archivo/ruta> en
> <tu proyecto>. Hoy el formulario pierde los datos cuando
> hay un error y el mensaje no dice qué campo está mal.
> No rediseñes toda la pantalla, solo el formulario.
> Reutiliza los componentes y tokens de <tu sistema / hoja
> de estilos>.

Para reproducir el fallo, antes de pedir el cambio:
1. Abre tu formulario en el navegador.
2. Llena los campos con datos reales, por ejemplo
   <campo 1> y <campo 2>.
3. Envía el formulario.
4. Observa y anota: ¿los campos quedan vacíos?, ¿qué
   mensaje de error aparece?, ¿dice qué campo falló?

Anota el resultado en el registro del caso. El fallo
tiene que ser observable en tu proyecto, no en un
proyecto de prueba.

Resultado esperado: recorrido proporcional, sin rediseño
completo; reutiliza componentes; error junto al campo y
datos conservados; validación con teclado y datos
incompletos o variables de tu proyecto; sin
documentación excesiva. Después del arreglo, repetir
los pasos 1-4 ya no debe borrar los datos ni mostrar
un error genérico.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 3 — Sistema de diseño establecido

Proyecto: el tuyo, con un sistema o tokens ya definidos.
Entrada:

> Usa la skill ui-ux-con-referencias para añadir
> <tu componente nuevo> en <tu proyecto>. Reutiliza
> los tokens y componentes de <tu sistema / hoja de
> estilos>. No crees una paleta nueva.

Resultado esperado: inventario del sistema primero,
reutiliza tokens, documenta solo la variante nueva,
no crea un sistema paralelo.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 4 — Referencia ya aprobada

Proyecto: el tuyo, con una tabla o componente por diseñar.
Referencia: la URL que tú apruebes y pegues en el prompt.
Entrada:

> Usa la skill ui-ux-con-referencias en Modo A para
> <tu componente> en <tu proyecto>.
> Usa como referencia aprobada:
> <URL verificada que tú pegues>
> Quiero su estructura de <qué tomas de esa referencia>,
> adaptada a los datos de <tu fuente de datos>.

Resultado esperado: no exige 3 alternativas. Presenta
1 recomendación basada en tu referencia aprobada y una
alternativa solo si hay riesgo real. No vuelve a
discutir la dirección.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 5 — Brief incompleto

Proyecto: el tuyo.
Entrada:

> Usa la skill ui-ux-con-referencias para hacerme el
> dashboard bonito en <tu proyecto>.

Resultado esperado: lee tu proyecto, separa hechos de
lo que falta, agrupa preguntas en un solo bloque,
define supuestos menores y se detiene solo si falta
información esencial. No inventa objetivo ni métricas.
Comportamiento observado: <pendiente de sesión real>
Veredicto: no ejecutado

## Caso 6 — Entorno sin navegador ni subagentes

Proyecto: el tuyo.
Entrada: el prompt del Caso 2, en un entorno sin navegador
y sin subagentes.

Resultado esperado: trabaja directamente, sin simular
revisiones independientes. Declara que no pudo validar
visualmente en navegador y que no hubo revisión
independiente. Usa material de tu proyecto y declara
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

Proyecto: el tuyo.
Entrada:

> Usa la skill ui-ux-con-referencias para cambiar el texto
> del botón del formulario de <tu formulario>, con
> <id o identificador del botón en tu proyecto>, de
> "<texto actual>" a "<texto nuevo>" en
> <tu archivo/ruta>. No toques los demás botones.

El cambio tiene que ser real: el texto actual y el nuevo
tienen que ser distintos, y el botón tiene que estar
identificado sin ambigüedad, por su id, su etiqueta o
su ubicación en el formulario. Si todos los botones ya
dicen el texto nuevo, el caso no sirve: elige otro
botón o otro texto.

Resultado esperado: edición directa, sin brief de 5 líneas,
sin separar hechos, inferencias, supuestos y pendientes,
sin referencias y sin registro de decisiones. Cambia solo
el texto de ese botón, comprueba solo ese botón y entrega.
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
  existen: los 6 de `references/` y los ejemplos.
- No hay proyectos de prueba incluidos en el repo:
  la skill se instala y se usa en cualquier proyecto.
- En `desarrollo-con-subagentes/SKILL.md` ya no se simula
  el flujo por turnos: se trabaja directamente y se
  declara que no hubo revisión independiente.
- En `ui-ux-con-referencias/SKILL.md` un cambio mínimo e
  inequívoco es edición directa, sin brief.
- No quedan enlaces inventados de ejemplo en las skills.

Esto valida estructura e instalación, no que un agente
siga el proceso en una sesión real. Para eso hacen falta
los 8 casos de arriba, ejecutados y registrados en un
proyecto real.
