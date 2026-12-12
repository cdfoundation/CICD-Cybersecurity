---
title: "IA Modelo y cadena de suministro de datos"
linkTitle: "IA Modelo y cadena de suministro de datos"
description: "Securing AI model provenance, training datasets, third-party dependencies, licensing, and AI software supply chain integrity."
weight: 400
type: docs
---

## Modelo AI y Cadena de Suministro de Datos - Fase 1: Código y Prebuild

Las aplicaciones habilitadas para la inteligencia artificial dependen cada vez más de modelos externos, conjuntos de datos de capacitación, marcos de aprendizaje automático, repositorios modelo y componentes de software de terceros.

Estas dependencias introducen riesgos de seguridad más allá de la gestión tradicional de paquetes de software. Los modelos AI pueden provenir de fuentes no confiadas, los conjuntos de datos pueden contener contenido malicioso o manipulado, y los archivos modelo pueden incluir formatos de serialización inseguros o dependencias.

Durante el Código y Prebuild, las organizaciones deben establecer procesos para evaluar la procedencia, la integridad, la concesión de licencias y la seguridad de los modelos y datos de IA antes de incorporarlos en aplicaciones.

Esta fase se centra en la identificación temprana de los riesgos de la cadena de suministro, el mantenimiento de la visibilidad en las dependencias de IA y el establecimiento de fuentes de confianza para los componentes de IA.

Mapa de actividades NIST Secure Software Development Framework (SSDF), el perfil AI SSDF y la orientación de seguridad OWASP AI para prácticas de CI/CD factibles y sugirió herramientas de código abierto.

### IA Modelo y cadena de suministro de datos

**Objetivo:** Asegurar que se evalúen los modelos, conjuntos de datos, marcos y dependencias de terceros para la procedencia, la integridad, la vulnerabilidad, la concesión de licencias y los riesgos de la cadena de suministro antes de entrar en el oleoducto de ejecución de programas.

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) establece prácticas para identificar, evaluar y asegurar componentes de software de terceros.

El [NIST AI SSDF Profile (SP 800-218A)](https://csrc.nist.gov/pubs/sp/800/218/a/final) amplía la orientación para el desarrollo segura a fin de abordar consideraciones de seguridad adicionales relacionadas con el desarrollo e integración de modelos de IA.

El [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) identifica las vulnerabilidades de la cadena de suministro de IA y los datos y el envenenamiento modelo como riesgos significativos.

Para los equipos de DevOps, debe evaluarse el modelo AI y las dependencias de datos antes de introducirse en entornos de desarrollo de confianza.

Esto incluye verificar las fuentes de componentes, revisar las licencias aplicables, identificar vulnerabilidades conocidas y documentar las dependencias entre modelos, conjuntos de datos, marcos y componentes de aplicación.

Las organizaciones también deben establecer requisitos para mantener inventarios precisos de activos de IA para que puedan ser rastreados a lo largo de la construcción, el despliegue y el ciclo de vida operacional.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST SSDF PW.4; OWASP LLM03 | Examen de la dependencia de la IA de terceros | Evaluar los marcos de IA, las bibliotecas y las dependencias de modelos de origen externo antes de aprobarlos para el uso del desarrollo. | [OSV-Scanner](https://github.com/google/osv-scanner), [Trivy](https://github.com/aquasecurity/trivy) |
| NIST SP 800-218A; OWASP LLM03 | Probación del modelo AI | Fuentes de modelo, versiones, identificadores y información de integridad disponible para modelos de IA obtenidos externamente. | [Git LFS](https://git-lfs.com/), [DVC](https://dvc.org/) |
| NIST SSDF PS.2, PS.3 | Verificación de la integridad modelo | Validar las comprobaciones disponibles y las firmas y preservar registros trazables de artefactos AI aprobados. | [Sigstore Cosign](https://github.com/sigstore/cosign), [Firma del modelo OpenSSF](https://github.com/sigstore/model-transparency) |
| NIST SP 800-218A; OWASP LLM04 | Integridad de los datos y riesgo de envenenamiento | Rastrear fuentes de conjunto de datos, evaluar contenido no confiable, validar la integridad de los datos y documentar posibles riesgos de envenenamiento. | [DVC](https://dvc.org/), [Grandes expectativas](https://github.com/great-expectations/great_expectations) |
| NIST SSDF PW.4; OWASP LLM03 | Seguridad del archivo modelo AI | Evaluar los archivos de modelos de origen externo para contenido serializado potencialmente inseguro antes de usar. | [ModelScan](https://github.com/protectai/modelscan) |
| NIST SSDF PW.4 | Análisis de la vulnerabilidad a la dependencia del software | Identificar vulnerabilidades conocidas en marcos de IA, tiempos de ejecución, paquetes y componentes de software de apoyo. | [OSV-Scanner](https://github.com/google/osv-scanner), [Trivy](https://github.com/aquasecurity/trivy) |
| NIST SSDF PW.4 | Revisión de licencias y uso | Revisar las obligaciones de concesión de licencias asociadas con marcos de IA, paquetes de terceros, modelos y conjuntos de datos. | [ScanCode Toolkit](https://github.com/aboutcode-org/scancode-toolkit), [ORT](https://github.com/oss-review-toolkit/ort) |
| NIST SSDF PS.3 | Inventario del componente de IA | Mantener inventarios de modelos de IA, dependencias de software y artefactos de apoyo, incluyendo relaciones donde se apoya. | [Syft](https://github.com/anchore/syft), [CycloneDX](https://cyclonedx.org/), [DVC](https://dvc.org/) |
| NIST SSDF PS.3; NIST SP 800-218A | Trazabilidad del artefacto AI | Modelos asociados aprobados, conjuntos de datos y dependencias con revisiones de control de fuentes y registros de liberación. | [DVC](https://dvc.org/), [en](https://in-toto.io/) |

*Estas herramientas abordan diferentes aspectos de la seguridad de la cadena de suministro de IA. Las herramientas tradicionales de SBOM no necesariamente capturan modelos completos, conjuntos de datos o inventarios rápidos. La procedencia modelo, seguridad de conjuntos de datos y licencias pueden requerir registros adicionales y validación especializada.*

#### Pruebas de seguridad esperadas

- Inventario de modelos AI aprobados y versiones asociadas.
- Registros identificando fuentes modelo, repositorios y procedencia.
- Resultados modelo de verificación de la integridad y firmas disponibles.
- Registros de fuentes de datos y evaluaciones de integridad.
- Evaluaciones documentadas de datos y riesgos de envenenamiento modelo.
- Resultados de análisis de vulnerabilidad de dependencia del software.
- Resultados del análisis de seguridad del archivo modelo.
- Exámenes de licencias y uso de componentes de terceros.
- Inventarios de componentes de IA y SBOMs aplicables.
- Registros de componentes AI rechazados o no aprobados.
- Relaciones razonables entre modelos, conjuntos de datos, dependencias y artefactos de desarrollo de aplicaciones.

Estos artefactos proporcionan pruebas de que se han evaluado modelos de IA y dependencias de apoyo antes de entrar en el proceso de entrega de software.

Los registros de la cadena de suministro creados durante la Fase 1 deberían apoyar los controles de verificación y integridad de los artefactos modelo en la Fase 2: Construir y Despliegar, así como la gestión continua de la vulnerabilidad durante la Fase 3: Despliegue de puestos.

## Recursos adicionales

- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/)
- [Firma del modelo OpenSSF](https://openssf.org/projects/model-signing/)
- [CycloneDX](https://cyclonedx.org/)
- [OpenSSF](https://openssf.org/)
