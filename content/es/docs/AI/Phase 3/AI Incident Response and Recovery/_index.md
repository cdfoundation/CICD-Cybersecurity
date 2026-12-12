---
title: "AI Incident Response and Recovery"
linkTitle: "AI Incident Response and Recovery"
description: "Detectar, investigar, contener y recuperar incidentes relacionados con la ciberseguridad relacionados con la IA que involucran modelos, agentes, impulsos y infraestructura de apoyo."
weight: 500
type: docs
---

## AI Incident Response and Recovery - Phase 3: Post Deploy

Las aplicaciones habilitadas para la IA introducen escenarios de incidentes de seguridad que pueden diferir de los compromisos tradicionales de aplicaciones e infraestructura.

Los incidentes pueden incluir inyección rápida, ejecución de agentes no autorizados, artefactos modelo comprometidos, contenido de recuperación manipulado, exposición de información confidencial o abuso de herramientas y servicios externos.

Estos incidentes pueden afectar el comportamiento de la aplicación incluso cuando los binarios de software subyacentes permanecen inalterados.

Durante el despliegue de puestos, las organizaciones deberían ampliar los procedimientos establecidos de respuesta a incidentes de ciberseguridad para incluir amenazas específicas de inteligencia artificial, activos afectados y necesidades de recuperación.

Esta actividad se centra en la detección e investigación de incidentes de seguridad de la IA, que contienen sistemas afectados, la preservación de pruebas, el restablecimiento de configuraciones de confianza y la incorporación de las lecciones aprendidas en las prácticas de seguridad del CI/CD.

### AI Incident Response and Recovery

**Objetivo:** Establecer procesos repetibles para detectar, investigar, contener, recuperar y documentar incidentes de seguridad relacionados con la IA, preservando al mismo tiempo pruebas de seguridad fiables y evitando la recurrencia.

El [NIST Cybersecurity Framework 2.0](https://www.nist.gov/cyberframework) establece un enfoque de ciclo de vida para la gestión del riesgo de ciberseguridad, incluyendo la detección, respuesta y recuperación.

[NIST SP 800-61 Rev. 3](https://csrc.nist.gov/pubs/sp/800/61/r3/final) proporciona recomendaciones de respuesta a incidentes alineadas con el Marco de Seguridad Cibernética NIST.

El [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/) proporciona orientación para medir y gestionar los riesgos asociados con los sistemas de IA.

Para los equipos de DevOps, la respuesta a incidentes debe incorporar la telemetría de aplicaciones de IA, los registros de ejecución de agentes, los inventarios de modelos y configuración, las pruebas de despliegue y la información sobre la dependencia de software.

Los equipos de seguridad deberían poder identificar qué componentes de IA estaban involucrados, qué acciones ocurrieron, qué recursos se vieron afectados, y si el incidente implicaba software comprometido, comportamiento de modelo manipulado o actividad de agente no autorizado.

La recuperación debe restaurar tanto los artefactos de software de confianza como las configuraciones de IA aprobadas, permisos, modelos y fuentes de datos.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST CSF DE.CM, DE.AE | Detección de incidentes de seguridad de la AI | Detectar interacciones de modelos sospechosos, ejecución de agentes inesperados, acceso no autorizado y eventos de seguridad de infraestructura. | [Falco](https://falco.org/), [Wazuh](https://github.com/wazuh/wazuh) |
| NIST CSF RS.AN | Investigación del incidente de AI | Correlacione la telemetría de aplicación AI, llamadas de herramientas de agente, registros de autenticación y registros de infraestructura. | [OpenSearch](https://opensearch.org/), [OpenTelemetry](https://opentelemetry.io/) |
| NIST CSF ID.AM, RS.AN | Identificación de activos Afectados | Identificar modelos afectados, dependencias de software, liberaciones de aplicaciones, configuraciones y entornos desplegados. | [Ortelius](https://ortelius.io/), [GUAC](https://guac.sh/) |
| NIST CSF RS.AN | Conservación de las pruebas de seguridad | Preserve registros de ejecución relevantes, eventos de seguridad, registros de despliegue y identificadores de artefactos modelo para la investigación. | [OpenSearch](https://opensearch.org/), [Velociraptor](https://docs.velociraptor.app/) |
| NIST CSF RS.MI | Contención de agentes y carga de trabajo | Aislar cargas de trabajo comprometidas, suspender la ejecución de los agentes y restringir el acceso a los servicios afectados. | [Kubernetes](https://kubernetes.io/), [Cilium](https://cilium.io/) |
| NIST CSF PR.AA, RS.MI | Credencial y revocación de permisos | Rechazar las identidades afectadas, rotar las credenciales y restringir los permisos de agente comprometido. | [Keycloak](https://www.keycloak.org/), [Agente de política abierta](https://www.openpolicyagent.org/) |
| NIST CSF RC.RP | Recuperación de artefactos confiables | Restaurar versiones de aplicaciones aprobadas, imágenes de contenedores, modelos, impulsos y configuraciones de implementación. | [Argo CD](https://argo-cd.readthedocs.io/), [Flux](https://fluxcd.io/) |
| NIST CSF RC.RP | Validación de recuperación | Ejecutar la seguridad y la validación funcional antes de restaurar los servicios de IA afectados a la producción. | [Jenkins](https://www.jenkins.io/), [Promptfoo](https://github.com/promptfoo/promptfoo) |
| NIST CSF RS.MA, RS.AN | Coordinación y seguimiento de incidentes | Mantener registros de incidentes, asignar responsabilidades de investigación y acciones de respuesta a documentos. | [DFIR-IRIS](https://github.com/dfir-iris/iris-web), [Gitea](https://about.gitea.com/) |
| NIST CSF ID.IM | Mejora continua de la seguridad | Convertir hallazgos de incidentes en requisitos de seguridad para el desarrollo, pruebas de regresión y políticas actualizadas de CI/CD. | [Gitea](https://about.gitea.com/), [Agente de política abierta](https://www.openpolicyagent.org/) |

*Las herramientas enumeradas apoyan las actividades de detección, investigación, contención y recuperación de incidentes, no reemplazan un proceso establecido de respuesta a incidentes o garantizan la identificación de cada amenaza específica de AI.*

#### IA Incident Response Workflow

Un proceso típico de respuesta a incidentes de seguridad de la AI debería incluir:

**1. Detección y Triage**

Identificar comportamientos sospechosos de IA, acciones de agentes no autorizados, exposición de información sensible, o eventos de seguridad de infraestructura.

Determinar el impacto potencial e iniciar los procedimientos adecuados de respuesta a incidentes.

**2. Evaluación de la investigación y los efectos**

Recopilar las correspondientes telemetrías, registros de ejecución de agentes, información modelo, versiones de configuración y pruebas de despliegue.

Identificar aplicaciones afectadas, usuarios, servicios e infraestructura de apoyo.

**3. Containment**

Restringir los servicios comprometidos, suspender los agentes afectados, revocar las credenciales y evitar operaciones no autorizadas adicionales.

Los procedimientos de contención deben preservar las pruebas cuando sea práctico.

**4. Remediación**

Ejecutar vulnerabilidades identificadas, eliminar configuraciones maliciosas o contenido, reemplazar artefactos comprometidos y abordar caminos de acceso no autorizados.

Los cambios deben validarse mediante flujos de trabajo establecidos de CI/CD.

**5. Recuperación**

Restaurar versiones de modelos aprobadas, impulsos, configuraciones de agentes, artefactos de aplicaciones y ajustes de infraestructura.

Verifique que los servicios recuperados funcionan dentro de los límites de seguridad aprobados antes de reanudar las operaciones normales.

**6. Enseñanzas adquiridas**

Document root causes, incident impact, remediation outcomes, and opportunities to improve security controls.

Actualizar modelos de amenazas, pruebas de seguridad, reglas de monitoreo y políticas de implementación para reducir la probabilidad de recurrencia.

#### Pruebas de seguridad esperadas

- Registros y alertas de detección de incidentes de seguridad de AI.
- Evaluaciones de clasificación de incidentes y gravedad.
- Registros de aplicación AI y ejecución de agentes.
- Registros de configuración de modelos, rápidos y agentes.
- Componente de software afectado e inventarios de despliegue.
- Conclusiones de la investigación de seguridad y plazos de incidentes.
- Registros de cargas de trabajo y agentes suspendidos.
- Registros de revocación y restricción de acceso.
- Cambios de remediación y resultados de validación asociados.
- Procedimientos de recuperación y registros de devolución aprobados.
- Resultados de seguridad y pruebas funcionales tras la recuperación.
- Cierre de incidentes e informes de examen posterior al incidente.
- Actualización de modelos de amenazas, políticas de monitoreo y requisitos de seguridad CI/CD.

These artifacts demonstrate that AI-related security incidents can be investigated and resolved through structured, repeatable processes.

Las conclusiones de los incidentes de seguridad deben servir de base para futuras actividades de desarrollo, ensayo y despliegue.

## Recursos adicionales

- [NIST Cybersecurity Framework 2.0](https://www.nist.gov/cyberframework)
- [NIST SP 800-61 Rev. 3 - Respuesta del incidente](https://csrc.nist.gov/pubs/sp/800/61/r3/final)
- [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/)
- [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/)
- [MITRE ATLAS](https://atlas.mitre.org/)
- [OpenTelemetry](https://opentelemetry.io/)
- [Falco](https://falco.org/)
- [Velociraptor](https://docs.velociraptor.app/)
