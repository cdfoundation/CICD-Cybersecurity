---
title: "AI Application Threat Modeling"
linkTitle: "AI Application Threat Modeling"
description: "Determinación de los riesgos de seguridad de las aplicaciones de IA, como la inyección rápida, el organismo excesivo, la exposición de datos, la integración de herramientas inseguras y las violaciones de los límites de confianza."
weight: 300
type: docs
---


## AI Application Threat Modeling - Fase 1: Code and Prebuild

Las aplicaciones de inteligencia artificial introducen riesgos de seguridad que se extienden más allá de los que se encuentran en las arquitecturas de software tradicionales (LLMs), generación aumentada de recuperación (RAG), agentes autónomos, fuentes de datos externas e integraciones de herramientas crean nuevas superficies de ataque y relaciones de confianza.

Estos sistemas pueden procesar los impulsos no confiados, recuperar contenido externo, invocar herramientas privilegiadas y generar salidas que influyan en el comportamiento de la aplicación.

Durante el Código y Prebuild, las organizaciones deben realizar modelos de amenazas específicos para la IA para identificar posibles vulnerabilidades antes de que los componentes de aplicación se implementen o se integren en el pipeline CI/CD.

Esta fase se centra en identificar caminos de ataque, evaluar los límites de seguridad y establecer controles para prevenir el comportamiento no autorizado del modelo, la divulgación de información confidencial y las acciones de agentes inseguros.

Las siguientes actividades enumeran las orientaciones de seguridad del NIST y las categorías de riesgo de la OWASP AI a las prácticas de modelado de amenazas viables y sugirieron instrumentos de código abierto.

### AI Application Threat Modeling

**Objetivo:** Identificar y documentar superficies de ataque específicas de AI, límites de confianza, amenazas potenciales y controles de seguridad adecuados antes de desarrollar o desplegar aplicaciones habilitadas para inteligencia artificial.

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) pone de relieve la integración de las necesidades de seguridad y el análisis de riesgos en las actividades de diseño y desarrollo de programas informáticos.

El [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/) proporciona orientación para identificar, medir y gestionar los riesgos asociados con los sistemas de IA.

El [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) identifica los riesgos que incluyen la inyección rápida, la divulgación de información confidencial, la vulnerabilidad de la cadena de suministro, la manipulación inadecuada de productos y el excesivo organismo.

Para los equipos de DevOps, el modelado de amenazas debe integrarse en los exámenes de arquitectura de aplicaciones, la planificación del desarrollo y la definición de los requisitos de seguridad.

Los componentes de IA deben ser evaluados como parte de la arquitectura de aplicación completa en lugar de como modelos aislados.

Los modelos de amenazas deben identificar cómo interactúan los usuarios, los modelos, los agentes, la información recuperada y los servicios externos y dónde deben aplicarse los límites de confianza.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST SSDF PW.1, PW.2 | Modelización de la amenaza de aplicación de la AI | Crear modelos de amenazas arquitectónicas que identifiquen componentes de IA, servicios externos, flujos de datos y límites de seguridad. | [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/), [OWASP pytm](https://github.com/OWASP/pytm) |
| OWASP LLM01 | Evaluación del riesgo de inyección | Identificar rutas directas e indirectas de inyección rápida a través de entrada de usuario, documentos recuperados, resultados de herramientas y contenido externo. | [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/), [Promptfoo](https://github.com/promptfoo/promptfoo) |
| OWASP LLM06 | Evaluación excesiva de los organismos | Identificar herramientas y acciones que podrían permitir que los agentes de IA excedan permisos autorizados o realicen operaciones inseguras. | [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/), [Agente de política abierta](https://www.openpolicyagent.org/) |
| OWASP LLM02 | Exposición de información sensible | Documentar flujos de datos sensibles e identificar la posible divulgación a través de impulsos, salidas modelo, registros e integraciones externas. | [Microsoft Presidio](https://github.com/microsoft/presidio), [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/) |
| OWASP LLM05 | Manejo de productos inseguros | Identificar dónde se ejecuta, se realiza, se realiza, se analiza o se transmite a los sistemas de aguas abajo sin una validación suficiente. | [OWASP pytm](https://github.com/OWASP/pytm), [Semgrep](https://github.com/semgrep/semgrep) |
| OWASP LLM08 | Retrieval and vector security | Evaluar la recuperación no autorizada, la inyección de contenido malicioso, las debilidades del control de acceso y la exposición a través de bases de datos vectoriales. | [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/), [Garak](https://github.com/NVIDIA/garak) |
| NIST AI RMF MAP, MEASURE | Evaluación del riesgo de AI | Evaluar la probabilidad, el impacto potencial, el contexto del sistema y las mitigación apropiadas para las amenazas identificadas de IA. | [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/), [DefectoDojo](https://github.com/DefectDojo/django-DefectDojo) |
| NIST SSDF PW.1, PW.2 | Definición de los requisitos de seguridad | Convertir amenazas identificadas en requisitos de diseño, criterios de aceptación y tareas de pruebas de seguridad. | [OWASP pytm](https://github.com/OWASP/pytm), [Agente de política abierta](https://www.openpolicyagent.org/) |

*Herramientas de modelado de amenazas soportan la identificación de riesgos y la documentación. Herramientas de prueba como Promptfoo y Garak pueden ayudar a validar amenazas seleccionadas pero no sustituir el modelado de amenazas arquitectónicas.*

#### Pruebas de seguridad esperadas

- Modelos de amenaza de aplicación AI documentados.
- Diagramas de arquitectura que identifican componentes de IA y servicios externos.
- Diagramas de flujo de datos que muestran entradas modelo, salidas e interacciones de herramientas.
- Límites fiduciarios identificados y puntos de integración sensibles a la seguridad.
- Prompt inyección y evaluaciones de riesgo de uso indebido del agente.
- Evaluaciones de exposición de información sensibles.
- Documented AI security risks and assigned risk owners.
- Requisitos de seguridad y planes de mitigación derivados de amenazas identificadas.
- Registros de revisiones de arquitectura y actualizaciones de modelos de amenazas.

These artifacts provide evidence that AI-specific security risks were considered during application planning and design.

Los modelos de amenazas elaborados durante la fase 1 deben informar sobre las actividades automatizadas de pruebas de seguridad de la IA y validación de la liberación realizadas durante la fase 2: Construir y Despliegar.

## Recursos adicionales

- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/)
- [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/)
- [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/)
- [MITRE ATLAS](https://atlas.mitre.org/)
