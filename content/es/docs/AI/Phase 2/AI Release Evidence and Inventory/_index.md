---
title: "Evidencia de liberación de AI e inventario"
linkTitle: "Evidencia de liberación de AI e inventario"
description: "Mantener inventarios rastreables de modelos de IA, impulsos, dependencias, configuraciones, evaluaciones de seguridad y pruebas de despliegue."
weight: 500
type: docs
---



## Evidencia e inventario de la IA - Fase 2: Construir y Despliegar

Los lanzamientos de software habilitados para IA pueden incluir más que el código fuente tradicional, las bibliotecas y las imágenes de contenedores.

Las aplicaciones pueden depender de modelos de IA, impulsos, configuraciones de agentes, componentes de recuperación, servicios externos y conjuntos de datos de apoyo que influyen en su comportamiento.

Sin un inventario preciso de estos componentes, las organizaciones pueden luchar por determinar qué activos de IA se despliegan, determinar qué sistemas se ven afectados por las conclusiones de seguridad o reproducir la configuración de una versión anterior.

Durante Build and Deploy, las organizaciones deben crear y conservar inventarios y pruebas de seguridad que asocian componentes de IA con sus lanzamientos de aplicaciones y registros de despliegue.

Esta actividad se centra en establecer trazabilidad en toda la cadena de suministro de programas informáticos de inteligencia artificial y garantizar que se disponga de pruebas de seguridad después del despliegue.

### Evidencia de liberación de AI e inventario

**Objetivo:** Mantener registros precisos y rastreables de modelos de IA, impulsos, configuraciones de agentes, dependencias de software, evaluaciones de seguridad y artefactos de despliegue asociados a cada lanzamiento de software.

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) establece prácticas para preservar la integridad del software, rastrear los componentes del software y generar pruebas asociadas con el desarrollo seguro.

El [NIST AI SSDF Profile (SP 800-218A)](https://csrc.nist.gov/pubs/sp/800/218/a/final) amplía la orientación para el desarrollo segura para abordar las consideraciones relativas al desarrollo de modelos de IA y al ciclo de vida.

Para los equipos de DevOps, los inventarios de liberación deben extenderse más allá de los tradicionales proyectos de software de materiales (SBOMs) incluir activos de inteligencia artificial pertinentes y sus relaciones con las aplicaciones desplegadas.

Un SBOM identifica componentes de software y dependencias, pero no puede capturar completamente modelos, conjuntos de datos, impulsos y configuraciones de agentes. Por lo tanto, pueden ser necesarios inventarios o metadatos adicionales específicos de IA.

Las pruebas de liberación resultantes deberían permitir a los equipos determinar qué se construyó, qué se probó, qué se aprobó y qué se desplegó.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST SSDF PS.3 | Inventario del componente de software | Generar SBOMs identificando paquetes de aplicaciones, bibliotecas, contenedores y dependencias de software de apoyo. | [Syft](https://github.com/anchore/syft), [CycloneDX](https://cyclonedx.org/) |
| NIST SP 800-218A; NIST SSDF PS.3 | Inventario modelo AI | Grabar identificadores de modelos, versiones, fuentes aprobadas, hashes de artefactos y relaciones a las versiones de aplicaciones. | [DVC](https://dvc.org/), [MLflow](https://github.com/mlflow/mlflow) |
| NIST SSDF PS.1, PS.3 | Seguimiento de configuración de prompt y agente | Versiones rápidas aprobadas asociadas, instrucciones de agente, definiciones de herramientas y revisiones de configuración con versiones. | [Git](https://git-scm.com/), [DVC](https://dvc.org/) |
| NIST SSDF PS.3 | Relaciones con la dependencia de AI | Document relations among AI models, application components, software packages, and supporting artifacts. | [CycloneDX](https://cyclonedx.org/), [GUAC](https://guac.sh/) |
| NIST SSDF PS.2 | Pruebas de integridad de artefactos | Registro de resultados de verificación criptográfica y firmas para artefactos de liberación aprobados. | [Sigstore Cosign](https://github.com/sigstore/cosign), [Firma del modelo OpenSSF](https://openssf.org/projects/model-signing/) |
| NIST SSDF PS.2, PS.3 | Probación de construcción | Generar certificados identificando procesos de construcción confiables, revisiones de fuentes y artefactos de liberación resultantes. | [SLSA](https://slsa.dev/), [en](https://in-toto.io/) |
| NIST SSDF PW.8 | Pruebas de evaluación de la seguridad | Preserve test cases, AI security evaluation results, identified risks, and release acceptance decisions. | [Promptfoo](https://github.com/promptfoo/promptfoo), [Inspección AI](https://github.com/UKGovernmentBEIS/inspect_ai) |
| NIST SSDF PO.3, PS.3 | Demostraciones de despliegue | Grabar versiones de aplicaciones aprobadas, configuraciones de despliegue, identificadores de liberación y entornos de destino. | [Argo CD](https://argo-cd.readthedocs.io/), [Flux](https://fluxcd.io/) |
| NIST SSDF RV.1, RV.2 | Trazabilidad de la vulnerabilidad | Associate identified vulnerabilities and remediation records with relevant software components and releases. | [OSV](https://osv.dev/), [GUAC](https://guac.sh/), [Ortelius](https://ortelius.io)|

*Los inventarios de lanzamiento pueden requerir múltiples formatos e instrumentos complementarios. Los SBOM, los metadatos modelo, las certificaciones de procedencia, los resultados de la evaluación de la seguridad y los registros de despliegue sirven diferentes propósitos y deben vincularse usando identificadores estables donde sea práctico.*

#### Pruebas de seguridad esperadas

- Facturas de software de materiales para los artefactos de software aplicables.
- Inventarios de modelos AI identificando nombres de modelos, versiones y fuentes.
- Registros modelo de verificación de la integridad.
- Aprobados versiones de configuración rápida y de agente.
- Registros de dependencia y relación de componentes de la IA.
- Construir certificados de procedencia y artefacto.
- Pruebas de seguridad de inteligencia artificial e informes de evaluación.
- Registros de digitalización y remediación de vulnerabilidad.
- Liberar las aprobaciones y las decisiones de autorización.
- Registros de despliegue que identifican entornos de destino y versiones de aplicaciones.
- Enlaces rastreables entre artefactos AI, lanzamientos de aplicaciones y sistemas desplegados.
- Retained security evidence supporting investigation, audits, and vulnerability management.

Estos artefactos proporcionan un registro de los componentes de software y IA incluidos en cada lanzamiento y los controles de seguridad aplicados antes del despliegue.

Los inventarios de liberación deben permanecer disponibles después del despliegue, de manera que las vulnerabilidades recién descubiertas pueden estar correlacionadas con componentes de software afectados, modelos de IA, aplicaciones y entornos.

Esta información proporciona las bases para la gestión continua de la vulnerabilidad, la identificación de los sistemas afectados y la respuesta a incidentes durante la fase 3: Despliegue de puestos.

## Recursos adicionales

- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [CycloneDX](https://cyclonedx.org/)
- [SLSA](https://slsa.dev/)
- [Sigstore](https://www.sigstore.dev/)
- [GUAC](https://guac.sh/)
- [Firma del modelo OpenSSF](https://openssf.org/projects/model-signing/)
