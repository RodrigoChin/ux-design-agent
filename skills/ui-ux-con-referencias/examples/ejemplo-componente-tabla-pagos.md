# Ejemplo Modo A: tabla de pagos para copiar/adaptar

Prompt para Claude / Codex:

> Usa la skill ui-ux-con-referencias en Modo A para buscar
> una tabla de pagos para el CRM de FitFlow.
>
> Contexto: admin de gym, web, Vue 3. La tabla debe mostrar
> miembro, plan, monto, fecha, estado (al corriente / vencido)
> y acción de registrar pago. Quiero copiar su forma de mostrar
> pagos vencidos, no toda la pantalla.

Flujo esperado, autónomo (el prompt dice “avanza sin
preguntarme por cada detalle”):

1. El agente confirma el modo A y el contexto.
2. Busca tablas de pagos / facturación en Dribbble, Behance
   y Tailwind UI, y recomienda 1 con enlace, qué patrón
   se adaptaría de ella, pros y contras. No presenta
   3 opciones ni espera una elección: es autónomo.
3. El agente extrae la especificación del componente: columnas,
   badges, estados, acciones, espaciado y colores.
4. Construye solo esa tabla, adaptada a los datos reales de
   FitFlow, y entrega con la recomendación y los supuestos.
   El usuario puede pedir otra opción después.

Si el usuario hubiera pedido modo guiado o opciones,
el paso 2 presentaría 2-3 alternativas y esperaría su
elección antes de construir.
