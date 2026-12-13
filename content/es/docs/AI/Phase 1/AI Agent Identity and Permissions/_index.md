---
title: "Identidad y permisos del agente AI"
linkTitle: "Identidad y permisos del agente AI"
description: "Garantizar agentes autónomos de desarrollo de IA a través de la gestión de identidad, el acceso a los mínimos privilegios, la protección creíble y los controles de autorización."
weight: 200
type: docs
---

## Identidad y permisos del agente AI - Fase 1: Código y Prebuild

Los agentes de inteligencia artificial se utilizan cada vez más para generar código, modificar repositorios, actualizar dependencias, ejecutar comandos y automatizar actividades de desarrollo de software. A diferencia de los asistentes tradicionales de codificación, los agentes autónomos pueden realizar acciones directamente dentro de entornos de desarrollo e interactuar con herramientas y servicios externos.

Estas capacidades introducen riesgos de seguridad cuando los agentes reciben permisos excesivos, acceso sin restricciones a las herramientas o credenciales que proporcionan acceso a recursos sensibles.

Durante el Código y Prebuild, las organizaciones deben establecer requisitos de identidad, autenticación, autorización y control de acceso para los agentes de IA antes de integrarse en los flujos de trabajo de desarrollo.

Esta fase se centra en la prevención de la actividad de agentes no autorizados, la protección de las credenciales y la garantía de que los agentes de inteligencia artificial funcionen dentro de límites de seguridad definidos explícitamente.

Mapa de actividades NIST Secure Software Development Framework (SSDF) prácticas y orientación de seguridad de OWASP AI para prácticas de CI/CD viables y herramientas de código abierto sugeridas. Los instrumentos son ilustrativos y no son encomendados por estos marcos.

### Identidad y permisos del agente AI

**Objetivo:** Velar por que los agentes autónomos de la AI actúen con identidades verificadas, permisos de menos privilegios, acceso controlado a los recursos de desarrollo y autorización adecuada para la adopción de medidas que tengan en cuenta la seguridad.

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) hace hincapié en la protección de los entornos de desarrollo, la seguridad de los procesos de desarrollo de programas y la prevención de cambios no autorizados en los artefactos de software.

El [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) identifica agencia excesiva como un riesgo cuando los sistemas de IA reciben funcionalidad, permisos o autonomía innecesarias.

Para los equipos de DevOps, el acceso de los agentes de IA debe tratarse de forma similar a otras identidades automatizadas de servicio. Los agentes deben utilizar identidades específicas cuando estén respaldadas, recibir sólo los permisos necesarios para sus tareas asignadas y operar dentro de entornos de ejecución controlados.

Las instrucciones generadas por los agentes nunca deben sustituir las decisiones independientes de control de acceso. Las permisos deben ser aplicadas por plataformas de repositorio, servicios de identidad, entornos de ejecución y otros sistemas de confianza.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST SSDF PO.2, PO.5 | Gestión de la identidad del agente | Asignar identidades controladas a los agentes de desarrollo y establecer requisitos de autenticación para acceder a los repositorios, herramientas y servicios. | [Keycloak](https://www.keycloak.org/), [SPIRE](https://spiffe.io/) |
| NIST SSDF PO.5; OWASP LLM06 | Acceso al menos-privilege | Restrict agent permissions to approved repositories, APIs, directorios, and development resources. | [Agente de política abierta](https://www.openpolicyagent.org/), [Casbin](https://casbin.org/) |
| NIST SSDF PO.5, PS.1 | Protección de secretos y secretos | Evitar que los agentes accedan a credenciales innecesarias y utilicen mecanismos de distribución secreta controlados. | [SOPS](https://github.com/getsops/sops), [Operador de Secretos Externos](https://external-secrets.io/) |
| OWASP LLM06 | Autorización de herramientas | Restringir qué herramientas, comandos y agentes de servicios externos pueden invocar; hacer cumplir la autorización independientemente de las instrucciones generadas por modelos. | [Agente de política abierta](https://www.openpolicyagent.org/), [Confeso](https://www.conftest.dev/) |
| NIST SSDF PO.5; OWASP LLM06 | Aislamiento a la ejecución del agente | Ejecutar agentes dentro de contenedores restringidos o entornos de desarrollo de sandbox. | [Podman](https://podman.io/), [gVisor](https://gvisor.dev/) |
| NIST SSDF PS.1, PS.2 | Autorización de cambio | Examinar y aprobar modificaciones de repositorios sensibles a la seguridad e impedir que los agentes evalúen los flujos de trabajo de desarrollo protegidos. | [Gitea](https://about.gitea.com/), [Agente de política abierta](https://www.openpolicyagent.org/) |
| NIST SSDF PO.3; OWASP LLM06 | Auditoría de actividad del agente | Actas de agente de grabación, ejecución de herramientas, eventos de autenticación y cambios en los artefactos de desarrollo. | [OpenTelemetry](https://opentelemetry.io/), [Falco](https://falco.org/) |

*Las referencias marco identifican las prácticas de seguridad pertinentes y las categorías de riesgo. Los controles específicos de acceso a los agentes son recomendaciones de aplicación en lugar de requisitos expresamente prescritos para los agentes por cada marco de referencia.*

#### Pruebas de seguridad esperadas

- Identidades de los agentes de IA documentadas y responsabilidades asignadas.
- Políticas de control de acceso definidas para repositorios, herramientas y servicios.
- Registros que demuestran los permisos de menos privilegio.
- Configuración de gestión y secretos de protección.
- Herramienta de agente aprobado y permisores de comando.
- Políticas de seguridad para entornos de ejecución de agentes.
- Registros de exámenes y aprobaciones necesarios para los cambios generados por los agentes.
- Registros de actividad del agente y registros de ejecución relevantes para la seguridad.
- Pruebas de la autenticación y la aplicación de políticas de autorización.

These artifacts provide evidence that autonomous AI agents are operating within controlled security boundaries and that development teams keep accountability for agent-initiated actions.

Los requisitos de seguridad de los agentes establecidos durante la Fase 1 deben validarse durante la Fase 2: Construir y Despliegar y supervisarse a lo largo de la Fase 3: Despliegue Postal.

## Recursos adicionales

- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/)
- [OWASP Agentic AI Security](https://genai.owasp.org/)
- [SPIFFE y SPIRE](https://spiffe.io/)
