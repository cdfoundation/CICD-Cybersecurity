
---
título: "Despliegue de puestos"
enlaceTítulo: "Despliegue de puestos"
descripción: "La vigilancia continua desplegó aplicaciones de IA, la gestión de vulnerabilidades, la auditoría de agentes autónomos y el apoyo a la rehabilitación segura con ayuda de IA."
peso: 30
tipo: docs
---

## Vigilancia continua de la seguridad de la inteligencia artificial y rehabilitación controlada

La seguridad no se detiene cuando una aplicación habilitada para la IA llega a la producción. Se descubren nuevas vulnerabilidades, los modelos de IA y las dependencias cambian, los agentes autónomos interactúan con los sistemas externos, y las amenazas emergentes pueden afectar las aplicaciones mucho después de su despliegue inicial.

**Fase 3: Posdespliegue** se centra en mantener la visibilidad continua de la seguridad en aplicaciones, modelos, agentes de IA desplegados y sus componentes de software de apoyo.

Esta fase amplía las prácticas tradicionales de gestión de la vulnerabilidad y de seguridad en tiempo de ejecución para hacer frente a las amenazas específicas de la IA, incluidas la inyección rápida, la actividad de agentes no autorizados, la divulgación de información confidencial, el compromiso modelo y las medidas automatizadas inseguras.

También explora cómo la inteligencia artificial puede apoyar el análisis y la rehabilitación de la vulnerabilidad manteniendo la validación independiente, la supervisión humana y los controles de seguridad auditables.

El objetivo es garantizar que el programa informático habilitado para actividades conjuntas siga siendo seguro durante todo su ciclo de vida operacional.

## Por qué la seguridad de AI debe continuar después del despliegue

Las actividades tradicionales de seguridad después del despliegue se centran en la vigilancia de las aplicaciones, la identificación de vulnerabilidades, la detección de comportamientos sospechosos y la aplicación de actualizaciones de seguridad.

Las aplicaciones habilitadas para actividades de inteligencia artificial presentan retos adicionales:

- **Cambiar las amenazas de IA:** Las técnicas de ataque recién descubiertas pueden afectar a las aplicaciones de IA desplegadas sin requerir cambios en su código fuente subyacente.
- **Actividad autónoma:** Los agentes de IA pueden ejecutar comandos, acceder a API, modificar recursos o interactuar con sistemas externos durante las operaciones de producción.
- **Vulnerabilidades de modelo y dependencia:** Los servicios de IA desplegados dependen de modelos, marcos, bibliotecas, contenedores y infraestructura de apoyo que puedan desarrollar nuevas exposiciones de seguridad.
- **Prompt Injection and Data Exposure:** Los insumos maliciosos y el contenido externo no confiable pueden manipular el comportamiento del modelo o exponer información sensible.
- **Visibilidad limitada del despliegue:** Las organizaciones pueden carecer de un inventario preciso de los que se están produciendo modelos de IA, impulsos, dependencias y configuraciones.
- **Riesgos de Remediación Asistados por AI:** Las soluciones de seguridad generadas por AI pueden introducir problemas de compatibilidad, cambios no deseados o vulnerabilidades nuevas si se aplican sin validación.

Para hacer frente a estos desafíos se requiere una vigilancia continua de la seguridad, inventarios precisos de activos desplegados y flujos de trabajo de rehabilitación controlados.


#

## Fase 3: Resultados del despliegue de puestos

Mediante la aplicación de esas prácticas, los equipos de DevOps y de seguridad establecen una supervisión continua de la seguridad del programa informático habilitado para actividades conjuntas.

Los resultados previstos incluyen:

- Las aplicaciones de IA desplegadas son supervisadas por comportamientos sospechosos, acceso no autorizado y amenazas emergentes.
- Los agentes de IA operan con historias de ejecución observables y auditables.
- Las vulnerabilidades de los programas recientemente reveladas se correlacionan con las aplicaciones y dependencias de producción afectadas.
- Los riesgos conductuales específicos de AI se evalúan junto con las vulnerabilidades tradicionales del software.
- Los cambios de remediación asistidos por AI se prueban y aprueban de forma independiente antes de la liberación.
- Los modelos, agentes y aplicaciones compuestos pueden ser aislados, volcados o recuperados.
- Las pruebas de seguridad respaldan la investigación de incidentes, la gestión de la vulnerabilidad y las evaluaciones del cumplimiento.
- Las conclusiones de la seguridad de la producción proporcionan información sobre las actividades anteriores de seguridad del CI/CD.

Estos resultados apoyan un modelo de seguridad continuo en el que se extiende la vigilancia, la identificación de la vulnerabilidad, la rehabilitación y la verificación durante todo el ciclo de vida operacional.

## Marcos de seguridad conexos

Los siguientes marcos proporcionan orientación pertinente a las actividades de seguridad de la tercera fase.

| Marco | Orientación pertinente |
|---|---|
| [NIST SP 800-218 – Marco de desarrollo de software seguro](https://csrc.nist.gov/pubs/sp/800/218/final) | Identificación de vulnerabilidades, remediación, análisis de causas profundas y mejoras para asegurar prácticas de desarrollo. |
| [NIST SP 800-218A – AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final) | Consideraciones específicas para el desarrollo seguro y la gestión de la vulnerabilidad en todo el ciclo de vida de la AI. |
| [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/) | Supervisión, medición, gobernanza y gestión continua de los riesgos relacionados con la IA. |
| [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) | Riesgos de seguridad de la IA, incluyendo inyección rápida, divulgación de información confidencial, manipulación inadecuada de productos, excesiva agencia y amenazas relacionadas con el modelo. |
| [NIST Cybersecurity Framework 2.0](https://www.nist.gov/cyberframework) | Actividades continuas de gestión, detección, respuesta y recuperación del riesgo de ciberseguridad. |
| [NIST SP 800-61 – Respuesta del incidente](https://csrc.nist.gov/pubs/sp/800/61/r3/final) | Planificación de la respuesta de incidentes, detección, análisis, contención y recuperación. |
| [OpenSSF](https://openssf.org/) | Seguridad de la cadena de suministro de software de código abierto, gestión de la vulnerabilidad y prácticas de desarrollo seguras. |

Estos marcos proporcionan orientación para la aplicación y la gestión de los controles de seguridad de la IA, y no todos establecen requisitos obligatorios de cumplimiento reglamentario.

## Integración de la seguridad de la IA en la tubería CI/CD

Los controles de seguridad de la IA deben incorporarse en la automatización existente de la CI/CD en lugar de aplicarse como procesos manuales desconectados.

Esta sección cubrirá un típico flujo de trabajo de entrega de software habilitado para AI para incluir:
