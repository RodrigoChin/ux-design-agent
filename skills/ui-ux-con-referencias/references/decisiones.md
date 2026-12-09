# Decisiones de diseño: plantilla e instrucciones

Este archivo es solo la plantilla. No guardes aquí
decisiones de un proyecto, datos de clientes ni secretos.
Las decisiones particulares van en la documentación
existente del proyecto.

## Dónde guardarlas

1. Si el proyecto ya tiene un lugar para decisiones de
   diseño, por ejemplo un ADR, un doc de diseño o el
   README del módulo, guarda la decisión ahí.
2. Solo si no existe un lugar adecuado, usa
   `.ux-design-agent/decisiones.md` en el proyecto.
   Nunca dentro de la skill instalada.
3. Para cambios menores, no crees un registro. Basta
   con anotar la decisión en la entrega o en el commit.

## Plantilla

```
Fecha: <AAAA-MM-DD>
Decisión: <qué se decidió, en 1 línea>
Contexto: <qué problema resolvía>
Razón: <por qué esta opción y no otra>
Compromisos: <qué se pierde con esta elección>
Supuestos: <qué se asumió para avanzar>
Evidencia: <enlace, captura o prueba, si la hay>
Aprendizaje posterior: <qué se observó en uso real, si lo hay>
```

## Reglas

- Una decisión por entrada, breve.
- No dupliques documentación: si ya está en otro doc,
  enlázalo, no lo copies.
- Actualiza la entrada si cambia la decisión, no crees
  una nueva contradictoria sin decir qué reemplaza.
- No guardes datos de clientes, secretos ni credenciales.
