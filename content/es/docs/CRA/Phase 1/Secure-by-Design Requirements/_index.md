---
title: "Requisitos de seguridad por diseño - Código y Prebuild"
linkTitle: "Requisitos de seguridad por diseño"
weight: 6
layout: docs
description: >
 Requisitos para el código y las actividades de preparación

---

### Requisitos de seguridad por diseño - Fase 1: Código y Prebuild

**Objetivo:** Integrar los requisitos de seguridad directamente en la arquitectura de software, las prácticas de codificación y la gestión de configuración.

El CRA establece requisitos esenciales de ciberseguridad diseñados para reducir vulnerabilidades y garantizar que los productos proporcionen un nivel adecuado de seguridad, como configuraciones por defecto seguras, protección contra el acceso no autorizado, confidencialidad e integridad de datos, minimización de superficies de ataque y mecanismos para abordar vulnerabilidades mediante actualizaciones de seguridad.

Durante el Código y Prebuild, los equipos de desarrollo deben definir los requisitos de seguridad antes de la aplicación e incorporar controles de seguridad automatizados en los flujos de trabajo de los desarrolladores. Prácticas de codificación seguras, pruebas de seguridad de aplicaciones estáticas (SAST), detección secreta y validación de políticas ayudan a identificar posibles debilidades antes de que el software se comprometa o promueve en el oleoducto de construcción.

#### Requisitos de CRA y Herramienta de Open-Source

| Referencia CRA | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| Anexo I, Parte I(1) | Desarrollo seguro por diseño | Incorporar los requisitos de seguridad en la arquitectura de aplicaciones, las normas de codificación y los flujos de trabajo de desarrollo. | [Semgrep](https://semgrep.dev/), [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/) |
| Anexo I, Parte I(2)(b) | Configuraciones predeterminadas seguras | Establecer bases de referencia seguras de configuración y validar las políticas de configuración antes de su publicación. | [Agente de política abierta](https://www.openpolicyagent.org/), [Checkov](https://www.checkov.io/) |
| Anexo I, Parte I(2)(d)–(f) | Control de acceso y protección de datos | Definir los requisitos de autenticación, autorización, cifrado, confidencialidad e integridad de los datos. | [Semgrep](https://semgrep.dev/), [Gitleaks](https://github.com/gitleaks/gitleaks) |
| Anexo I, Parte I(2)(g) | Reducción al mínimo de datos | Identificar la recopilación y definir controles innecesarios para limitar el procesamiento de datos. | [Semgrep](https://semgrep.dev/), [Agente de política abierta](https://www.openpolicyagent.org/) |
| Anexo I, Parte I(2)(j)–(k) | Reducción de la superficie de ataque y explotación de la mitigación | Identificar servicios innecesarios, interfaces expuestas y posibles rutas de explotación. | [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/), [Semgrep](https://semgrep.dev/) |
| Anexo I, Parte I(2)(c) | Preparación para la actualización de la seguridad | Diseñar componentes y configuraciones de software para apoyar la rehabilitación y actualizaciones de vulnerabilidad seguras. | [Agente de política abierta](https://www.openpolicyagent.org/), [Renovar](https://github.com/renovatebot/renovate) |

#### Pruebas de cumplimiento esperadas

- Garantizar normas de codificación y políticas de desarrollo.
- Documentación de la arquitectura de seguridad de aplicaciones.
- Análisis estadístico y secretos escaneando resultados.
- Definiciones de políticas de configuración y resultados de validación.
- Registros de revisión de código centrados en la seguridad.
- Requisitos de diseño de actualización de seguridad documentados.
