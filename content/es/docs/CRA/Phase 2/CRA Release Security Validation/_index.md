---
title: "Validación de seguridad de lanzamiento - Construir y Despliegar"
linkTitle: "Validación de seguridad de liberación"
weight: 10
layout: docs
description: >
 Validación de seguridad para actividades de construcción y despliegue

---

### CRA Release Security Validation - Fase 2: Build and Deploy


**Objetivo:** Verifique que los lanzamientos de software satisfacen los requisitos de ciberseguridad aplicables y que las vulnerabilidades explotables conocidas se abordan antes de la liberación.

La CRA requiere que los fabricantes velen por que los productos con elementos digitales cumplan los requisitos esenciales de seguridad cibernética adecuados a su propósito previsto y a la evaluación documentada del riesgo de ciberseguridad. Estos requisitos incluyen poner a disposición productos sin vulnerabilidades explotables conocidas, proporcionando configuraciones por defecto seguras, protegiendo contra el acceso no autorizado y manteniendo la integridad y disponibilidad de los productos.

Durante Build and Deploy, los equipos DevOps deben integrar pruebas de seguridad automatizadas y análisis de vulnerabilidad en los pipelines CI/CD. Liberar puertas de seguridad debe evaluar vulnerabilidades identificadas, validar configuraciones de seguridad, y verificar que el software cumple con los requisitos de seguridad establecidos antes de que los artefactos sean promovidos a entornos de producción o distribución.

La validación de la seguridad debe incluir decisiones documentadas sobre vulnerabilidades identificadas, resultados de la rehabilitación y cualquier riesgo que requiera una evaluación adicional.

#### Requisitos de CRA y Herramienta de Open-Source

| Referencia CRA | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| Anexo I, Parte I(2)(a) | Controles de vulnerabilidad explotables conocidos | Dependencias de la liberación del escáner y artefactos de software para vulnerabilidades conocidas; evaluar la explotación y resolver riesgos identificados antes de la liberación. | [Trivy](https://trivy.dev/), [Grype](https://github.com/anchore/grype), [OSV-Scanner](https://github.com/google/osv-scanner) |
| Anexo I, Parte II(3) | Pruebas de seguridad y validación | Ejecute pruebas de seguridad automatizadas, escaneos de vulnerabilidad y exámenes de seguridad como parte de los oleoductos de construcción. | [OWASP ZAP](https://www.zaproxy.org/), [Trivy](https://trivy.dev/), [Semgrep](https://semgrep.dev/) |
| Anexo I, Parte I(2)(b), (d)–(g) | Configuración segura y protección de datos | Validar los controles de predeterminación seguros, autenticación, autorización, confidencialidad, integridad y minimización de datos. | [Kyverno](https://kyverno.io/), [Agente de política abierta](https://www.openpolicyagent.org/), [OWASP ZAP](https://www.zaproxy.org/) |
| Anexo I, Parte I(2)(h)–(l) | Seguridad del producto y resiliencia | Disponibilidad de pruebas, reducción de superficies de ataque, mitigación de explotación y otros requisitos de seguridad aplicables. | [OWASP ZAP](https://www.zaproxy.org/), [Trivy](https://trivy.dev/), [Checkov](https://www.checkov.io/) |
| Artículo 13(2)–(4) | Aprobación de la liberación basada en el riesgo | Evaluar las conclusiones de seguridad en relación con la evaluación documentada del riesgo de productos y las decisiones de liberación récord. | [DefectoDojo](https://defectdojo.com/), [Agente de política abierta](https://www.openpolicyagent.org/) |

#### Pruebas de cumplimiento esperadas

- Informes de análisis de vulnerabilidad del software.
- Resultados de pruebas de seguridad de aplicaciones estáticas y dinámicas.
- Resultados de validación de la configuración de seguridad.
- Registros de remediación de vulnerabilidad identificados.
- Liberar las decisiones de aprobación de seguridad.
- Se documentaron excepciones de seguridad y se apoyaron evaluaciones de riesgos.
- Registros de ejecución de las puertas de seguridad CI/CD.
