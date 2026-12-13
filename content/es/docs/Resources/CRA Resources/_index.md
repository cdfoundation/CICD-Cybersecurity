---
title: "EU Cyber Resilience Act Resources"
linkTitle: "EU Cyber Resilience Act"
description: "Recursos de la Ley de Resiliencia Cibernética de la Unión Europea que abarcan el desarrollo seguro de programas informáticos, la seguridad de la cadena de suministro de software, DevSecOps, la gestión de la vulnerabilidad y el cumplimiento reglamentario."
weight: 140
type: docs
---

## Ley de Resiliencia Cibernética de la Unión Europea (CRA) Recursos

Ley de Resiliencia Cibernética de la Unión Europea (CRA), Reglamento (EU) 2024/2847, establece requisitos de ciberseguridad para los productos de hardware y software con elementos digitales disponibles en el mercado de la UE.

El CRA promueve la seguridad durante todo el ciclo de vida del producto del software, incluyendo diseño seguro, desarrollo, producción, gestión de la vulnerabilidad, actualizaciones de seguridad y la divulgación coordinada de la vulnerabilidad.

Esta sección proporciona a la Comisión Europea, EUR-Lex y a la Agencia de la Unión Europea para la Seguridad Cibernética (ENISA) recursos para ayudar a desarrolladores de software, equipos de DevOps, ingenieros de plataformas, profesionales de seguridad y mantenedores de código abierto entienden y aplican los requisitos de CRA.

### Sendero de aprendizaje recomendado

Para los profesionales que son nuevos en la seguridad del software, la siguiente progresión proporciona un punto de partida práctico.

| Paso | Curso | Objetivo de aprendizaje |
|---|---|---|
| 1 | Desarrollar software seguro (LFD121) | Comprender los fundamentos del desarrollo de software seguro. |
| 2 | Secure AI/ML-Driven Software Development (LFEL1012) | Aprenda prácticas seguras para el desarrollo de software asistido por AI. |
| 3 | Introducción a DevSecOps para administradores (LFS180) | Entender cómo la seguridad encaja en los flujos de trabajo CI/CD. |
| 4 | Seguridad de la cadena de suministro automatizada (LFEL1007) | Aprenda los controles de cadena de suministro de SBOM, procedencia y software. |
| 5 | Garantizar su cadena de suministro de software con Sigstore (LFS182) | Aprenda la firma y verificación de artefactos de software. |
| 6 | Proyectos de seguridad con OpenSSF Scorecard (LFEL1006) | Evaluación automatizada de la seguridad del proyecto de código abierto. |
| 7 | Entendimiento de la Ley de Resiliencia Cibernética de la UE (LFEL1001) | Comprender las obligaciones reglamentarias de ciberseguridad del software. |

---


### 1. Legislación y orientación fundacionales de la CRA

| Documento o recurso | Referencia | Descripción | Enlace |
|---|---|---|---|
| Ley de Resiliencia Cibernética – Reglamento completo | Reglamento (EU) 2024/2847 | Texto legal completo que establece requisitos de seguridad cibernética para productos con elementos digitales. | [EUR-Lex](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Ley de Resiliencia Cibernética – Información general | Comisión Europea | Introducción a los objetivos, el alcance, las obligaciones y los hitos de aplicación del CRA. | [Comisión Europea](https://digital-strategy.ec.europa.eu/en/policies/cyber-resilience-act) |
| Ley de Resiliencia Cibernética – Resumen legislativo | Comisión Europea | Explicación accesible de las principales disposiciones de la CRA, incluyendo las responsabilidades de los fabricantes y software de código abierto. | [CRA Summary](https://digital-strategy.ec.europa.eu/en/policies/cra-summary) |
| Guía de la Comisión sobre la Ejecución de la CRA | C(2026) 5252 | Orientación práctica sobre el alcance de los productos, evaluaciones de riesgos, períodos de apoyo, presentación de informes, software de código abierto y modificaciones sustanciales. | [Guía de la Comisión](https://digital-strategy.ec.europa.eu/en/library/commission-publishes-new-guidance-support-timely-cyber-resilience-act-implementation) |
| Preguntas frecuentes sobre la implementación de CRA | Comisión Europea | Preguntas frecuentes que explican las obligaciones del CRA, aplicabilidad, responsabilidades y consideraciones de cumplimiento. | [Preguntas frecuentes sobre CRA](https://digital-strategy.ec.europa.eu/en/library/cyber-resilience-act-implementation-frequently-asked-questions) |
| CRA Implementation Timeline | Comisión Europea | Metas reglamentarias, requisitos de presentación de informes, actividades de estandarización y plazos de cumplimiento. | [c) Calendario de ejecución](https://digital-strategy.ec.europa.eu/en/factpages/cyber-resilience-act-implementation) |

### 2. Desarrollo de software seguro y DevSecOps

| Referencia CRA | Requisitos | Descripción | Enlace |
|---|---|---|---|
| Artículo 13(2)–(4) | Evaluación del riesgo de ciberseguridad | Los fabricantes deben evaluar los riesgos de seguridad cibernética, documentar sus conclusiones y utilizar la evaluación para informar sobre los requisitos de seguridad de los productos. | [CRA Artículo 13](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte I(1) | Desarrollo seguro por diseño | Los productos deben diseñarse, desarrollarse y producirse para proporcionar la ciberseguridad adecuada a sus riesgos. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte I(2)(a) | Vulnerabilidades explotables conocidos | Los productos deben estar disponibles en el mercado sin vulnerabilidades explotables. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte I(2)(b) | Configuración segura por defecto | Los productos deben estar disponibles con configuraciones predeterminadas seguras, incluyendo la capacidad de reasentarse a su estado original. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte I(2)(c) | Actualizaciones de seguridad | Los productos deben apoyar el tratamiento de vulnerabilidades mediante actualizaciones de seguridad, incluyendo actualizaciones automáticas cuando corresponda. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Artículo 13(5) | Componente de terceros Due Diligence | Los fabricantes deben ejercer la debida diligencia al integrar componentes de terceros, incluido el software de código abierto. | [CRA Artículo 13](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |

### 3. Seguridad de la cadena de suministro de software y SBOM

| Referencia CRA | Requisitos | Descripción | Enlace |
|---|---|---|---|
| Anexo I, Parte II(1) | Identificación de vulnerabilidad | Identificar y documentar vulnerabilidades y componentes contenidos en productos, incluyendo mantener un SBOM en un formato comúnmente utilizado, legible por máquina que abarca al menos dependencias de alto nivel. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Artículo 13(5) | Third-Party Dependency Security | Aplicar la debida diligencia de ciberseguridad a componentes integrados de software y hardware de terceros. | [CRA Artículo 13](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte II(5) | Pruebas de seguridad y críticas | Aplicar prácticas apropiadas de ensayo y examen de seguridad durante el desarrollo y el mantenimiento. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte II(7) | Distribución del software seguro | Proporcionar mecanismos para distribuir de forma segura las actualizaciones de productos para abordar las vulnerabilidades. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo VII | Documentación técnica | Mantener la documentación que apoye la conformidad, incluidas las descripciones de los productos, las evaluaciones del riesgo de ciberseguridad, los controles de seguridad y los procesos de gestión de la vulnerabilidad. | [CRA Anexo VII](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Artículo 31 | Requisitos de documentación técnica | Establecer y mantener documentación técnica que demuestre la conformidad con los requisitos de ciberseguridad aplicables. | [CRA Artículo 31](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |

### 4. Gestión de la vulnerabilidad después del despliegue

| Referencia CRA | Requisitos | Descripción | Enlace |
|---|---|---|---|
| Anexo I, Parte II(1) | Identificación y documentación de vulnerabilidad | Identificar y documentar vulnerabilidades y componentes de productos para apoyar el manejo de vulnerabilidad en curso. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte II(2) | Remediación de vulnerabilidad | Abordar y remediar las vulnerabilidades sin demora, incluyendo proporcionar actualizaciones de seguridad cuando sea apropiado. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte II(3) | Pruebas de seguridad | Realizar pruebas y exámenes eficaces y regulares de la seguridad del producto. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte II(4) | Información de actualización de seguridad | Publicly divulg information about fixed vulnerabilities when security updates are available, subject to applicable exceptions. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte II(5) | Divulgación coordinada de vulnerabilidad | Establecer y aplicar una política de divulgación coordinada de la vulnerabilidad. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Anexo I, Parte II(6) | Vulnerabilidad Presentación de informes Contacto | Facilitar el intercambio de información sobre posibles vulnerabilidades, incluyendo proporcionar una dirección de contacto. | [CRA Anexo I](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Artículo 13(8) | Período de soporte de productos | Determinar el período de soporte de productos y proporcionar tratamiento de la vulnerabilidad durante ese período, con sujeción a los requisitos de CRA. | [CRA Artículo 13](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |

### 5. Divulgación de vulnerabilidad y presentación de informes reglamentarios

| Recursos | Referencia | Descripción | Enlace |
|---|---|---|---|
| CRA Reporting Obligations | Artículo 14 | Presentación obligatoria de informes sobre vulnerabilidades activas y incidentes graves que afectan a la seguridad de los productos. | [Comisión Europea](https://digital-strategy.ec.europa.eu/en/policies/cra-reporting) |
| CRA Single Reporting Platform | Artículo 16 | Plataforma operada por ENISA para la presentación de las notificaciones de vulnerabilidad y incidentes requeridas. | [ENISA SRP](https://www.enisa.europa.eu/topics/product-security/vulnerability-services/eu-incident-response-and-cyber-crisis-management/single-reporting-platform-srp) |
| CRA Reporting FAQs | ENISA | Orientación sobre registro, responsabilidades de presentación de informes, flujos de trabajo de notificación y utilización de la Plataforma de presentación de informes únicos. | [Preguntas frecuentes de ENISA](https://www.enisa.europa.eu/topics/product-security/vulnerability-services/eu-incident-response-and-cyber-crisis-management/single-reporting-platform-srp/frequently-asked-questions) |
| SRP Assigned Representative User Manual | ENISA v1.3 | Instrucciones prácticas para el registro, presentación de notificaciones, actualizaciones y flujos de trabajo de presentación de informes. | [Manual de usuario PDF](https://www.enisa.europa.eu/sites/default/files/2026-11/SRP%20-%20User%20Manual%20-%20ARs%20v1.3.pdf) |
| Guía de software de código abierto | Artículo 24 | Responsabilidades y disposiciones especiales para clasificar a administradores de software de código abierto y software libre y de código abierto. | [Comisión Europea](https://digital-strategy.ec.europa.eu/en/policies/cra-open-source) |


#### Key Reporting Deadlines

| Obligación | Fecha límite | Descripción |
|---|---|---|
| Alerta temprana | Dentro de 24 horas | La notificación inicial después de ser consciente de una vulnerabilidad explotada activamente o un incidente grave denunciable. |
| Vulnerabilidad o notificación de incidentes | Dentro de 72 horas | Notificaciones más detalladas sobre la vulnerabilidad o el incidente. |
| Informe final sobre vulnerabilidad | Dentro de 14 días después de una medida correctiva está disponible | Informe final sobre una vulnerabilidad y medidas correctivas activas. |
| Final Severe Incident Report | Dentro de un mes de la notificación de 72 horas | Informe final sobre el grave incidente y la respuesta. |

Estos plazos están sujetos a los requisitos aplicables del CRA y a los criterios de presentación de informes.

### 6. Normas del CRA y Evaluación de Conformidad

| Recursos | Referencia | Descripción | Enlace |
|---|---|---|---|
| CRA Standardisation Overview | Comisión Europea | Explica normas europeas armonizadas que apoyan la conformidad con los requisitos esenciales de seguridad cibernética del CRA. | [CRA Normalización](https://digital-strategy.ec.europa.eu/en/policies/cra-standardisation) |
| CRA Standardisation Request | M/606 | La Comisión Europea solicita la elaboración de 41 normas horizontales y específicas para cada producto que apoyen la aplicación de la CRA. | [Recursos de estandarización](https://digital-strategy.ec.europa.eu/en/policies/cra-standardisation) |
| CRA Technical Documentation | Anexo VII | Requisitos para pruebas técnicas que apoyen el cumplimiento de la ciberseguridad del producto. | [CRA Anexo VII](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| CRA Conformity Assessment | Artículos 32 a 33 | Requisitos y procedimientos para evaluar la conformidad, incluidas las rutas de evaluación de terceros aplicables. | [CRA Regulation](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Declaración de Conformidad de la UE CRA | Artículo 28 y Anexo V | Requisitos para declarar que un producto cumple con los requisitos de CRA aplicables. | [CRA Regulation](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |

### 7. Software de Open-Source y CRA

The CRA recognizes the importance of free and open-source software and establishes specific provisions for open-source development communities.

El software libre y de código abierto que no está disponible en el mercado en el curso de una actividad comercial está generalmente fuera de los requisitos del producto del CRA.

Sin embargo, los fabricantes de programas informáticos comerciales que incorporan componentes de código abierto deben ejercer la debida diligencia y los administradores de software de código abierto tienen responsabilidades específicas en virtud del artículo 24.

| Recursos | Focus | Enlace |
|---|---|---|
| European Commission CRA Open-Source Guidance | Aplicabilidad del CRA para software de código abierto, mantenedores y administradores de software. | [Open Source and CRA](https://digital-strategy.ec.europa.eu/en/policies/cra-open-source) |
| Artículo 24 - Software de código abierto Stewards | Políticas de seguridad cibernética, gestión de la vulnerabilidad, cooperación y responsabilidades de presentación de informes. | [CRA Regulation](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) |
| Guía de aplicación de la CRA | Ejemplos prácticos que explican la actividad comercial, el software de código abierto y el alcance regulatorio. | [Guía de la Comisión](https://digital-strategy.ec.europa.eu/en/library/commission-publishes-new-guidance-support-timely-cyber-resilience-act-implementation) |
| Preguntas frecuentes sobre la implementación de CRA | Aclaraciones para desarrolladores, empresas y organizaciones de código abierto. | [Preguntas frecuentes sobre CRA](https://digital-strategy.ec.europa.eu/en/library/cyber-resilience-act-implementation-frequently-asked-questions) |

## CRA Resources Mapped to the CI/CD Cybersecurity Guide

| CI/CD Phase | Enfoque de seguridad | Requisitos pertinentes de la CRA | Recursos recomendados |
|---|---|---|---|
| Fase 1: Código y preparación de la compilación | Evaluaciones del riesgo de ciberseguridad, Secure-by-Design, codificación segura, diligencia debida de dependencia y preparación de la divulgación de la vulnerabilidad. | Artículo 13; Anexo I, Parte I; Anexo I, Parte II | CRA Regulation; Commission Implementation Guidance; CRA FAQs |
| Fase 2: Compilación y despliegue | La validación de seguridad, generación SBOM, pruebas de seguridad, actualizaciones seguras y documentación de cumplimiento técnico. | Artículo 13; Artículo 31; Anexo I, Partes I y II; Anexo VII | CRA Regulación; CRA Normalización; Requisitos de Documentación Técnica |
| Fase 3: Despliegue de puestos | Gestión continua de la vulnerabilidad, identificación de los productos afectados, remediación, actualizaciones de seguridad, divulgación de la vulnerabilidad y presentación de informes reglamentarios. | Artículos 13 a 16; Anexo I, Parte II | CRA Reporting Guidance; ENISA Single Reporting Platform; ENISA Reporting FAQs |

## Hitos de aplicación de la CRA

| Fecha | Milestone | Situación |
|---|---|---|
| 10 de diciembre, 2024 | El CRA entró en vigor. | En efecto |
| 11 de junio de 2026 | Las disposiciones relativas a la notificación de los órganos de evaluación de la conformidad comenzaron a aplicarse. | En efecto |
| 27 de julio de 2026 | La Comisión Europea publicó orientación práctica sobre la aplicación del CRA. | Publicado |
| 11 de septiembre de 2026 | Las obligaciones de presentación de informes de los fabricantes por vulnerabilidades explotadas activamente y incidentes graves comenzaron a aplicarse. | En efecto |
| 11 de diciembre de 2027 | Los principales requisitos de seguridad cibernética de CRA comienzan a aplicarse. | Próxima |
| 11 de diciembre de 2027 | Artículo 24(3) las obligaciones de presentación de informes para los administradores de software de código abierto comienzan a aplicarse. | Próxima |
