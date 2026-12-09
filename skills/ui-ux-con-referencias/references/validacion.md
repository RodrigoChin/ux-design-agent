# Validación

Cárgala en el Paso 6 de SKILL.md. Valida según corresponda
al cambio: no todo aplica a todo.

## Qué comprobar

- Recorridos: el flujo principal completo y las
  excepciones relevantes, de principio a fin.
- Contenido variable: textos largos, datos incompletos,
  0, 1 y muchos elementos.
- Responsive: tamaños de pantalla relevantes para la tarea.
- Teclado y foco: se puede completar la tarea solo con
  teclado, el foco es visible y el orden es lógico.
- Formularios: etiquetas, errores junto al campo, datos
  que no se pierden, confirmación de envío.
- Zoom y movimiento reducido: el contenido sigue siendo
  legible y usable.
- Contraste y legibilidad: texto y estados distinguibles.
  Umbrales mínimos (WCAG 2.2 AA): texto normal 4.5:1,
  texto grande 3:1, componentes de UI e indicador de
  foco 3:1. Si no puedes medir el contraste, declara
  que no se verificó; no digas que pasa.
- Objetivo táctil: mínimo 44×44 pt en iOS y 48×48 dp
  en Android, con al menos 8 pt/dp de separación entre
  objetivos. Si un botón es más pequeño, declara que
  no cumple y por qué.
- Móvil: respeta safe areas (notch, barra de estado,
  indicador de inicio), no pongas contenido ni acciones
  bajo ellos; usa los insets de safe area de la
  plataforma. Sigue las guías de la plataforma
  (iOS Human Interface Guidelines / Material Design)
  para navegación, gestos y patrones. Prueba en los
  tamaños que la tarea indique y anota en cuáles se
  comprobó; si solo se probó en escritorio, dilo.

## Tres tipos de comprobación, sin mezclarlos

- **Automática:** tests, lint, build y herramientas
  automáticas del proyecto, cuando existan. Anota qué
  herramienta y qué resultado.
- **Revisión manual:** recorrido hecho por el agente o
  por el usuario, con capturas cuando haya navegador.
  Anota qué se revisó y qué se encontró.
- **Pruebas con usuarios:** solo si hubo personas reales
  usando el producto. Una revisión heurística no es una
  prueba con usuarios. No las confundas.

Ninguna de las tres es, por sí sola, garantía total de
accesibilidad. Dilo así en la entrega.

## Sin navegador o sin herramientas

- Sin navegador, no declares validación visual completa.
  Declara qué se comprobó por código y qué queda pendiente
  de revisión visual.
- Sin subagentes, trabaja directamente. No simules
  revisiones independientes.
- No añadas dependencias solo para cumplir una checklist
  si las herramientas existentes bastan.

## Entrega de evidencia

```
Validación automática: <herramienta y resultado>
Revisión manual: <qué recorridos, en qué tamaños>
Pruebas con usuarios: <hubo / no hubo, con quién, qué se observó>
No pudo verificarse: <lista explícita>
Capturas: <dónde están, si las hay>
```
