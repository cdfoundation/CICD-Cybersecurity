---
title: "Identificación de productos afectados - Despliegue de puestos"
linkTitle: "Identificación del producto afectado"
weight: 10
layout: docs
description: >
 Identificación de productos afectados para actividades de despliegue de puestos.

---

### Identificación del producto afectado - Fase 3: Despliegue del puesto

**Objetivo:** Identificar qué productos liberados, versiones de software y despliegues operativos se ven afectados cuando se revelan nuevas vulnerabilidades.

El CRA requiere que los fabricantes identifiquen y documenten vulnerabilidades y componentes contenidos en sus productos y evalúen vulnerabilidades según los riesgos que plantean. La manipulación eficaz de la vulnerabilidad depende de la comprensión de qué productos contienen componentes afectados y si esos componentes introducen riesgos de seguridad explotables.

Para los equipos de DevOps, esto requiere establecer trazabilidad entre componentes de software, SBOMs, versiones de productos, artefactos de lanzamiento, y los entornos donde se implementa el software.

Un SBOM identifica los componentes contenidos en un producto o liberación de software, pero un SBOM por sí solo no identifica necesariamente dónde está funcionando el software afectado. Los inventarios de componentes correlativos con metadatos de liberación y despliegue proporcionan mayor visibilidad al impacto operacional de vulnerabilidades recién reveladas.

Este proceso, denominado comúnmente como análisis de impacto de vulnerabilidad o evaluación de blast-radius, ayuda a las organizaciones a distinguir vulnerabilidades que afectan a productos desplegados activamente de vulnerabilidades asociadas con liberaciones obsoletas o no utilizadas.

Cuando se dispone de información sobre el despliegue, los equipos pueden asociar los productos afectados con entornos específicos, puntos finales, aplicaciones y propietarios responsables, lo que permite una investigación más rápida, una rehabilitación dirigida y una mejor comunicación con los usuarios afectados.

Si bien el CRA no encomienda explícitamente la asignación a nivel de los puntos finales, esta capacidad puede fortalecer la gestión de la vulnerabilidad y proporcionar pruebas justificativas de la evaluación de riesgos específica para cada producto.

#### Requisitos de CRA y Herramienta de Open-Source

| Referencia CRA | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| Anexo I, Parte II(1) | Identificación de los componentes afectados | Correlato revela vulnerabilidades con componentes SBOM, versiones de software y productos compatibles. | [OWASP Dependency-Track](https://dependencytrack.org/), [OSV.dev](https://osv.dev/), [Ortelius](https://ortelius.io/) |
| Artículo 13(8), Anexo I, Parte II(2) | Evaluación del impacto en la vulnerabilidad de los productos | Determinar qué versiones de productos son afectadas y evaluar los riesgos asociados con vulnerabilidades identificadas. | [Ortelius](https://ortelius.io/), [DefectoDojo](https://defectdojo.com/), [OWASP Dependency-Track](https://dependencytrack.org/) |
| Anexo I, Parte II(1)–(2) | Trazabilidad de liberación y despliegue | Componentes de software asociados y SBOMs con artefactos de lanzamiento y registros de despliegue disponibles. | [Ortelius](https://ortelius.io/), [Argo CD](https://argo-cd.readthedocs.io/), [Flux](https://fluxcd.io/) |
| Anexo I, Parte II(2) | Vulnerability blast-radius assessment | Identificar las versiones de productos afectados y, en su caso, las aplicaciones desplegadas, los entornos y los puntos finales. | [Ortelius](https://ortelius.io/), [OWASP Dependency-Track](https://dependencytrack.org/) |
| Anexo I, Parte II(2), (4) | Remediation ownership and affected-product communication | Identificar a los equipos responsables y mantener registros de los productos afectados para las asesorías de rehabilitación y seguridad. | [Ortelius](https://ortelius.io/), [DefectoDojo](https://defectdojo.com/) |
| Anexo I, Parte II(1)–(2) | Estatus de vulnerabilidad y documentación de explotación | Document product-specific vulnerability assessments, including whether vulnerabilities are affected, not affected, fixed, or under investigation. | [OpenVEX](https://github.com/openvex), [CycloneDX](https://cyclonedx.org/), [Ortelius](https://ortelius.io/) |

#### Pruebas de cumplimiento esperadas

- Cartografías de vulnerabilidad de componentes a productos.
- Inventarios de versión de producto y lanzamiento.
- SBOM-to-release associations.
- Registros de inventarios disponibles de despliegue y punto final.
- Evaluaciones de los efectos de los productos afectados y la vulnerabilidad.
- Declaraciones sobre el estado de vulnerabilidad específicas del producto.
- Assigned remediation ownership and tracking records.
- Decisiones documentadas sobre exposición y explotación de productos.
