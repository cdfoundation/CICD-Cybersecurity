---
title: "Actualización de la rehabilitación y la seguridad - Despliegue de puestos"
linkTitle: "Actualización de la rehabilitación y la seguridad"
weight: 10
layout: docs
description: >
 Remediation and Security Update for Post Deployment Activities.

---

### Actualización de la rehabilitación y la seguridad - Fase 3: Despliegue de puestos

**Objetivo:** Abordar las vulnerabilidades identificadas sin demora y distribuir de forma segura las actualizaciones de seguridad adecuadas a los productos afectados.

El CRA requiere que los fabricantes aborden y remedian las vulnerabilidades en relación con los riesgos que plantean a sus productos. La rehabilitación puede implicar la actualización de las dependencias vulnerables, la modificación del código de aplicación, la aplicación de cambios de configuración, la sustitución de los componentes afectados o la aplicación de otras medidas de mitigación apropiadas.

Cuando sea técnicamente factible, las actualizaciones de seguridad deben ser proporcionadas separadamente de las actualizaciones de funcionalidad. El CRA también establece requisitos para distribuir de forma segura las actualizaciones de seguridad y ponerlas a disposición sin demora y, con sujeción a excepciones específicas, gratuitamente.

Para los equipos de DevOps, la remediación de la vulnerabilidad debe conectar el monitoreo de Post Deployment con el desarrollo y la construcción de flujos de trabajo. Cuando se identifica una vulnerabilidad, los equipos deben evaluar los arreglos disponibles, determinar la compatibilidad con los productos afectados, crear cambios de remediación y validar esos cambios mediante pruebas de construcción y seguridad automatizadas.

Los flujos de trabajo de rehabilitación deben apoyar las mejoras de dependencia, los cambios de aplicación, las pruebas de regresión, la aprobación de la liberación y el despliegue controlado de actualizaciones de seguridad.

Cuando proceda, las organizaciones deben mantener registros que demuestren que se elaboraron, probaron, pusieron en libertad y se comunicaron a los usuarios afectados. La verificación del despliegue ofrece garantías operacionales adicionales de que los programas informáticos actualizados han alcanzado los entornos previstos.

Automatizar estos flujos de trabajo puede reducir los retrasos de remediación manteniendo los exámenes de seguridad necesarios y los controles de autorización de liberación.

#### Requisitos de CRA y Herramienta de Open-Source

| Referencia CRA | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| Anexo I, Parte II(2) | Remediación de vulnerabilidad | Investigar las vulnerabilidades identificadas y aplicar medidas adecuadas o mitigadoras sin demora, sobre la base del riesgo de producto. | [Renovar](https://github.com/renovatebot/renovate), [DefectoDojo](https://defectdojo.com/), [Ortelius](https://ortelius.io/) |
| Artículo 13(6) | Coordinación de la rehabilitación de la vulnerabilidad de terceros | Coordinar vulnerabilidades de componentes identificadas y correcciones aplicables con mantenedores de corriente. | [GitHub Security Advisories](https://docs.github.com/en/code-security/security-advisories), [Renovar](https://github.com/renovatebot/renovate) |
| Anexo I, Parte II(2) | Actualizaciones de dependencia y aplicaciones | Actualizar las dependencias vulnerables o el código de aplicación y validar la remediación mediante construcciones y pruebas automatizadas. | [Renovar](https://github.com/renovatebot/renovate), [Trivy](https://trivy.dev/), [Grype](https://github.com/anchore/grype) |
| Anexo I, Parte II(2) | Separación de actualizaciones de seguridad y funcionalidad | Mantener flujos de trabajo capaces de ofrecer correcciones de seguridad independientemente de los cambios de funcionalidad no relacionados cuando sea técnicamente factible. | [Renovar](https://github.com/renovatebot/renovate), [Argo CD](https://argo-cd.readthedocs.io/), [Flux](https://fluxcd.io/) |
| Anexo I, Parte I(2)(c) | Capacidad de actualización de seguridad | Apoyar los mecanismos de productos para recibir y aplicar actualizaciones de seguridad apropiadas. | [Marco de actualización (TUF)](https://theupdateframework.io/), [Sigstore Cosign](https://github.com/sigstore/cosign) |
| Anexo I, Parte II(7) | Distribución de actualización segura | Verifique la autenticidad e integridad de las actualizaciones de seguridad antes de la entrega o instalación. | [Marco de actualización (TUF)](https://theupdateframework.io/), [Sigstore Cosign](https://github.com/sigstore/cosign), [Puerto](https://goharbor.io/) |
| Anexo I, Parte II(8) | Actualización oportuna de disponibilidad y asesoramiento de usuario | Distribuir las correcciones de seguridad disponibles sin demora, con sujeción a los requisitos de CRA, y comunicar las acciones pertinentes de los usuarios. | [Argo CD](https://argo-cd.readthedocs.io/), [Flux](https://fluxcd.io/), [GitHub Security Advisories](https://docs.github.com/en/code-security/security-advisories) |
| Artículo 13(8)–(9) | Mantenimiento de la seguridad durante períodos de apoyo | Mantener las capacidades de manejo de la vulnerabilidad y asegurar que las actualizaciones de seguridad permanezcan disponibles para el período aplicable. | [Puerto](https://goharbor.io/), [Ortelius](https://ortelius.io/) |
| Anexo I, Parte II(2)–(3) | Remediation validation | Reevaluar el estado de vulnerabilidad después de la remediación y verificar que el software actualizado aborda la cuestión de seguridad identificada. | [Trivy](https://trivy.dev/), [Grype](https://github.com/anchore/grype), [OWASP Dependency-Track](https://dependencytrack.org/) |

#### Pruebas de cumplimiento esperadas

- Vulnerability remediation records and assigned responsibilities.
- Actualización de dependencia y historial de modificación de aplicaciones.
- Actualización de seguridad resultados de construcción y prueba.
- Evaluaciones documentadas del riesgo de remediación.
- Registros de actualización y distribución de seguridad.
- Se firmaron datos de actualización y los resultados de verificación de integridad.
- Registros de notificación de usuario y asesoramiento en materia de seguridad.
- Versión de producto y registros de verificación del despliegue.
- Actualización de seguridad disponibilidad y registros de retención.
- Documented mitigation decisions for vulnerabilities that cannot be immediately patched.
