---
title: "Supervisión de la actividad del agente de inteligencia"
linkTitle: "Supervisión de la actividad del agente de inteligencia"
description: "Supervisión de agentes autónomos de IA para la ejecución no autorizada de herramientas, permisos excesivos, acciones sospechosas y violaciones de las políticas de seguridad."
weight: 300
type: docs
---


## Supervisión de la actividad del agente de inteligencia artificial - Fase 3: Despliegue de puestos

Los agentes autónomos de IA presentan riesgos de seguridad porque pueden ejecutar acciones en lugar de simplemente generar respuestas. Los agentes de producción pueden interactuar con API, acceder a bases de datos, ejecutar comandos, modificar archivos, invocar herramientas externas y comunicarse con otros agentes. Estas capacidades crean preocupaciones de seguridad cuando los agentes realizan acciones no autorizadas, exceden los permisos asignados, exponen información confidencial o responden a instrucciones manipuladas.

Durante el Despliegue de Correos, las organizaciones deben monitorear continuamente la actividad del agente de IA para detectar comportamientos sospechosos, hacer cumplir los límites de autorización y mantener registros auditables de operaciones de agentes.

Esta actividad se centra en el establecimiento de la visibilidad en las identidades de los agentes, las llamadas de herramientas, los permisos, la historia de la ejecución y las acciones sensibles a la seguridad.

### Supervisión de la actividad del agente de inteligencia

**Objetivo:** Garantizar la actividad autónoma de los agentes de inteligencia artificial es observable, atribuible y auditable, con controles capaces de detectar acciones no autorizadas, permisos excesivos y violaciones de las políticas de seguridad.

El [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/) proporciona orientación para el seguimiento y la gestión de los riesgos relacionados con la IA en todo el funcionamiento del sistema.

El [NIST Cybersecurity Framework 2.0](https://www.nist.gov/cyberframework) establecer prácticas para monitorear sistemas, detectar actividades sospechosas y gestionar los riesgos de seguridad relacionados con el acceso.

El [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) identifica a agencia excesiva como un riesgo de seguridad cuando los sistemas de IA tienen funcionalidad, permisos o autonomía innecesarias.

Para los equipos de DevOps, los agentes autónomos deben ser supervisados de forma similar a otros servicios automatizados privilegiados, con mayor visibilidad en la selección y ejecución de herramientas dirigidas por modelos.

Los controles de seguridad deben registrar qué agente inició una acción, qué recursos se accedió, qué instrumento se invocó, y si la acción fue autorizada.

Las explicaciones generadas por los agentes no deben sustituir los registros de auditoría independientes, los registros de control de acceso y la telemetría de ejecución.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST AI RMF MEASURE, MANAGE | Vigilancia de actividad del agente | Recopilar trazas y eventos asociados con la ejecución de agentes, solicitudes de modelos y interacciones de herramientas externas. | [OpenTelemetry](https://opentelemetry.io/), [Jaeger](https://www.jaegertracing.io/) |
| NIST CSF PR.AA; OWASP LLM06 | Vigilancia de la identidad y el acceso de los agentes | Supervisar la autenticación, las decisiones de autorización y el acceso a los recursos protegidos. | [Keycloak](https://www.keycloak.org/), [Agente de política abierta](https://www.openpolicyagent.org/) |
| OWASP LLM06 | Supervisión de la ejecución de herramientas del agente | Grabar llamadas de herramienta e identificar comandos no autorizados, operaciones de API o modificaciones de recursos inesperadas. | [OpenTelemetry](https://opentelemetry.io/), [Falco](https://falco.org/) |
| OWASP LLM01, LLM06 | Detección de la manipulación de la instrucción del agente | Investigar acciones de agentes sospechosos asociadas con insumos no confiados, contenido recuperado, o instrucciones manipuladas. | [Promptfoo](https://github.com/promptfoo/promptfoo), [Garak](https://github.com/NVIDIA/garak) |
| NIST CSF DE.CM | Detección de ejecución de procesos sospechosa | Supervisar las cargas de trabajo de los agentes para la ejecución inesperada del proceso, la escalada de privilegios y la actividad del sistema. | [Falco](https://falco.org/), [Tetragon](https://tetragon.io/) |
| NIST CSF PR.AA | Aplicación de la política de autorización del agente | Evaluar permisos independientemente de las instrucciones generadas por AI y negar operaciones no autorizadas. | [Agente de política abierta](https://www.openpolicyagent.org/), [Casbin](https://casbin.org/) |
| NIST CSF DE.AE | Correlación de actividad del agente | Registros de ejecución de agentes correlatos con registros de aplicaciones, eventos de autenticación y hallazgos de seguridad de infraestructura. | [OpenSearch](https://opensearch.org/), [Wazuh](https://github.com/wazuh/wazuh) |
| NIST CSF RS.MI | Contención del agente | Apoyar la suspensión de la carga de trabajo de los agentes comprometidos y la revocación de las credenciales afectadas. | [Kubernetes](https://kubernetes.io/), [Keycloak](https://www.keycloak.org/) |
| NIST AI RMF MANAGE | Auditoría de actividad del agente | Retener registros de acciones sensibles a la seguridad, resultados de ejecución de herramientas y decisiones de autorización para la investigación. | [OpenTelemetry](https://opentelemetry.io/), [OpenSearch](https://opensearch.org/) |

*La vigilancia registra lo que un agente intentó o realizó, mientras que los sistemas de autorización de confianza deben determinar de forma independiente qué acciones están permitidas.*

#### Pruebas de seguridad esperadas

- Inventario de agentes activos de IA y identidades asignadas.
- Registros de autenticación y autorización del agente.
- Registros de invocación y ejecución de herramientas de agente.
- Registros de acceso a APIs y servicios protegidos.
- Alertas identificando acciones no autorizadas o sospechosas.
- Permiso del agente y resultados de la aplicación de políticas.
- Ejecuciones de ejecución del proceso y seguridad de infraestructura.
- Registros de seguridad de la actividad de los agentes relacionados con el cuerpo y la aplicación.
- Registros de agentes suspendidos y credenciales revocadas.
- Registros de investigación y remediación de seguridad.
- Senderos de auditoría que vinculan las acciones de los agentes a la iniciación de solicitudes y contextos de ejecución.

Estos artefactos demuestran que los agentes autónomos de IA operan bajo controles de seguridad vigilados y ejecutables.

La vigilancia de los agentes debe apoyar la investigación oportuna de las operaciones no autorizadas, manteniendo al mismo tiempo pruebas suficientes para determinar qué medidas ocurrieron y qué sistemas se vieron afectados.

## Recursos adicionales

- [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/)
- [NIST Cybersecurity Framework 2.0](https://www.nist.gov/cyberframework)
- [OWASP Excessive Agency](https://genai.owasp.org/llmrisk/llm062025-excessive-agency/)
- [OpenTelemetry](https://opentelemetry.io/)
- [Falco](https://falco.org/)
- [Agente de política abierta](https://www.openpolicyagent.org/)
