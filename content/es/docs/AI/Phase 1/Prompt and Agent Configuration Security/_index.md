---
title: "Seguridad de configuración de Prompt y Agente"
linkTitle: "Seguridad de configuración de Prompt y Agente"
description: "Proteger los impulsos del sistema, las instrucciones de agente, las definiciones de herramientas y las configuraciones de aplicaciones AI mediante el control de versiones, las políticas de acceso y la revisión de seguridad."
weight: 500
type: docs
---

## Seguridad de la configuración del agente y de la impronta - Fase 1: Código y Prebuild

Las aplicaciones habilitadas para IA dependen de las instrucciones de sistema, instrucciones de agente, definiciones de herramientas y archivos de configuración para determinar cómo interactúan los modelos con usuarios, aplicaciones y servicios externos.

Estos artefactos pueden influir directamente en el comportamiento de la aplicación, el acceso a los datos, la ejecución de herramientas y los límites de seguridad.

A diferencia del código fuente tradicional, los avisos y las configuraciones de agentes pueden modificarse independientemente de los binarios de aplicaciones. Los cambios no autorizados o mal revisados pueden introducir riesgos de seguridad incluso cuando el código de aplicación subyacente permanece invariable.

Durante el Código y Prebuild, las organizaciones deben tratar los impulsos, instrucciones de agente y configuraciones sensibles a la seguridad como artefactos de desarrollo gestionados.

Esta fase se centra en la protección de las configuraciones de IA contra la modificación no autorizada, el establecimiento de procesos de examen seguros y la garantía de que las capacidades de los agentes permanezcan alineadas con las políticas de seguridad aprobadas.

Las siguientes actividades enumeran las orientaciones de seguridad del NIST y las categorías de riesgo de la OWASP AI a las prácticas de CI/CD viables y sugirieron herramientas de código abierto.

### Seguridad de configuración de Prompt y Agente

**Objetivo:** Asegurar que las instrucciones del sistema, las instrucciones de los agentes, las configuraciones de herramientas y los ajustes de aplicación AI estén controlados por versiones, revisados, protegidos contra cambios no autorizados, y alineados con los requisitos de seguridad establecidos.

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) establece prácticas para proteger los artefactos de software, controlar los cambios e integrar los requisitos de seguridad en los flujos de trabajo de desarrollo.

El [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) identifica la inyección rápida, las fugas rápidas del sistema y el organismo excesivo como preocupaciones de seguridad que afectan a las aplicaciones habilitadas para la inteligencia artificial.

En el caso de los equipos de DevOps, las configuraciones de los impulsos y los agentes deben gestionarse utilizando prácticas establecidas de control de fuentes y gestión del cambio.

Los cambios sensibles a la seguridad deben revisarse antes de la aceptación, y las políticas automatizadas deben impedir modificaciones no autorizadas a los permisos de los agentes, el acceso a los instrumentos y la configuración de ejecución.

Los impulsos del sistema no deben ser tratados como un límite de seguridad. La autorización debe ser aplicada por controles de aplicación confiables y de infraestructura independientemente de las instrucciones modelo.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST SSDF PS.1 | Control de versiones de prompt y configuración | Mantener las instrucciones de sistema aprobadas, instrucciones de agente y definiciones de herramientas en los repositorios de fuentes protegidas. | [Git](https://git-scm.com/), [Gitea](https://about.gitea.com/) |
| NIST SSDF PS.1, PS.2 | Integridad de configuración | Protege los archivos de configuración sensibles a la seguridad contra cambios no autorizados y verifica las versiones aprobadas antes del uso. | [Git](https://git-scm.com/), [Sigstore Cosign](https://github.com/sigstore/cosign) |
| NIST SSDF PW.7 | Examen de la seguridad de los cambios rápidos | Revisar modificaciones a las instrucciones de sistema, instrucciones de agente y configuraciones de herramientas antes de fusionar cambios. | [Gitea](https://about.gitea.com/), [Agente de política abierta](https://www.openpolicyagent.org/) |
| OWASP LLM01 | Reducción del riesgo de inyección | Identificar los caminos de entrada no confiables y probar si el contenido externo puede alterar las instrucciones del sistema o el comportamiento del agente. | [Promptfoo](https://github.com/promptfoo/promptfoo), [Garak](https://github.com/NVIDIA/garak) |
| OWASP LLM07 | Protección rápida de la información del sistema | Evitar que los secretos y las credenciales se incrusten en los avisos y evaluar la divulgación no deseada de instrucciones o información confidenciales. | [Gitleaks](https://github.com/gitleaks/gitleaks), [detect-secrets](https://github.com/Yelp/detect-secrets) |
| OWASP LLM06 | Seguridad de configuración de herramientas | Restringir herramientas, comandos, operaciones de API y permisos de agente mediante políticas de seguridad ejecutables. | [Agente de política abierta](https://www.openpolicyagent.org/), [Confeso](https://www.conftest.dev/) |
| NIST SSDF PO.5; OWASP LLM06 | Control de acceso de configuración | Limitar la modificación de permisos de agente, plantillas rápidas y definiciones de herramientas a identidades autorizadas. | [Keycloak](https://www.keycloak.org/), [Casbin](https://casbin.org/) |
| NIST SSDF PS.1; OWASP LLM01 | Validación de configuración | Validar configuraciones de agentes estructurados contra esquemas aprobados y requisitos de política de seguridad. | [JSON Schema](https://json-schema.org/), [Confeso](https://www.conftest.dev/) |
| NIST SSDF PO.3, PS.1 | Trazabilidad del cambio de configuración | Grabar cambios, aprobaciones y versiones de artefactos de configuración AI sensibles a la seguridad. | [Git](https://git-scm.com/), [Gitea](https://about.gitea.com/) |

*Los marcos de referencia proporcionan prácticas de seguridad de software pertinentes y categorías de riesgo de IA. Las recomendaciones de la aplicación traducen esas prácticas en controles CI/CD para los impulsos, instrucciones de los agentes y artefactos de configuración.*

#### Pruebas de seguridad esperadas

- Instrucciones del sistema controlado por la versión e instrucciones del agente.
- Definiciones de herramientas aprobadas y registros de configuración de agentes.
- Registros de revisión y aprobación de seguridad para los cambios de configuración.
- Políticas documentadas que restringen los permisos de los agentes y el acceso a las herramientas.
- Resultados de validación de configuración y ejecución de políticas.
- Los secretos escanean los resultados para los archivos de configuración y los avisos.
- Prompt resultados de las pruebas de inyección e identificó los hallazgos de seguridad.
- Registros de modificaciones de configuración no autorizadas o rechazadas.
- Versiones de configuración rastreables asociadas con cambios de aplicación.
- Procedimientos documentados para actualizar y restaurar las configuraciones aprobadas de IA.

Estos artefactos proporcionan evidencia de que las instrucciones y configuraciones de AI se gestionan a través de procesos de desarrollo controlados.

Los controles de configuración establecidos durante la Fase 1 deberían apoyar la verificación de las pruebas de seguridad y la liberación durante la Fase 2: Construir y Despliegar.

Después del despliegue, los cambios en las instrucciones, herramientas y permisos de IA deben seguir sujetos a los requisitos de autorización, supervisión y auditoría.

## Recursos adicionales

- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/)
- [OWASP Proyecto Generativo de Seguridad AI](https://genai.owasp.org/)
- [Agente de política abierta](https://www.openpolicyagent.org/)
- [Promptfoo](https://github.com/promptfoo/promptfoo)
