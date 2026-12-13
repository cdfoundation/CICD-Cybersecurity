

---
título: "Pruebas de Seguridad AI y Equipo Rojo"
enlaceTítulo: "Pruebas de Seguridad AI y Equipo Rojo"
descripción: "Evaluar las aplicaciones de IA para la inyección rápida, la divulgación de datos confidenciales, el exceso de agencia, los productos inseguros y los riesgos de seguridad contradictorios."
peso: 300
tipo: docs
---


## Pruebas de seguridad de AI y Equipo Rojo - Fase 2: Construir y Despliegar

Las aplicaciones habilitadas para la inteligencia artificial introducen riesgos de seguridad que las pruebas tradicionales de seguridad de las aplicaciones no pueden identificarse plenamente.

Modelos de lenguaje grande (LLMs), generación aumentada de recuperación (RAG) los sistemas, y los agentes autónomos de IA procesan insumos dinámicos, interactúan con la información externa, y pueden invocar herramientas o ejecutar acciones.

Estas capacidades crean superficies de ataque que implican inyección rápida, divulgación de información confidencial, ejecución de herramientas no autorizadas, manejo de salida inseguro y agencia excesiva.

Durante Build and Deploy, las organizaciones deben incorporar evaluaciones de seguridad específicas de IA y pruebas contenciosas en los flujos de trabajo CI/CD.

Esta actividad se centra en identificar comportamientos de aplicación de IA inseguros antes del despliegue de la producción y establecer prácticas de pruebas de seguridad repetibles.

### Pruebas de Seguridad AI y Equipo Rojo

**Objetivo:** Identificar vulnerabilidades específicas de AI y comportamiento inseguro a través de evaluaciones de seguridad automatizadas, pruebas contenciosas y criterios de aceptación de liberación forzadas independientemente.

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) establece pruebas de seguridad y prácticas de identificación de vulnerabilidad para lanzamientos de software.

El [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/) hace hincapié en la evaluación y gestión de los riesgos durante todo el ciclo de vida del sistema AI.

El [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) identifica los riesgos comunes de seguridad de las aplicaciones de IA, incluyendo la inyección rápida, la divulgación de información confidencial, la manipulación inadecuada de productos y un organismo excesivo.

Para los equipos de DevOps, las evaluaciones de seguridad de IA deben automatizarse cuando sea práctico e incorporarse en los procesos de validación de la construcción y la liberación existentes.

Las pruebas de seguridad deben evaluar no sólo las respuestas del modelo, sino también si la aplicación impone controles de acceso, protege la información confidencial y evita acciones de herramientas no autorizadas.

Debido a que el comportamiento de IA puede ser indeterminado, los equipos deben definir escenarios de prueba repetibles, parámetros de ejecución, criterios de evaluación y umbrales de falla aceptables.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| OWASP LLM01 | Prompt prueba de inyección | Pruebe si los avisos directos o indirectos maliciosos pueden anular instrucciones o causar comportamiento de aplicación no autorizado. | [Promptfoo](https://github.com/promptfoo/promptfoo), [Garak](https://github.com/NVIDIA/garak) |
| OWASP LLM02 | Pruebas de divulgación de información confidencial | Evaluar si las respuestas de IA exponen datos confidenciales, credenciales, información personal o contexto restringido. | [Promptfoo](https://github.com/promptfoo/promptfoo), [Microsoft Presidio](https://github.com/microsoft/presidio) |
| OWASP LLM05 | Manejo de salida impropio | Pruebe si el contenido generado por AI puede desencadenar operaciones inseguras de aguas abajo, incluyendo la inyección o ejecución de comandos. | [OWASP ZAP](https://www.zaproxy.org/), [Semgrep](https://github.com/semgrep/semgrep) |
| OWASP LLM06 | Pruebas excesivas de la agencia | Evaluar si los agentes de IA pueden invocar herramientas no autorizadas, exceder los permisos asignados o realizar acciones no aprobadas. | [Inspección AI](https://github.com/UKGovernmentBEIS/inspect_ai), [Promptfoo](https://github.com/promptfoo/promptfoo) |
| OWASP LLM08 | Pruebas de seguridad RAG y recuperación | Prueba los flujos de trabajo de recuperación para la inyección de contenido no confiable, acceso no autorizado y manipulación de la información recuperada. | [Garak](https://github.com/NVIDIA/garak), [Promptfoo](https://github.com/promptfoo/promptfoo) |
| OWASP LLM10 | Pruebas del consumo de recursos | Evaluar si las solicitudes pueden causar la ejecución excesiva de modelos, el agotamiento de los recursos o el uso de servicios no controlados. | [k6](https://github.com/grafana/k6), [Locust](https://github.com/locustio/locust) |
| NIST SSDF PW.8; NIST AI RMF MEASURE | Evaluación de seguridad automatizada | Ejecute evaluaciones adversarias predefinidas y mantenga resultados mensurables de las pruebas de seguridad. | [Inspección AI](https://github.com/UKGovernmentBEIS/inspect_ai), [Promptfoo](https://github.com/promptfoo/promptfoo) |
| NIST SSDF PW.8, RV.2 | Pruebas de regresión de seguridad | Realizar evaluaciones de seguridad después de cambios en modelos, impulsos, herramientas, dependencias o lógica de aplicación. | [Jenkins](https://www.jenkins.io/), [Tekton](https://tekton.dev/) |
| NIST SSDF PO.1, PW.8 | Puertas de liberación de seguridad | Aplicar criterios de aceptación de seguridad mensurables y evitar las liberaciones cuando las evaluaciones de seguridad de AI sean necesarias fracasan. | [Agente de política abierta](https://www.openpolicyagent.org/), [Confeso](https://www.conftest.dev/) |

*Las herramientas de pruebas de seguridad de AI tienen diferentes capacidades y cobertura. Ninguna herramienta de prueba puede establecer que una aplicación de AI está libre de vulnerabilidades o comportamientos inseguros.*

#### Pruebas de seguridad esperadas

- Planes de prueba de seguridad de aplicación AI y criterios de aceptación.
- Prompt resultados de pruebas de inyección.
- Informes de evaluación de la información sensibles.
- Resultados de la prueba de permiso y ejecución de herramientas del agente.
- RAG y registros de pruebas de seguridad de recuperación.
- Resultado de las pruebas de consumo y abuso de recursos.
- Resultados de la prueba de regresión de seguridad.
- Registros de vulnerabilidades identificadas y actividades de rehabilitación.
- Los resultados de las puertas de seguridad automatizadas.
- Excepciones aprobadas y riesgos residuales documentados.
- Resultados de evaluación de IA rastreables asociados con los lanzamientos de aplicaciones.

These artifacts demonstrate that AI applications have undergone defined security evaluations before deployment.

Las pruebas de seguridad deben repetirse cuando se producen cambios significativos a modelos, impulsos, permisos de agente, fuentes de recuperación o herramientas conectadas.

## Recursos adicionales

- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/)
- [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/)
- [MITRE ATLAS](https://atlas.mitre.org/)
- [Inspección AI](https://inspect.aisi.org.uk/)
