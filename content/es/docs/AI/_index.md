---
title: "Seguridad de la IA en el pipeline de CI/CD"
linkTitle: "Seguridad de la IA en el pipeline de CI/CD"
weight: 4
layout: docs
---

# Seguridad de la IA en la tubería CI/CD - Información general

Inteligencia artificial (AI) está transformando cómo el software está diseñado, desarrollado, probado, desplegado y mantenido. Los asistentes de codificación AI generan código de aplicación, agentes autónomos modifican repositorios y dependencias, y los modelos AI están cada vez más integrados en aplicaciones de producción. Si bien estas capacidades aceleran la entrega de software, introducen nuevos riesgos de seguridad cibernética que las prácticas tradicionales de seguridad CI/CD no pueden abordar completamente.

Garantizar la IA requiere ampliar las prácticas establecidas de DevSecOps para abordar ambos **software desarrollado utilizando aplicaciones impulsadas por IA y IA desplegados en producción**. El código generado por IA debe ser validado, los agentes autónomos deben operar dentro de los límites de seguridad controlados, los modelos de IA y las dependencias deben ser verificadas, y las aplicaciones de IA desplegadas deben ser monitoreadas continuamente para las amenazas emergentes. Para los DevOps y los equipos de ingeniería de plataformas, la seguridad de IA refuerza la necesidad de integrar los controles de seguridad en todo el ciclo de vida del CI/CD, del Código y Precompilado a través de construcción y despliegue.

## Marcos de seguridad conexos

Los siguientes marcos proporcionan orientación pertinente para las actividades de seguridad de la AI.

| Marco | Orientación pertinente |
|---|---|
| [NIST SP 800-218 – Marco de desarrollo de software seguro](https://csrc.nist.gov/pubs/sp/800/218/final) | Prácticas de desarrollo seguras, protección de programas informáticos, prevención de la vulnerabilidad y entornos de desarrollo seguros. |
| [NIST SP 800-218A – AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final) | Consideraciones específicas de la AI que amplían prácticas de desarrollo de programas informáticos seguros. |
| [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/) | Identificación de riesgos de IA, gobernanza, medición y gestión. |
| [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) | Riesgos de aplicación de IA, incluyendo inyección rápida, divulgación de información confidencial, vulnerabilidades de cadena de suministro y agencia excesiva. |
| [OpenSSF](https://openssf.org/) | Seguridad de la cadena de suministro de software de código abierto, integridad de los proyectos y prácticas de desarrollo seguras. |

Estas referencias proporcionan orientación en materia de seguridad para las aplicaciones de desarrollo con ayuda de inteligencia artificial y de inteligencia artificial, y no todas establecen requisitos obligatorios de cumplimiento.

Esta guía describe las actividades de seguridad de la IA en tres fases primarias del pipeline CI/CD, identificando controles prácticos de seguridad y herramientas de código abierto que pueden apoyar su implementación.
