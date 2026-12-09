# Ejemplo Modo A: tabla de pagos para copiar/adaptar

Prompt para Claude / Codex:

> Usa la skill ui-ux-con-referencias en Modo A para buscar
> una tabla de pagos para el CRM de FitFlow.
>
> Contexto: admin de gym, web, Vue 3. La tabla debe mostrar
> miembro, plan, monto, fecha, estado (al corriente / vencido)
> y acción de registrar pago. Quiero copiar su forma de mostrar
> pagos vencidos, no toda la pantalla.

Flujo esperado:

1. El agente confirma el modo A y el contexto.
2. Busca tablas de pagos / facturación en Dribbble, Behance
   y Tailwind UI, y presenta 3 opciones con enlace, qué se
   copiaría de cada una, pros y contras.
3. El usuario elige 1, por ejemplo: "la 2, pero con el badge
   de vencido de la 1".
4. El agente extrae la especificación del componente: columnas,
   badges, estados, acciones, espaciado y colores.
5. Confirma el plan visual con el usuario.
6. Construye solo esa tabla, adaptada a los datos reales de
   FitFlow, muestra el avance y pide revisión antes de seguir.
