---
title: "Tercera Parte Dependencia de la debida diligencia - Código y Prebuild"
linkTitle: "Tercera Parte Dependencia de la debida diligencia"
weight: 7
layout: docs
description: >
 Tercera Parte Dependencia de la debida diligencia para el código y las actividades de preparación

---

### Tercera Parte Dependencia de la debida diligencia - Fase 1: Código y Prebuild

**Objetivo:** Reducir los riesgos de la cadena de suministro de software evaluando las dependencias comerciales y de código abierto antes de incorporarse a los productos.

Artículo 13(5) requiere que los fabricantes ejerzan la debida diligencia al integrar componentes de terceros, incluido el software libre y de código abierto, para asegurar que esos componentes no comprometan la ciberseguridad del producto.

Para los equipos de DevOps, esto significa establecer prácticas de gobernanza de dependencia que evalúen vulnerabilidades conocidas, mantenimiento de proyectos, prácticas de seguridad y procedencia de dependencia antes de añadir nuevas bibliotecas, marcos o paquetes.

Los inventarios de dependencia deben mantenerse a lo largo del desarrollo y deben proporcionar la base para generar un proyecto de ley de materiales de software legible por máquina (SBOM) durante el proceso de construcción. El escaneo automatizado puede identificar vulnerabilidades conocidas, mientras que las evaluaciones de seguridad del proyecto pueden ayudar a los equipos a entender los riesgos asociados con componentes de código abierto.

#### Requisitos de CRA y Herramienta de Open-Source

| Referencia CRA | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| Artículo 13(5) | Derechos de dependencia de terceros | Evaluar los riesgos de seguridad asociados con dependencias de código abierto y comerciales antes de la adopción. | [OpenSSF Scorecard](https://securityscorecards.dev/), [OSV-Scanner](https://github.com/google/osv-scanner) |
| Artículo 13(5) | Evaluación de la seguridad del proyecto de código abierto | Examinar el mantenimiento de proyectos, las políticas de seguridad, el historial de vulnerabilidad y las prácticas de desarrollo. | [OpenSSF Scorecard](https://securityscorecards.dev/) |
| Anexo I, Parte II(1) | Identificación e inventario de la dependencia | Realizar un seguimiento de las dependencias directas y transitivas y preparar información sobre componentes para la generación de SBOM. | [Syft](https://github.com/anchore/syft), [CycloneDX](https://cyclonedx.org/) |
| Anexo I, Parte II(1)–(2) | Identificación de vulnerabilidad conocida | Identificar vulnerabilidades conocidas en las dependencias e iniciar la rehabilitación basada en el riesgo. | [OSV-Scanner](https://github.com/google/osv-scanner), [OWASP Dependency-Check](https://owasp.org/www-project-dependency-check/) |
| Artículo 13(5)–(6) | Respuesta a la vulnerabilidad de la dependencia | Establecer procesos de revisión, actualización, sustitución y presentación de informes sobre vulnerabilidades en componentes de terceros. | [Renovar](https://github.com/renovatebot/renovate), [OSV-Scanner](https://github.com/google/osv-scanner) |

#### Pruebas de cumplimiento esperadas

- Inventarios de dependencia aprobados.
- Evaluaciones de seguridad de los componentes de terceros.
- Evaluaciones de riesgo de proyecto de código abierto.
- Resultados de análisis de vulnerabilidad de dependencia.
- Registros de actualización y remediación de dependencia.
- Decisiones documentadas de selección de componentes y excepción.
