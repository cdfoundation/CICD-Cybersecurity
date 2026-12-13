---
title: "SBOM Genearation and Management - Build and Deploy"
linkTitle: "SBOM Genearation and Management"
weight: 10
layout: docs
description: >
 SBOM Genearation and Management for Build and Deploy Activities.

---

### SBOM Genearation and Management - Fase 2: Build and Deploy


**Objetivo:** Establezca la transparencia del componente de software generando, validando y manteniendo facturas de materiales de software legibles por máquina.

El CRA requiere que los fabricantes identifiquen y documenten vulnerabilidades y componentes contenidos en sus productos, incluso mediante la creación de un proyecto de ley de software de materiales (SBOM) en un formato comúnmente utilizado, legible por máquina que cubre al menos las dependencias de nivel superior del producto.

Para los equipos de DevOps, la generación de SBOM debe integrarse en procesos de construcción automatizados. Los SBOM deben identificar componentes y dependencias de software asociados con cada lanzamiento y proporcionar una base para la evaluación de la vulnerabilidad, el seguimiento de la dependencia y futuras actualizaciones de seguridad.

Las organizaciones deben mantener SBOMs específicos para versiones y asociarlas con los correspondientes artefactos de construcción, identificadores de liberación y versiones de productos. Mientras que el CRA establece requisitos mínimos de SBOM, incluidas las dependencias transitivas y las asociaciones de mantenimiento del despliegue pueden mejorar el análisis de impacto de vulnerabilidad y la eficiencia de la remediación.

Los SBOM deben almacenarse de forma segura, mantenerse según proceda durante todo el período de apoyo a los productos y ponerse a disposición de las autoridades competentes cuando sea necesario legalmente.

#### Requisitos de CRA y Herramienta de Open-Source

| Referencia CRA | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| Anexo I, Parte II(1) | Generación de SBOM | Genera automáticamente SBOMs legibles por máquina que cubren por lo menos dependencias de software de alto nivel. | [Syft](https://github.com/anchore/syft), [CycloneDX](https://cyclonedx.org/), [SPDX](https://spdx.dev/) |
| Anexo I, Parte II(1) | Identificación del componente de software | Identificar y documentar componentes de software, versiones y relaciones de dependencia asociadas con cada lanzamiento de producto. | [Syft](https://github.com/anchore/syft), [OWASP Dependency-Track](https://dependencytrack.org/) |
| Anexo I, Parte II(1)–(2) | Análisis de la vulnerabilidad basado en SBOM | Correlacione componentes SBOM con vulnerabilidades conocidas e inicie flujos de trabajo de rehabilitación. | [OWASP Dependency-Track](https://dependencytrack.org/), [OSV-Scanner](https://github.com/google/osv-scanner), [Grype](https://github.com/anchore/grype) |
| Artículo 13(5), Anexo I, Parte II(1) | Trazabilidad de la dependencia de terceros | Seguimiento de las dependencias de terceros e información de componentes asociados con versiones específicas de productos. | [CycloneDX](https://cyclonedx.org/), [Syft](https://github.com/anchore/syft) |
| Artículo 31, Anexo VII(2)(b), (8) | Retención y documentación de SBOM | Mantener registros SBOM como parte de la documentación técnica del producto y apoyar el acceso legalmente requerido por las autoridades de vigilancia del mercado. | [OWASP Dependency-Track](https://dependencytrack.org/), [CycloneDX](https://cyclonedx.org/), [SPDX](https://spdx.dev/) |

#### Pruebas de cumplimiento esperadas

- SBOMs legibles a máquina asociados con versiones de productos.
- Componente de software e inventarios de dependencia.
- Registros de generación y validación de SBOM.
- Informes de evaluación de la vulnerabilidad de componentes.
- Versión de producto y registros de trazabilidad SBOM.
- Procedimientos de retención y acceso documentados de la SBOM.
- Registros de identificación de componentes de terceros.
