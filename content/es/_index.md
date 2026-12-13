---
title: "Guía de ciberseguridad para CI/CD"
---


<div style="text-align: center; width: 100%;">

  <img
    src="/images/cicd-cybersecurityguide-notext-logo.png"
    alt="Guía de ciberseguridad para CI/CD"
    style="display: block; margin: 0 auto 20px auto; width: 360px; max-width: 100%; height: auto;"
  />

  <h1 style="text-align: center; margin-bottom: 30px;">
    Guía de ciberseguridad para CI/CD
  </h1>

</div>

## Implementación de herramientas de seguridad de código abierto e IA en tu pipeline de CI/CD {#implementación-de-herramientas-de-seguridad-de-código-abierto-en-tu-pipeline-cicd}

Proteger el pipeline de integración y entrega continuas (CI/CD) es esencial para crear software resiliente. A medida que las prácticas de desarrollo incorporan código generado por IA, agentes autónomos y aplicaciones basadas en IA, los equipos de DevOps deben afrontar nuevos retos de seguridad además de los riesgos tradicionales de la cadena de suministro de software.

La **Guía de ciberseguridad para CI/CD** ofrece orientación práctica para integrar herramientas de seguridad de código abierto en cada etapa del ciclo de entrega de software. Está dirigida a profesionales de desarrollo, DevOps, ingeniería de plataformas y seguridad, y conecta marcos de ciberseguridad reconocidos con prácticas concretas y herramientas de automatización de código abierto.

Desde la protección del código fuente y los entornos de compilación hasta la validación de cambios generados por IA y la supervisión de aplicaciones desplegadas, esta guía ayuda a integrar la seguridad en todo el pipeline sin sacrificar la velocidad de entrega ni la agilidad.

NOTA: Esta guía se centra exclusivamente en herramientas de seguridad de código abierto y no incluye ni respalda productos comerciales, garantizando la orientación neutra de proveedores que promueve la transparencia, la accesibilidad y la innovación impulsada por la comunidad.

## ¿Por qué esta guía? {#por-qué-esta-guía}

La entrega de software moderno requiere prácticas de seguridad que se extienden más allá de la exploración tradicional de códigos y las pruebas previas al despliegue. La vulnerabilidad de la cadena de suministro de software, la evolución de los requisitos reglamentarios, el desarrollo asistido por inteligencia artificial y las amenazas emergentes a las aplicaciones desplegadas exigen un enfoque más amplio de DevSecOps.

Esta guía ayuda a los equipos a entender qué actividades de seguridad necesitan, en qué etapa del pipeline de CI/CD conviene realizarlas y qué herramientas de código abierto pueden facilitar su implementación.

La guía describe las prácticas de seguridad para establecer marcos de seguridad cibernética, proporcionando orientación práctica de aplicación en lugar de prescribir proveedores o productos específicos.

También se ocupa del papel cada vez mayor de la inteligencia artificial en la ejecución de programas informáticos, incluida la obtención de códigos generados por AI, la protección de agentes autónomos de desarrollo, la validación de aplicaciones de inteligencia artificial y la vigilancia de los sistemas de inteligencia artificial después del despliegue.

## Marco de seguridad y orientación

La Guía de Ciberseguridad del CI/CD organiza prácticas de seguridad en torno a tres áreas principales.

### Marco de desarrollo seguro de software (SSDF)

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) proporciona prácticas de seguridad fundamentales para el desarrollo, la construcción, el despliegue y el mantenimiento de software seguro.

El SSDF establece un enfoque común para integrar la seguridad en el ciclo de vida del desarrollo de software (SDLC). Hace hincapié en los entornos de desarrollo seguros, la integridad del software y la identificación y corrección de vulnerabilidades.

Esta guía mapea las prácticas de SSDF a las actividades de CI/CD e identifica herramientas de código abierto que pueden automatizar o apoyar su implementación.

### EU Cyber Resilience Act (CRA)

El [Ley de Resiliencia Cibernética de la Unión Europea (CRA)](https://digital-strategy.ec.europa.eu/en/policies/cyber-resilience-act) establece requisitos de seguridad cibernética para productos con elementos digitales durante su ciclo de vida.

The CRA introduces requirements for secure-by-design development, cibersecurity risk assessment, software component transparency, vulnerability handling, security updates, and coordinated vulnerability disclosure.

Esta guía describe los requisitos pertinentes de CRA para las actividades de CI/CD, ayudando a los equipos de DevOps a comprender cómo la herramienta de código abierto puede apoyar el cumplimiento de la ciberseguridad y la gestión de la vulnerabilidad en curso.

### Seguridad de la IA en el pipeline de CI/CD

La inteligencia artificial está transformando el desarrollo y la entrega de software. Los asistentes de codificación AI generan código de aplicación, los agentes autónomos modifican dependencias y configuraciones, y los modelos AI se integran cada vez más en aplicaciones de producción.

Estas capacidades introducen riesgos de seguridad que las prácticas tradicionales de CI/CD no pueden abordar plenamente, incluyendo código generado por IA vulnerable, inyección rápida, permisos excesivos de agentes, modelos comprometidos y cambios automatizados no autorizados.

El **Capítulo de seguridad de la AI** amplía las prácticas de DevSecOps existentes para abordar tres áreas:

- **Securing AI-Assisted Development:** Validación del código generado por AI, gestión de permisos de agentes autónomos, protección de información confidencial y evaluación de riesgos relacionados con la cadena de suministro de software relacionado con la IA.
- **Asegurar las aplicaciones y el despliegue de AI:** Prueba de aplicaciones de IA, verificación de la integridad del modelo, asegurando artefactos de IA, e implementando controles de validación y autorización de liberación.
- **Asegurar la IA en la Producción:** Monitoreo implementado aplicaciones de inteligencia artificial, detección de comportamientos anormales, actividad de agente auditivo y apoyo a la remediación controlada de vulnerabilidad asistida por inteligencia artificial.

El capítulo se basa en el [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/), [NIST SP 800-218A](https://csrc.nist.gov/pubs/sp/800/218/a/final), [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/).

Se centra en controles prácticos de seguridad que pueden integrarse en los flujos de trabajo existentes de CI/CD utilizando herramientas de código abierto.

## Seguridad en tres fases CI/CD

Cada capítulo organiza actividades de seguridad en torno a tres fases primarias del ciclo de vida de DevOps. Esta estructura consistente ayuda a los equipos a identificar e implementar controles de seguridad en la etapa adecuada de la entrega de software.

### Fase 1: Código y preparación de la compilación

La seguridad comienza antes de que se construya el software.

Esta fase abarca prácticas de desarrollo seguras, análisis de código fuente, evaluación del riesgo de dependencia, gestión de secretos y seguridad de la cadena de suministro de software.

Para el desarrollo asistido por AI, también se aborda la validación del código generado por IA, la obtención de agentes de desarrollo, la gestión de permisos de los agentes y la evaluación de los riesgos asociados con modelos de IA, conjuntos de datos y dependencias de terceros.

**Objetivo:** Identificar y reducir los riesgos de seguridad temprano en el desarrollo antes de entrar en el oleoducto de construcción.

### Fase 2: Compilación y despliegue

Los controles de seguridad deben proteger los procesos utilizados para construir, empaquetar, validar y desplegar software.

Esta fase incluye pruebas de seguridad automatizadas, facturas de software de materiales (SBOMs), integridad del artefacto, procedencia, entornos de construcción seguros y validación del despliegue.

Para el desarrollo y las aplicaciones habilitadas para la IA, también abarca la verificación de modelos, las pruebas de seguridad de IA, la validación de los cambios generados por IA y los controles de autorización para despliegues automatizados.

**Objetivo:** Asegurar que el software y los artefactos AI sean probados, verificados y autorizados antes del despliegue.

### Fase 3: Posdespliegue

La seguridad no se detiene cuando el software llega a la producción.

Nuevas vulnerabilidades son descubiertas continuamente, las aplicaciones desplegadas evolucionan, y las amenazas emergentes pueden afectar el software mucho después de su liberación inicial.

Esta fase aborda la vigilancia continua de la vulnerabilidad, el inventario de software desplegado, la identificación del sistema afectado, el análisis dinámico de seguridad de aplicaciones (DAST), remediación y actualizaciones de seguridad.

Para aplicaciones de IA, se extiende el monitoreo a comportamiento modelo, actividad de agente, ejecución de herramientas no autorizadas, exposición de datos y amenazas de tiempo de ejecución específicas de IA.

También explora cómo la IA puede apoyar el análisis y la rehabilitación de la vulnerabilidad manteniendo al mismo tiempo la validación, la supervisión humana y los controles de seguridad auditables.

**Objetivo:** Mantener la visibilidad en los sistemas de software desplegados y de inteligencia artificial, detectar las amenazas emergentes y apoyar la rehabilitación oportuna y controlada.

## Herramienta de seguridad de código abierto

Las herramientas de seguridad de código abierto juegan un papel crítico en hacer que la entrega segura de software sea accesible, automatizada y repetible.

A lo largo de la guía, las actividades de seguridad están relacionadas con proyectos de código abierto que pueden ayudar a los equipos a implementar controles dentro de los entornos existentes de CI/CD.

La guía destaca:

- **Automatización:** Incorporar controles de seguridad directamente en el desarrollo, la construcción, el despliegue y los flujos de trabajo de tiempo de ejecución.
- **Transparencia:** Utilizando herramientas de código abierto para mejorar la visibilidad en los controles de seguridad, dependencias y resultados.
- **Seguridad continua:** Ampliar la seguridad más allá del despliegue inicial para abordar las vulnerabilidades recién descubiertas y las amenazas en evolución.
- **Evidencia y Trazabilidad:** Producir artefactos de seguridad, resultados de pruebas y registros de despliegue que apoyen auditorías y evaluaciones de cumplimiento.
- **Independencia de la herramienta:** Fomentar las prácticas de seguridad y las soluciones interoperables en lugar de requerir herramientas o proveedores específicos.

El objetivo es ayudar a los equipos a seleccionar herramientas adecuadas de código abierto y aplicar prácticas de seguridad que se ajusten a sus pilas de tecnología, necesidades operacionales y perfiles de riesgo.

## Objetivos de cumplimiento {#objetivos-de-cumplimiento}

Las políticas, reglamentos y marcos industriales de seguridad cibernética exigen cada vez más a las organizaciones que demuestren que la seguridad está integrada durante todo el ciclo de vida de los programas.

Marcos como NIST SSDF y reglamentos como la Ley de Resiliencia Cibernética de la UE establecen expectativas para el desarrollo seguro, la gestión de la vulnerabilidad, la integridad de los programas informáticos y el mantenimiento en curso.

La inteligencia artificial añade nuevas consideraciones, entre ellas la seguridad del código generado por la IA, la procedencia modelo, los permisos de los agentes, la toma de decisiones automatizada y el monitoreo de tiempo de ejecución.

Los pipelines CI/CD brindan la oportunidad de convertir estos requisitos en prácticas de seguridad automatizadas y repetibles.

Al incorporar los controles de seguridad en los flujos de trabajo existentes, los equipos de DevOps pueden reducir el esfuerzo manual de seguridad, mejorar la coherencia, generar pruebas de cumplimiento y responder más eficazmente a las vulnerabilidades emergentes.

**El objetivo de esta guía es ayudar a los equipos DevOps a convertir los requisitos de seguridad en actividades prácticas y automatizadas en todo el ciclo de vida de entrega de software.**

## Recursos adicionales

Los siguientes recursos proporcionan nuevas orientaciones sobre los marcos de seguridad cibernética, el desarrollo de programas informáticos seguros y las prácticas de seguridad de código abierto.

- [OpenSSF Public Policy](https://openssf.org/public-policy/)
- [OpenSSF EU Cyber Resilience Act Resources](https://openssf.org/public-policy/eu-cyber-resilience-act/)
- [NIST DevSecOps Practices](https://pages.nist.gov/nccoe-devsecops/)
- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI Risk Management Framework](https://airc.nist.gov/airmf-resources/airmf/)
- [NIST AI SSDF Profile (SP 800-218A)](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [OWASP Proyecto Generativo de Seguridad AI](https://genai.owasp.org/)
- [OpenSSF Manifiesto de Consumo de Fuente Abierta](https://openssf.org/blog/2023/08/24/join-us-in-adopting-the-open-source-consumption-manifesto/)

## Aviso legal {#aviso-legal}

Esta Guía de Ciberseguridad del CI/CD tiene por objeto servir como punto de referencia. Se alienta a los usuarios a que revisen estas recomendaciones para ajustarse a sus requisitos específicos de seguridad del proyecto y a sus normas de organización.

Al utilizar esta guía, usted acepta hacerlo a su propio riesgo y discreción. La Fundación de Entrega Continua y la Fundación Linux no serán responsables de ningún daño directo, indirecto, incidental, especial, ejemplar o consecuencial (incluyendo, pero no limitado a, la adquisición de bienes o servicios sustitutos; pérdida de uso, datos o ganancias; o interrupción de negocios) sin embargo causado y sobre cualquier teoría de responsabilidad, ya sea en contrato, responsabilidad estricta, o (incluida la negligencia o de otro modo) surgiendo de alguna manera fuera del uso de esta guía, incluso si se aconseja de la posibilidad de tales daños.

Este proyecto está organizado por el [Continuous Delivery Foundation](https://cd.foundation/).

<img
    src="/images/cdf-stacked-color.png"
    alt="Continuous Delivery Foundation"
    style="display: block; margin: 0 auto 20px auto; width: 360px; max-width: 100%; height: auto;"
  />
