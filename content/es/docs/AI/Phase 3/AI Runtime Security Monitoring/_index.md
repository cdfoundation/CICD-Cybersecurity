---
title: "AI Runtime Security Monitoring"
linkTitle: "AI Runtime Security Monitoring"
description: "Monitoreo continuo implementó aplicaciones de IA para la inyección rápida, exposición de información sensible, comportamiento de modelos sospechosos y amenazas de seguridad de tiempo de ejecución."
weight: 100
type: docs
---


## AI Runtime Security Monitoring - Phase 3: Post Deploy

Las aplicaciones de inteligencia artificial introducen comportamientos de tiempo de ejecución que la vigilancia tradicional de la seguridad de la aplicación puede no capturar completamente (LLMs), generación aumentada de recuperación (RAG) sistemas y agentes autónomos interactúan con usuarios, fuentes de datos externas, API y servicios de apoyo de manera que puedan crear riesgos de seguridad adicionales.

Estos riesgos incluyen la inyección rápida, la divulgación de información confidencial, la ejecución de herramientas no autorizadas, la manipulación de modelos y el abuso de recursos.

Durante el Despliegue de Postes, las organizaciones deben vigilar continuamente las aplicaciones de IA para identificar actividades sospechosas, detectar las violaciones de las políticas de seguridad y responder a las amenazas emergentes.

Esta actividad amplía las prácticas establecidas de monitoreo de seguridad en tiempo de ejecución para incluir comportamientos específicos de AI, interacciones modelo y eventos de seguridad de aplicaciones.

### AI Runtime Security Monitoring

**Objetivo:** Detectar e investigar comportamientos sospechosos de aplicación de AI, acceso no autorizado, intentos de inyección rápidos, exposición de información confidencial y violaciones de las políticas de seguridad en tiempo de ejecución.

El [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/) hace hincapié en la medición, la vigilancia y la gestión de los riesgos asociados con los sistemas de IA.

El [NIST Cybersecurity Framework 2.0](https://www.nist.gov/cyberframework) proporciona orientación para identificar, detectar, responder y recuperarse de amenazas de ciberseguridad.

El [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) identifica las amenazas específicas de la IA, incluyendo la inyección rápida, la divulgación de información confidencial, el excesivo organismo y el consumo sin límites.

Para los equipos de DevOps, la vigilancia en tiempo de ejecución debe combinar la telemetría de aplicaciones, los eventos de seguridad de infraestructura, los trazos de interacción con las IA y las políticas de seguridad aplicadas de forma independiente.

El monitoreo debe recopilar información suficiente para investigar comportamientos sospechosos al mismo tiempo que protege los avisos confidenciales, información de los usuarios, credenciales y salidas de modelos sensibles.

Las explicaciones generadas por la IA de actividades sospechosas no deben sustituir las pruebas de seguridad reunidas independientemente.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST AI RMF MEASURE, MANAGE | Vigilancia de tiempo de ejecución de la aplicación AI | Recopilar trazas de aplicaciones, métricas, errores y telemetría de interacción AI para establecer bases de referencia operacionales y de seguridad. | [OpenTelemetry](https://opentelemetry.io/), [Prometeo](https://prometheus.io/) |
| OWASP LLM01 | Control de inyección de prompta | Supervisar patrones de entrada sospechosos y utilizar evaluaciones de seguridad para investigar posibles intentos de inyección rápida. | [Promptfoo](https://github.com/promptfoo/promptfoo), [Garak](https://github.com/NVIDIA/garak) |
| OWASP LLM02 | Detección de la exposición de información sensible | Detectar información sensible potencialmente expuesta en la telemetría de aplicación debidamente autorizada y protegida. | [Microsoft Presidio](https://github.com/microsoft/presidio), [OpenTelemetry](https://opentelemetry.io/) |
| OWASP LLM05, LLM06 | Ejecución de la herramienta sospechosa | Detectar comandos inesperados, ejecución de procesos y operaciones no autorizadas iniciadas por aplicaciones habilitadas por AI. | [Falco](https://falco.org/), [Tetragon](https://tetragon.io/) |
| OWASP LLM10 | Supervisión del uso indebido de recursos | Supervisar las tasas de solicitud de inferencia, el consumo de recursos, latencia de servicios y patrones de uso anormales. | [Prometeo](https://prometheus.io/), [Grafana](https://github.com/grafana/grafana) |
| NIST CSF DE.CM | Supervisión continua de la infraestructura | Supervisar los contenedores, las cargas de trabajo de Kubernetes y apoyar la infraestructura de aplicaciones de IA para actividades sospechosas. | [Falco](https://falco.org/), [Wazuh](https://github.com/wazuh/wazuh) |
| NIST CSF DE.AE | Correlación del evento de seguridad | Correlacione eventos de aplicación AI con registros de infraestructura, registros de autenticación y alertas de seguridad. | [OpenSearch](https://opensearch.org/), [Wazuh](https://github.com/wazuh/wazuh) |
| NIST AI RMF MANAGE | Ejecución de políticas en tiempo de ejecución | Ejecute políticas de acceso, red y ejecución definidas independientemente de las instrucciones generadas por modelos. | [Agente de política abierta](https://www.openpolicyagent.org/), [Kyverno](https://kyverno.io/) |
| NIST CSF DE.CM, RS.AN | Investigación y pruebas de seguridad | Preserve security-relevant telemetry and records needed to investigate suspected AI incidents. | [OpenTelemetry](https://opentelemetry.io/), [OpenSearch](https://opensearch.org/) |

*Las herramientas de observabilidad recogen y analizan información de tiempo de ejecución pero no detectan automáticamente cada ataque específico de AI. Las herramientas de prueba de inyección de prompta apoyan principalmente las evaluaciones de seguridad y requieren una integración adicional para el monitoreo continuo.*

#### Pruebas de seguridad esperadas

- Configuraciones de monitoreo de tiempo de aplicación AI.
- Trazas de servicio AI, métricas y registros de eventos de seguridad.
- Registros de entrada sospechosa detectado o comportamiento de aplicación.
- Alertas no autorizadas de ejecución de herramientas y violación de acceso.
- Resultados de detección de la exposición de información sensible.
- Uso de recursos e informes anormales de vigilancia del consumo.
- Resultados de seguridad de la infraestructura y el tiempo de ejecución de contenedores.
- Registros relacionados con aplicaciones y eventos de seguridad.
- Registros de investigación de incidentes de seguridad.
- Ejecución de políticas en tiempo de ejecución y pruebas de respuesta de alerta.

These artifacts demonstrate that deployed AI applications are subject to continuous security monitoring and that security-relevant events can be investigated.

Las conclusiones de la vigilancia deberían incorporarse a la gestión de la vulnerabilidad, la respuesta a los incidentes y los requisitos de seguridad aplicados durante las fases anteriores del CI/CD.

## Recursos adicionales

- [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/)
- [NIST Cybersecurity Framework 2.0](https://www.nist.gov/cyberframework)
- [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/)
- [OpenTelemetry](https://opentelemetry.io/)
- [Falco](https://falco.org/)
- [MITRE ATLAS](https://atlas.mitre.org/)
