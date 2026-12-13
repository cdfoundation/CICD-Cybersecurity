
---
título: "Build and Deploy"
enlaceTítulo: "Build and Deploy"
descripción: "Asegurar código generado por AI, validar modelos de IA, probar aplicaciones de IA y hacer cumplir controles de construcción y despliegue seguros."
peso: 20
tipo: docs
---


## Validación de objetos AI y seguridad de la entrega de software habilitado para IA

La inteligencia artificial introduce nuevas consideraciones de seguridad en el proceso de construcción y despliegue. código generado por AI, modelos de aprendizaje automático, impulsos, configuraciones de agentes y dependencias de apoyo deben ser validadas antes de que se incorporen en el software de producción.

**Fase 2: Compilación y despliegue** se centra en asegurar que los componentes de código generados por AI y aplicaciones de IA se construyan, prueben, verifiquen y autoricen de forma segura para su despliegue.

Esta fase amplía las prácticas tradicionales de seguridad de CI/CD para abordar vulnerabilidades específicas de IA, integridad de modelos, pruebas adversarias, permisos de agentes y la trazabilidad de artefactos de software relacionados con la IA.

El objetivo es establecer controles de seguridad automatizados que verifiquen la integridad y seguridad del software habilitado para la IA antes de que llegue a la producción.

## Resultado de la fase 2

Mediante la aplicación de estas prácticas, los equipos de DevOps establecen controles de seguridad automatizados para validar e implementar programas informáticos habilitados para IA.

Los resultados previstos incluyen:

- El código generado por la IA se valida mediante prácticas de desarrollo y pruebas seguras establecidas.
- Los modelos AI y los artefactos de apoyo se verifican por integridad y procedencia.
- Las aplicaciones de AI son probadas para la inyección rápida, comportamiento inseguro y ejecución de herramientas no autorizadas.
- Los agentes autónomos y los servicios de inteligencia artificial funcionan con permisos de despliegue definidos.
- Las versiones de software incluyen artefactos de IA rastreables, dependencias y resultados de evaluación de seguridad.
- La autorización del despliegue y las políticas de seguridad se aplican sistemáticamente.
- Se dispone de pruebas de seguridad para la gestión de la vulnerabilidad y las evaluaciones del cumplimiento en curso.

Estos resultados ayudan a asegurar que las aplicaciones habilitadas para AI entren en producción con artefactos verificados, controles de seguridad probados e información de liberación trazable.

## Marcos de seguridad conexos

Los siguientes marcos proporcionan orientación pertinente a las actividades de seguridad de la fase 2 de la IA.

| Marco | Orientación pertinente |
|---|---|
| [NIST SP 800-218 – Marco de desarrollo de software seguro](https://csrc.nist.gov/pubs/sp/800/218/final) | Producción de software segura, pruebas de seguridad, protección de artefactos e identificación de vulnerabilidad. |
| [NIST SP 800-218A – AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final) | Prácticas de desarrollo seguras específicas de la IA, incluidas las consideraciones relativas a la seguridad y el ciclo de vida modelo de la IA. |
| [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/) | Medición, evaluación, validación y gestión del riesgo de IA. |
| [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) | Inyección rápida, divulgación de información confidencial, vulnerabilidades de cadena de suministro, exceso de agencia y otros riesgos de aplicación AI. |
| [Firma del modelo OpenSSF](https://openssf.org/projects/model-signing/) | Firma y verificación de artefactos modelo AI para apoyar la integridad y la procedencia. |
| [SLSA](https://slsa.dev/) | Integridad de la cadena de suministro de software, creación de procedencia y protección contra la manipulación de artefactos. |

Estos marcos y proyectos proporcionan orientación y capacidades técnicas que pueden apoyar los controles de seguridad de la IA. No todos establecen requisitos obligatorios de cumplimiento reglamentario.


## Integración de la seguridad de la IA en la tubería CI/CD

Los controles de seguridad de la IA deben incorporarse en la automatización existente de la CI/CD en lugar de aplicarse como procesos manuales desconectados.

Esta sección cubrirá un típico flujo de trabajo de entrega de software habilitado para AI para incluir:
