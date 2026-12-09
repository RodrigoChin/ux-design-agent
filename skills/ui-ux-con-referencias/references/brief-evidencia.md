# Brief y evidencia

Cárgala en el Paso 1 de SKILL.md, salvo en un cambio mínimo
e inequívoco, donde se salta el brief. Es breve: si el
recorrido es pequeño, usa solo la plantilla de 5 líneas,
y solo si hace falta.

## Qué leer antes de preguntar

1. README y docs del repositorio.
2. Sistema de diseño, tokens y componentes existentes.
3. Pantallas o flujos actuales, si existen.
4. Datos reales: contenido, precios, textos, cantidades.
5. Instrucciones del repositorio, stack y contratos de datos.

No preguntes lo que ya está en esos archivos.

## Plantilla de brief

```
Usuarios: <quién usa esto, en 1 línea por grupo>
Tareas principales: <qué debe poder hacer, en orden>
Objetivo de negocio: <qué se quiere lograr, sin inventar cifras>
Plataforma: <web / móvil / ambas, tamaños relevantes>
Restricciones: <marca, stack, plazos, accesibilidad, idioma>
Criterios de éxito verificables:
- [ ] <observable en la entrega, no un resultado de negocio>
- [ ] <observable en la entrega>
```

Para un cambio pequeño, bastan 5 líneas: usuario, tarea,
plataforma, restricción principal y criterio de éxito.

## Hechos, inferencias, supuestos, pendientes

Separa siempre estas 4 columnas. No las mezcles.

- **Hechos observados:** lo que está en el repo, en datos
  o lo que dijo el usuario. Cita la fuente.
- **Inferencias:** lo que deduces de los hechos. Márcalo
  como inferencia, no como hecho.
- **Supuestos:** decisiones menores que tomas para avanzar.
  Anótalas para que el usuario pueda corregirlas.
- **Preguntas pendientes:** solo las que afectan objetivo,
  alcance o dirección. Agrúpalas en un bloque.

No inventes métricas, usuarios ni resultados. Si no hay
evidencia, escribe “sin evidencia”.

## Criterios de éxito

Distingue dos tipos:

- **Verificables de entrega:** se comprueban al entregar.
  Ejemplo: “el formulario muestra el error junto al campo
  y no pierde los datos ya escritos”.
- **Resultados de negocio:** requieren medición posterior.
  Ejemplo: “aumentar conversión”. No los prometas como
  resultado de esta entrega. Anótalos como hipótesis a medir.
