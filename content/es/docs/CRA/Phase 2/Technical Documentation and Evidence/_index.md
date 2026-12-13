---
title: "Documenatación técnica y evidencia - Construir y Deplorar"
linkTitle: "Documenatación técnica y pruebas"
weight: 10
layout: docs
description: >
 Documenatación técnica y pruebas para la construcción y el despliegue de actividades.

---

### Documenatación técnica y pruebas - Fase 2: Construir y Despliegar

**Objetivo:** Mantener los registros técnicos y apoyar las pruebas de seguridad necesarias para demostrar la conformidad con los requisitos aplicables de la CRA.

La CRA requiere que los fabricantes preparen documentación técnica antes de colocar productos cubiertos con elementos digitales en el mercado de la UE. Esta documentación debe demostrar cómo el producto y sus procesos de manipulación de vulnerabilidad asociados satisfacen los requisitos esenciales de ciberseguridad.

Article 31 and Annex VII establish requirements for technical documentation, including product descriptions, software architecture, cibersecurity risk assessments, vulnerability handling procedures, security testing results, and relevant conformity information.

Durante Build and Deploy, los pipelines CI/CD pueden automatizar la recopilación de pruebas generadas a lo largo de los procesos de desarrollo y liberación. Los resultados del análisis de seguridad, las SBOM, la construcción de certificados, los informes de prueba y los metadatos de liberación pueden estar asociados a versiones específicas de productos para establecer un registro auditable de las actividades de seguridad.

Esta evidencia apoya las obligaciones de evaluación de la conformidad del fabricante, pero la generación automatizada de pruebas no establece de forma independiente la conformidad del CRA. Los fabricantes deben completar los procedimientos de evaluación aplicables, preparar la declaración de conformidad de la UE, y fijar la marca CE cuando sea necesario.

#### Requisitos de CRA y Herramienta de Open-Source

| Referencia CRA | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| Artículo 13(12), Artículo 31 | Preparación de documentación técnica | Conjunto de registros técnicos que demuestren el cumplimiento de los requisitos de manejo de productos y vulnerabilidad aplicables antes de la colocación del mercado. | [CycloneDX](https://cyclonedx.org/), [Syft](https://github.com/anchore/syft), [Tekton Chains](https://tekton.dev/docs/chains/) |
| Anexo VII(1)–(2) | Documentación de producto y lanzamiento | Mantener descripciones de productos, versiones de software, información de arquitectura y procedimientos de manejo de vulnerabilidad. | [CycloneDX](https://cyclonedx.org/), [SPDX](https://spdx.dev/) |
| Anexo VII(3)–(4) | Riesgo de ciberseguridad y documentación de los períodos de apoyo | Enlace documentó evaluaciones de los riesgos de ciberseguridad y decisiones de los períodos de apoyo a las liberaciones de productos. | [DefectoDojo](https://defectdojo.com/), [Agente de política abierta](https://www.openpolicyagent.org/) |
| Anexo VII(6) | Pruebas de seguridad | Preserve results of security testing and conformity verification activities for each applicable product release. | [OWASP ZAP](https://www.zaproxy.org/), [Trivy](https://trivy.dev/), [Tekton Chains](https://tekton.dev/docs/chains/) |
| Anexo VII(2)(b), (8) | SBOM y vulnerabilidad en el manejo de pruebas | Mantener los SBOM, los procedimientos de divulgación de la vulnerabilidad, los contactos de seguridad y la documentación de los mecanismos de actualización seguros. | [OWASP Dependency-Track](https://dependencytrack.org/), [CycloneDX](https://cyclonedx.org/) |
| Artículo 13(12)–(13), Artículo 31 | Mantenimiento y retención de la documentación | Mantener la documentación técnica y la declaración de conformidad de la UE para el período de retención legalmente requerido, actualizando la documentación según proceda. | [Puerto](https://goharbor.io/), [en](https://in-toto.io/) |
| Artículos 28 a 30, artículo 32 | Pruebas de evaluación de la conformidad | Organizar pruebas de liberación y documentos técnicos de apoyo para los procesos de evaluación de conformidad, declaración y marcación CE aplicables. | [SLSA](https://slsa.dev/), [Tekton Chains](https://tekton.dev/docs/chains/), [Sigstore Cosign](https://github.com/sigstore/cosign) |

#### Pruebas de cumplimiento esperadas

- Documentación técnica del producto y descripciones de la arquitectura.
- SBOMs e inventarios de software específicos de la versión.
- Documentación de evaluación del riesgo de ciberseguridad.
- Pruebas de seguridad e informes de análisis de vulnerabilidad.
- Integridad de artefactos y construcción de registros de procedencia.
- Manejo de vulnerabilidad y procedimientos de actualización seguros.
- Registros de normas y especificaciones de ciberseguridad aplicadas.
- Declaración de conformidad de la UE y registros de evaluación de la conformidad aplicables.
- Políticas de mantenimiento y retención de la documentación.

---

### Resumen de las pruebas de cumplimiento

Las actividades de construcción y despliegue deben establecer un registro verificable que demuestre que se evaluaron los requisitos de seguridad cibernética y se aplicaron controles de seguridad adecuados antes de que se distribuyera o colocara un producto en el mercado.

Las organizaciones deben integrar la generación de pruebas en sus pipelines CI/CD donde sea práctico, vinculando los resultados de validación de la seguridad, SBOMs, artefactos firmados y documentación técnica a versiones y versiones específicas de productos.

Estos registros deben apoyar la gestión de la vulnerabilidad durante todo el período de apoyo a los productos, permitir la investigación de las cuestiones de seguridad recién descubiertas y proporcionar documentación rastreable para los requisitos de evaluación de la conformidad del CRA aplicables.

### Referencias

- [Ley de Resiliencia Cibernética de la UE - Reglamento (EU) 2024/2847](https://eur-lex.europa.eu/eli/reg/2024/2847/oj/eng)
- [European Commission — Cyber Resilience Act Summary](https://digital-strategy.ec.europa.eu/en/policies/cra-summary)
- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [Integridad de cadena de suministro de OpenSSF](https://openssf.org/)

**Nota de aplicación:** El CRA establece obligaciones legales para los fabricantes y otros operadores económicos cubiertos. Los instrumentos propuestos representan posibles implementaciones técnicas y mecanismos de generación de evidencias, no son ordenados individualmente por el CRA, y su uso por sí solo no establece la conformidad regulatoria.
