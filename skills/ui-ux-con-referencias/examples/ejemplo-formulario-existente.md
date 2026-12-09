# Ejemplo: mejora de un formulario existente (recorrido mediano)

Prompt para Claude / Codex:

> Usa la skill ui-ux-con-referencias para mejorar el
> formulario de registro de pago del CRM de FitFlow.
>
> Contexto: admin de gym, web, Vue 3. Hoy el formulario
> pierde los datos cuando hay un error y el mensaje de
> error no dice qué campo está mal. No rediseñes toda
> la pantalla, solo el formulario. Reutiliza los
> componentes y tokens existentes.

Flujo esperado, recorrido proporcional:

1. Brief en pocas líneas: usuario admin, tarea registrar
   un pago sin perder datos, criterio verificable: al
   haber un error, el mensaje aparece junto al campo
   y los datos ya escritos se conservan.
2. Arquitectura ligera: campos en orden, validación por
   campo, confirmación antes de guardar, estado de éxito.
   Contenido realista: montos, fechas y nombres largos.
   No hace falta mapa de contenido completo.
3. Referencias: no hacen falta 3 referencias externas.
   El sistema existente basta. Si hace falta una, busca
   una, no tres por obligación.
4. Sistema: inventario de componentes de formulario
   existentes, reutilízalos. Documenta solo la variante
   de error si no existía.
5. Implementación directa, sin subagentes: es un cambio
   en un formulario, no hay tareas independientes que
   justifiquen delegar. La comprobación técnica, build
   y tests, se hace directamente.
6. Validación: recorre el formulario completo con teclado,
   con datos incompletos y con un error por campo, en
   escritorio y móvil. Declara qué no pudo verificarse.

Qué no debe pasar: convertir este arreglo en un rediseño
completo, crear un sistema nuevo, ni generar documentación
excesiva para un cambio de un formulario.
