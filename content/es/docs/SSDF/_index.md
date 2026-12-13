---
title: "Marco de desarrollo seguro de software"
linkTitle: "Marco de desarrollo seguro de software"
weight: 2
layout: docs
---

# NIST Secure Software Development Framework (SSDF) - Sinopsis
El [Marco de desarrollo seguro de software](https://nvlpubs.nist.gov/nistpubs/specialpublications/nist.sp.800-218.pdf), definido en NIST SP 800-218, proporciona un conjunto estructurado de prácticas de seguridad diseñadas para reducir vulnerabilidades de software a lo largo del ciclo de vida de desarrollo de software (SDLC)En lugar de tratar la seguridad como punto de control final antes de la puesta en libertad, el SSDF alienta a las organizaciones a que integren la seguridad en actividades de desarrollo, construcción, despliegue y mantenimiento en curso (PO), Proteger el Software (PS), Producir software bien asegurado (PW), y responder a las vulnerabilidades (RV). Juntos, estas prácticas ayudan a las organizaciones a prevenir vulnerabilidades, proteger la integridad del software, identificar riesgos de seguridad y responder a vulnerabilidades que emergen después de la liberación.


## Fase 1: Código y preparación de la compilación
Objetivo primario: Evitar que las debilidades de seguridad entren en la cadena de suministro de software.
Esta fase se centra en establecer prácticas de desarrollo seguras antes de que el software entre en el proceso de construcción. Incluye definir los requisitos de seguridad, proteger los repositorios de código fuente, revisar el código, gestionar dependencias e identificar vulnerabilidades tempranamente a través de actividades tales como pruebas de seguridad de aplicaciones estáticas (SAST), análisis de la composición del software (SCA), y detección de secretos.


## Fase 2: Compilación y despliegue
Objetivo primario: Asegurar que el software se construya, envase y desplegue mediante procesos confiables, seguros y verificables.
Esta fase se centra en proteger el proceso de construcción de software y asegurar que sólo se implementen artefactos validados y de confianza. Las prácticas de seguridad incluyen asegurar la infraestructura CI/CD, controlar el acceso a sistemas de construcción, escanear dependencias e imágenes de contenedores, generando Bills de Software de Materiales (SBOMs), firma de artefactos, y verificación de la procedencia e integridad del software.


## Fase 3: Despliegue de puestos
Objetivo primario: Detectar, evaluar y remediar continuamente vulnerabilidades en el software desplegado durante todo su ciclo de vida operacional.
Esta fase amplía la seguridad más allá del pipeline CI/CD para abordar vulnerabilidades descubiertas después de la liberación del software. Incluye monitoreo continuo de vulnerabilidad, identificación de software afectado desplegado, evaluación de la exposición, realización de pruebas dinámicas de seguridad de aplicaciones (DAST), coordinar la rehabilitación y mantener los procesos de respuesta a la vulnerabilidad a medida que surgen nuevas amenazas.
