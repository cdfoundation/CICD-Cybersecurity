---
title: "Evaluación del riesgo de seguridad - Código y Prebuild"
linkTitle: "Evaluación del riesgo de seguridad"
weight: 5
layout: docs
description: >
 Evaluación del riesgo de seguridad para el código y las actividades de preparación

---

## CRA Security Risk Assessment - Phase 1: Code and Prebuild

Ley de Resiliencia Cibernética de la Unión Europea (CRA) establece requisitos de seguridad cibernética para los productos con elementos digitales durante su ciclo de vida. Durante el Código y Prebuild, las organizaciones deben incorporar evaluaciones del riesgo de ciberseguridad, principios seguros por diseño, exámenes de dependencia de terceros y planificación de la divulgación de la vulnerabilidad en sus prácticas de desarrollo de software.

Esta fase se centra en la prevención de vulnerabilidades de seguridad antes de que el software entre en el pipeline de construcción. Al integrar las prácticas alineadas con el CRA en los flujos de trabajo de los desarrolladores, las organizaciones pueden identificar riesgos antes, reducir la exposición a la dependencia y establecer los procesos necesarios para mantener la seguridad de los productos después del despliegue.

Las siguientes actividades enumeran los requisitos de la CRA para las prácticas de CI/CD viables y sugieren herramientas de código abierto. Los instrumentos son ilustrativos y no están ordenados por el reglamento.

### CRA Security Risk Assessment

**Objetivo:** Identificar, evaluar y documentar riesgos de ciberseguridad antes del desarrollo del software y durante todo el ciclo de vida del producto.

El artículo 13 exige que los fabricantes realicen evaluaciones del riesgo de ciberseguridad que consideren el propósito previsto, el uso razonablemente previsible, el entorno operacional y la vida útil prevista de los productos con elementos digitales. Estas evaluaciones informan de la selección de controles adecuados de ciberseguridad y deben ser documentados y actualizados según proceda durante el período de apoyo del producto.

Para los equipos de DevOps, las evaluaciones de riesgos deben integrarse en la planificación de aplicaciones, los exámenes de arquitectura y los flujos de trabajo de desarrollo. La modelación de amenazas puede ayudar a identificar posibles vectores de ataque, componentes vulnerables, configuraciones inseguras y riesgos introducidos por las dependencias de software. Los riesgos identificados deben ser rastreados como tareas de desarrollo, con estrategias de mitigación apropiadas y decisiones documentadas.

#### Requisitos de CRA y Herramienta de Open-Source

| Referencia CRA | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| Artículo 13(2)–(3) | Evaluación del riesgo de ciberseguridad | Identificar y evaluar los riesgos de seguridad durante la planificación y el diseño; reevaluar cuando la funcionalidad del producto o las amenazas cambian. | [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/) |
| Artículo 13(3) | Identificación y análisis de amenazas | Evaluar posibles vectores de ataque, entornos operativos y activos que requieren protección. | [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/), [OWASP pytm](https://github.com/izar/pytm) |
| Artículo 13(4), Artículo 31, Anexo VII | Documentación de evaluación del riesgo | Record identified risks, mitigation decisions, and applicable security requirements as part of product technical documentation. | [OWASP Threat Dragon](https://owasp.org/www-project-threat-dragon/), [DefectoDojo](https://defectdojo.com/) |
| Anexo I, Parte I(1) | Controles de seguridad basados en el riesgo | Definir los controles de seguridad apropiados basados en los riesgos de los productos y las condiciones operacionales previstas. | [Agente de política abierta](https://www.openpolicyagent.org/), [Semgrep](https://semgrep.dev/) |

#### Pruebas de cumplimiento esperadas

- Evaluaciones documentadas del riesgo de ciberseguridad.
- Modelos de amenaza y revisiones de seguridad arquitectónicas.
- Requisitos de seguridad derivados de riesgos identificados.
- Decisiones de mitigación de riesgos y responsabilidades asignadas.
- Registros de actualizaciones de evaluación de riesgos.
