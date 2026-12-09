---
name: ui-ux-con-referencias
description: Cuando el usuario pide construir o rediseñar UI y no quiere una UI genérica ni que el agente construya a lo loco, guía el diseño paso a paso con dos modos: (A) buscar en la web una alternativa para copiar/adaptar un componente concreto, o (B) usar una web completa como referencia. En ambos casos busca en sitios específicos, propone 3 alternativas, espera a que el usuario elija en cada puerta de decisión, extrae los tokens y solo entonces construye. Úsala antes de escribir código de UI, no después.
---

# UI/UX con referencias, guiada paso a paso

## Problemática que resuelve

Un agente sin referencias construye la UI que se le ocurre:
genérica, con los mismos layouts y colores de siempre, y al
usuario no le gusta. Entonces empieza el ciclo de "cámbialo,
no era así, hazlo como este otro", y se pierde tiempo
reescribiendo código que ya estaba hecho.

Esta skill invierte el orden y no deja que el agente corra
solo: primero se busca, luego se elige, y solo al final se
construye. El usuario decide en cada paso; el agente guía,
propone y ejecuta lo elegido.

## Qué hace esta skill

- **Entrada:** qué pantalla, flujo o componente hay que hacer,
  para quién, en qué plataforma (web / móvil), y el contexto
  que ya se tiene (marca, colores, contenido, repo).
- **Proceso guiado:** el agente lleva de la mano, un paso a la
  vez, con una sola decisión por paso. Nunca avanza dos pasos
  sin que el usuario elija.
- **Salida:** la UI construida según la referencia elegida,
  con sus tokens documentados y una comparación visual
  contra la referencia.

## Los dos modos

El agente siempre empieza preguntando el modo. Si el usuario
ya lo dijo en el prompt, no vuelve a preguntar.

### Modo A — Buscar un componente para copiar / adaptar

Para cuando ya existe la pantalla y solo falta un componente:
una tabla, una card, un sidebar, un selector de plan, un
formulario, un calendario, un gráfico.

- Busca en la web alternativas reales para ese componente.
- Presenta 3 opciones con enlace, captura/descripción y qué
  se copiaría de cada una.
- El usuario elige 1 (o mezcla 2).
- Se extrae la especificación del componente: estructura,
  estados, tamaños, colores y comportamiento.
- Se adapta a la marca y al contenido real del proyecto,
  sin copiar imágenes, logos ni textos de la referencia.

Ejemplo: "busca una tabla de pagos para el CRM, quiero
copiar su forma de mostrar vencidos".

### Modo B — Usar una web de referencia

Para cuando se quiere el estilo completo de una web o app:
su sistema visual, su layout, su forma de organizar la
información.

- El agente pregunta: "¿quieres usar una web de referencia?
  Pásame el enlace o dime qué web te gusta".
- Si el usuario da un enlace, esa web manda. Si no da
  ninguna, el agente busca 3 webs candidatas en los sitios
  de abajo y el usuario elige 1.
- Analiza esa web: qué sistema usa, qué layout, qué
  componentes se repiten, qué se puede tomar y qué no.
- Presenta 3 adaptaciones posibles de esa referencia a
  nuestro proyecto (ej: "tal cual, pero con tus colores",
  "su layout con cards más grandes", "su estilo, versión
  clara"). El usuario elige 1.
- Solo entonces construye.

Ejemplo: "quiero que el dashboard se vea como esta web:
<pega aquí tu enlace real>".

## Alcance

- **Sí:** una pantalla, un flujo (login, dashboard, checkout,
  onboarding), un componente concreto, un rediseño, o una
  app completa por pantallas.
- **No:** copiar assets, imágenes, logos, textos ni código
  de la referencia. Solo estilo, layout, estructura y
  patrones. Tampoco es para lógica de negocio ni backend.

## Para quién es

Para quien construye una app y quiere que se vea profesional
desde la primera versión, sin ser diseñador, y sin iterar
a ciegas sobre una UI genérica. El usuario manda; el agente
guía y propone.

## Flujo guiado (no te lo saltes)

El agente lleva de la mano, paso a paso, y se detiene en
cada puerta de decisión. Nunca construye antes de la
elección, nunca presenta dos decisiones a la vez, y siempre
explica en lenguaje normal qué va a cambiar antes de hacerlo.

### Paso 0 — Elegir el modo

Pregunta una sola cosa:

> ¿Quieres (A) buscar un componente para copiar/adaptar,
> o (B) usar una web completa como referencia?

Si el usuario ya lo dijo, sigue con su modo. Si duda,
propón el modo según lo que pidió: un componente suelto
es Modo A; una pantalla o app completa es Modo B.

**Puerta:** no se busca nada hasta elegir el modo.

### Paso 1 — Entender el contexto antes de buscar

Aclara en una sola pasada:

- ¿Qué pantalla, flujo o componente? Ej: dashboard de gym,
  login, tabla de pagos.
- ¿Para quién? Ej: admin de gym, alumno, director de prepa.
- ¿Plataforma? Web responsive, móvil, o ambas.
- ¿Qué contexto ya hay? Marca, colores, logo, contenido real,
  repo y stack (Vue, Flutter, etc.).
- ¿Qué NO debe tener? Ej: no modo oscuro, no sidebar, no ilustraciones.
- En Modo B: ¿ya tienes una web de referencia? Pide el enlace.
  Si no, se buscará una en el Paso 2.

Si falta algo que cambia el estilo, pregunta una sola vez.
Si es menor, decide y anótalo como suposición.

**Puerta:** resume el contexto en 4-5 líneas y pide
confirmación: "¿así está bien, o cambio algo?" No busques
hasta que lo confirme.

### Paso 2 — Buscar en sitios específicos

Busca solo en estos sitios, en este orden según el caso.
No inventes enlaces ni referencias: si no encuentras algo
usable en un sitio, dilo y pasa al siguiente.

#### Sitios por defecto

- **Dribbble** — https://dribbble.com — inspiración general por tipo de pantalla. Busca por el tipo de pantalla, no solo por el tema.
- **Behance** — https://www.behance.net — casos completos, con flujo y sistema visual.
- **Mobbin** — https://mobbin.com — patrones reales de apps móviles, por flujo (onboarding, pagos, perfil). Mejor para móvil.
- **Figma Community** — https://www.figma.com/community — archivos y UI kits reales, útiles cuando hay que ver componentes.
- **Awwwards** — https://www.awwwards.com — web de alto nivel, mejor para landing y web pública.
- **UI Garage** — https://uigarage.net — patrones por categoría de pantalla.
- **Tailwind UI / shadcn/ui** — https://tailwindui.com y https://ui.shadcn.com — componentes listos, cuando la prioridad es construir rápido con un sistema consistente.

#### Cómo buscar

1. En Modo A, busca por componente + contexto.
   Bien: `payment table overdue badge dark admin`.
   Mal: `gym app`.
2. En Modo B, busca por tipo de pantalla/app + contexto.
   Bien: `gym dashboard admin dark sidebar`.
   Mal: `gym app`.
3. Prioriza referencias del mismo tipo de pantalla/componente
   y plataforma que se va a construir.
4. Guarda de cada candidata: enlace exacto, captura o
   descripción visual, y por qué encaja con el contexto.
5. Si el usuario ya dio un sitio favorito o un enlace, ese
   manda sobre la lista. La lista es el punto de partida,
   no una camisa de fuerza.

El usuario puede cambiar la lista de sitios en el prompt:
"usa solo Dribbble y Mobbin", o "añade Pinterest". Respeta
esa lista y no busques fuera de ella sin avisar.

### Paso 3 — Proponer 3 alternativas y dejar elegir al usuario

Presenta siempre 3 opciones, nunca 1 y nunca una lista larga.
Cada opción lleva:

```
Opción 1 — <nombre corto>
Enlace: <URL exacta>
Qué es: <qué pantalla/componente/web muestra>
Qué copiaríamos: <solo lo útil de esta opción>
Estilo: <claro/oscuro, colores, tipografía, densidad>
Layout: <sidebar, cards, tabla, etc.>
Pros: <por qué encaja>
Contras: <qué habría que adaptar>
```

Después de las 3, pregunta y **para el trabajo hasta que
el usuario elija**. No construyas nada antes de la elección.
El usuario puede elegir 1, mezclar 2 ("el layout de la 1
con los colores de la 3"), o pedir otras 3.

En Modo B, si el usuario dio una web de referencia, las
3 opciones son 3 adaptaciones de esa web a nuestro proyecto,
no 3 webs distintas.

**Puerta:** sin elección del usuario, no hay construcción.
Esa pausa es la skill, no un retraso.

### Paso 4 — Extraer tokens y confirmar el plan visual

De la opción elegida, extrae por escrito antes de construir:

- Colores: fondo, superficie, texto, acento, estados.
- Tipografía: familia, pesos, tamaños de título y cuerpo.
- Layout: estructura, sidebar/topbar, grid, espaciado.
- Componentes: cards, tablas, botones, chips, formularios.
- Estados: carga, vacío, error, hover.
- Qué se adapta: qué cambia por marca, contenido o plataforma.

En Modo A, extrae además la especificación del componente:
qué partes tiene, en qué orden, qué pasa al hacer clic,
qué estados tiene.

Muestra ese resumen y pide confirmación: "¿construyo
así, o cambio algo?" Esto es el contrato visual. Si no se
puede extraer un dato de la referencia, propón un valor
concreto y anótalo como decisión tuya, no como parte de
la referencia.

**Puerta:** no se escribe código hasta confirmar los tokens.

### Paso 5 — Construir, pieza por pieza, con revisión

Solo ahora se escribe código, con la referencia elegida
como contrato:

- Sigue los tokens extraídos, no inventes otra paleta.
- Usa el layout de la referencia, adaptado al contenido real.
- Usa contenido real del contexto, no lorem ipsum.
- Respeta el stack del proyecto.
- No copies imágenes, logos, textos ni código de la
  referencia. Si hace falta una imagen, usa una del
  proyecto o un placeholder marcado como tal.

Construye en orden y muestra el avance: primero estructura
y layout, luego componentes, luego estados y detalles.
Después de cada pieza importante, para y pregunta:
"¿así va bien, sigo?" Si el usuario pide un cambio,
corrige esa pieza antes de seguir con la siguiente.

Si la tarea es grande, reparte la construcción con la skill
`desarrollo-con-subagentes`: un subagente por pantalla o por
área, todos con el mismo contrato visual.

### Paso 6 — Verificación visual

Antes de entregar, comprueba:

- [ ] La pantalla se parece a la referencia elegida en layout y estilo
- [ ] Colores y tipografía son los extraídos, no otros
- [ ] Se ve bien en el tamaño objetivo (móvil / desktop)
- [ ] Estados de carga, vacío y error existen
- [ ] No hay texto de relleno ni imágenes copiadas de la referencia
- [ ] Accesibilidad básica: contraste legible, botones con tamaño usable

Si algo se desvió de la referencia, dilo y corrígelo, o
explícalo como decisión consciente.

## Entrega

```
Modo: A (componente) / B (web de referencia)
Referencia elegida: <nombre + enlace>
Tokens usados: <colores, tipografía, layout>
Qué se construyó: <pantallas / componentes / archivos>
Cómo verlo: <comandos y pasos exactos>
Qué se adaptó de la referencia: <lista corta>
Decisiones del usuario: <qué eligió en cada puerta>
Pendientes: <si hay alguno>
```

## Errores comunes (evítalos)

- Construir antes de que el usuario elija modo, referencia o tokens.
- Presentar 1 sola opción y llamarla "elección".
- Pedir dos decisiones a la vez ("elige modo y referencia").
- Inventar enlaces a Dribbble o Behance que no existen.
- Copiar la referencia tal cual, con sus imágenes, textos o código.
- Extraer tokens de memoria en vez de mirar la referencia.
- Elegir una referencia bonita pero de otro tipo de pantalla,
  componente o plataforma.
- Avanzar pieza por pieza sin mostrar el avance ni pedir revisión.
