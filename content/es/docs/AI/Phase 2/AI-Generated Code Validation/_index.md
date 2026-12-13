---
title: "Validación de código generada por AI"
linkTitle: "Validación de código generada por AI"
description: "Validación del código generado por IA a través de pruebas de seguridad automatizadas, análisis de dependencia, pruebas de regresión y puertas de liberación controladas de CI/CD."
weight: 100
type: docs
---


## Validación del Código Generado en AI - Fase 2: Construcción y Despliegue

La inteligencia artificial se utiliza cada vez más para generar código fuente, actualizar dependencias, modificar configuraciones y crear solicitudes de tiradas. Estos cambios pueden acelerar la entrega de software, pero pueden introducir vulnerabilidades, patrones de codificación inseguras, problemas de compatibilidad y funcionalidad no deseada.

Durante Build and Deploy, las organizaciones deben validar independientemente los cambios generados por AI utilizando los controles de seguridad establecidos y de calidad del software.

El código generado por AI no debe confiarse únicamente porque un asistente de inteligencia artificial o un agente autónomo informa que sus cambios son seguros o funcionales.

Esta actividad se centra en la incorporación de la autorización automatizada de escaneo, pruebas y liberación en los flujos de trabajo CI/CD para garantizar que el código generado por IA cumpla los requisitos de seguridad establecidos antes del despliegue.

### Validación de código generada por AI

**Objetivo:** Asegurar que los cambios de código y configuración generados por AI sean probados, revisados y validados independientemente para vulnerabilidades de seguridad, dependencias vulnerables, secretos expuestos y funcionalidad no deseada antes de que se publique el software.

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) establece prácticas para revisar, analizar y probar software para identificar vulnerabilidades antes de la liberación.

El [NIST AI SSDF Profile (SP 800-218A)](https://csrc.nist.gov/pubs/sp/800/218/a/final) amplía la orientación para el desarrollo segura a fin de abordar las consideraciones relativas al desarrollo relacionadas con las actividades de inteligencia artificial.

Para los equipos de DevOps, la validación automatizada del CI/CD proporciona un control de seguridad independiente entre los cambios generados por IA y el despliegue de la producción.

Las puertas de seguridad deben evitar que el código progrese cuando la validación necesaria falla. Las decisiones de política autorizadas o de revisión humana deben determinar si los cambios son aceptados, rechazados o devueltos para la remediación.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST SSDF PW.7 | Análisis de la seguridad del código estadístico | Ejecute SAST contra código generado por IA para identificar patrones de codificación inseguras y vulnerabilidades potenciales. | [Semgrep](https://github.com/semgrep/semgrep), [Bandido](https://github.com/PyCQA/bandit) |
| NIST SSDF PW.4, PW.7 | Análisis de la vulnerabilidad de dependencia | Evaluar las dependencias introducidas o modificadas por código generado por AI contra bases de datos de vulnerabilidad conocidas. | [OSV-Scanner](https://github.com/google/osv-scanner), [Trivy](https://github.com/aquasecurity/trivy) |
| NIST SSDF PW.5, PW.7 | Detección de secretos | Escanear código fuente generado por AI y archivos de configuración para credenciales expuestas, fichas y claves API. | [Gitleaks](https://github.com/gitleaks/gitleaks), [detect-secrets](https://github.com/Yelp/detect-secrets) |
| NIST SSDF PW.8 | Pruebas de seguridad y regresión automatizadas | Ejecute unidad, integración, regresión y pruebas de seguridad aplicables contra los cambios generados por AI. | [pytest](https://pytest.org/), [OWASP ZAP](https://www.zaproxy.org/) |
| NIST SSDF PW.8 | Validación de la compatibilidad de dependencia | Construir y probar aplicaciones después de las actualizaciones de dependencia generadas por AI para detectar fallas y regresiones de compatibilidad. | [Jenkins](https://www.jenkins.io/), [Tekton](https://tekton.dev/) |
| NIST SSDF PO.1, PW.7 | Aplicación de las políticas de seguridad | Aplicar criterios de aceptación automatizados e impedir que se produzcan cambios cuando fallen las comprobaciones de seguridad necesarias. | [Agente de política abierta](https://www.openpolicyagent.org/), [Confeso](https://www.conftest.dev/) |
| NIST SSDF PS.2 | Integridad del artefacto | Asegurar que los artefactos de liberación sean producidos a partir de cambios aprobados y verificar las firmas de artefactos aplicables. | [Sigstore Cosign](https://github.com/sigstore/cosign), [en](https://in-toto.io/) |
| NIST SSDF PW.7, RV.2 | Rastreo de validación y remediación fallidos | Record falló los controles de seguridad, rechazó los cambios y las actividades de rehabilitación para su revisión y resolución. | [DefectoDojo](https://github.com/DefectDojo/django-DefectDojo), [Jenkins](https://www.jenkins.io/) |

*Estos mapas aplican prácticas de desarrollo de software seguras establecidas a los cambios generados por la IA. El código generado por la IA sigue sujeto a los mismos requisitos de seguridad que el código escrito por el ser humano.*

#### Pruebas de seguridad esperadas

- Informes de pruebas de seguridad de aplicaciones estáticas automatizados.
- Resultados de análisis de vulnerabilidad de dependencia.
- Registros de detección y remediación de secretos.
- Resultados de unidad, integración y prueba de regresión.
- Construya y confíe registros de validación de compatibilidad.
- Registros de cambios generados por AI rechazados o fallidos.
- Registros de revisión y aprobación de la liberación del código.
- Resultados de la aplicación de la política de seguridad.
- Registros de verificación y procedencia de artefactos.
- Traceable pull requests linking AI-generated changes to validation results.

Estos artefactos demuestran que los cambios generados por AI han sido validados independientemente antes de entrar en producción.

Las conclusiones de la seguridad deben ser resueltas, rechazadas o aceptadas formalmente por medio de un proceso autorizado de gestión del riesgo antes del despliegue.

## Recursos adicionales

- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [OpenSSF](https://openssf.org/)
- [OWASP ZAP](https://www.zaproxy.org/)
- [Agente de política abierta](https://www.openpolicyagent.org/)
