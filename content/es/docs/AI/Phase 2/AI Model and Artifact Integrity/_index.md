---
title: "AI Modelo e Integridad Artesanal"
linkTitle: "AI Modelo e Integridad Artesanal"
description: "Verificar la procedencia del modelo AI, las firmas, la integridad del artefacto y la distribución de modelos de confianza en todo el conducto CI/CD."
weight: 200
type: docs
---


## AI Model and Artifact Integrity - Fase 2: Build and Deploy

Las aplicaciones habilitadas para la IA incorporan cada vez más modelos preentrenados, modelos finos, embeddings, adaptadores de modelos y artifactos de software que se obtienen de repositorios externos.

Estos artefactos introducen riesgos de seguridad de la cadena de suministro, incluidos modelos comprometidos, modificaciones no autorizadas, formatos de serialización inseguros y dependencias no confiadas.

Durante Build and Deploy, las organizaciones deben verificar que los modelos AI y los artefactos de apoyo se originan de fuentes aprobadas y no han sido modificados inesperadamente.

Esta actividad amplía las prácticas establecidas de seguridad de la cadena de suministro de software a los modelos AI, dependencias asociadas y artefactos de liberación.

### AI Modelo e Integridad Artesanal

**Objetivo:** Asegurar que los modelos AI y los artefactos de software de soporte se verifiquen para la procedencia, integridad, autenticidad y riesgos de seguridad conocidos antes del embalaje o el despliegue.

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) establece prácticas para proteger los artefactos de software y verificar la integridad del software.

El [NIST AI SSDF Profile (SP 800-218A)](https://csrc.nist.gov/pubs/sp/800/218/a/final) aborda consideraciones de seguridad adicionales relacionadas con el desarrollo e integración del modelo AI.

El [Proyecto de firma de modelos OpenSSF](https://openssf.org/projects/model-signing/) proporciona capacidades de código abierto para la firma y verificación de artefactos modelo AI.

Para los equipos de DevOps, la verificación del modelo debe convertirse en una actividad automatizada de CI/CD similar a la verificación de la firma de contenedores, el escaneo de dependencia y la validación de artefactos de software.

Las firmas modelo y las compruebas ayudan a establecer la integridad del artefacto, pero no prueban de forma independiente que un modelo está libre de comportamientos maliciosos o vulnerabilidades.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST SSDF PS.2; OWASP LLM03 | Verificación de la procedencia modelo | Verificar el origen modelo, la fuente de distribución aprobada, la versión y los registros de procedencia asociados antes del uso. | [Firma del modelo OpenSSF](https://openssf.org/projects/model-signing/), [en](https://in-toto.io/) |
| NIST SSDF PS.2 | Integridad del modelo críptico | Validar los hashes criptográficos o firmas para detectar modificaciones no autorizadas a los artefactos modelo. | [Firma del modelo OpenSSF](https://openssf.org/projects/model-signing/), [Sigstore Cosign](https://github.com/sigstore/cosign) |
| NIST SSDF PW.4; OWASP LLM03 | Seguridad del archivo modelo | Scan apoyó formatos de modelo AI para contenido serializado potencialmente malicioso y mecanismos de carga inseguros. | [ModelScan](https://github.com/protectai/modelscan) |
| NIST SSDF PW.4, PW.7 | Análisis modelo de vulnerabilidad a la dependencia | Marcos de exploración, bibliotecas, contenedores y componentes de software de apoyo para vulnerabilidades conocidas. | [Trivy](https://github.com/aquasecurity/trivy), [OSV-Scanner](https://github.com/google/osv-scanner) |
| NIST SSDF PS.3 | Modelo e inventario de dependencia | Registro de identificadores modelo, versiones, fuentes aprobadas y dependencias de software de apoyo. | [Syft](https://github.com/anchore/syft), [CycloneDX](https://cyclonedx.org/) |
| NIST SSDF PS.2, PS.3 | Trazabilidad de la versión modelo | Versiones modelo asociadas y artefactos aprobados con los registros de la versión de aplicaciones. | [DVC](https://dvc.org/), [Git LFS](https://git-lfs.com/) |
| NIST SSDF PS.2 | Construir la procedencia y las certificaciones | Generar y preservar registros de procedencia identificando cómo se construyeron y verificaron los artefactos. | [SLSA](https://slsa.dev/), [en](https://in-toto.io/) |
| NIST SSDF PO.1, PS.2 | Políticas de admisión de artefactos | Evitar que el modelo y los artefactos de software no aprobados o no verificados procedan al despliegue. | [Kyverno](https://kyverno.io/), [Agente de política abierta](https://www.openpolicyagent.org/) |

*La verificación de firmas establece propiedades del artefacto y su origen, mientras que las evaluaciones conductuales y el análisis de vulnerabilidad evalúan diferentes riesgos de seguridad.*

#### Pruebas de seguridad esperadas

- Inventario de modelos AI aprobados y versiones de artefactos.
- Registros modelo de procedencia y verificación de fuentes.
- Resultados de verificación modelo y verificación de firmas.
- Modelo de informes de análisis de seguridad de archivos.
- Informes de vulnerabilidad de dependencia del software.
- Inventarios de componentes de modelo y software.
- Construir certificados de procedencia y liberación.
- Registros de artefactos modelo aprobados y rechazados.
- Resultado de la aplicación de las políticas de despliegue.
- Relaciones razonables entre artefactos modelo y liberaciones de aplicaciones.

These artifacts provide evidence that AI model integrity and provenance are evaluate before deployment.

Deben mantenerse registros de modelos verificados para la gestión de inventarios después del despliegue, el análisis de la vulnerabilidad y la investigación de incidentes.

## Recursos adicionales

- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [Firma del modelo OpenSSF](https://openssf.org/projects/model-signing/)
- [SLSA](https://slsa.dev/)
- [Sigstore](https://www.sigstore.dev/)
- [CycloneDX](https://cyclonedx.org/)
