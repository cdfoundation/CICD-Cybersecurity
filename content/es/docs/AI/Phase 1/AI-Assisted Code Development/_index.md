---
title: "AI-Assisted Code Development"
linkTitle: "AI-Assisted Code Development"
description: "Garantizar el código generado por AI mediante prácticas de desarrollo seguras, escaneado automatizado de seguridad, validación de dependencia y revisión humana."
weight: 100
type: docs
---

## Desarrollo de códigos consistentes en AI - Código y Prebuild

Asegurar el código generado por AI durante el desarrollo del software

La inteligencia artificial se utiliza cada vez más para generar código de aplicación, recomendar dependencias, crear archivos de configuración y automatizar tareas de desarrollo de software. Si bien el desarrollo asistido por AI puede acelerar la entrega, el código generado puede introducir vulnerabilidades de seguridad, patrones de codificación inseguras, dependencias obsoletas, credenciales expuestas o problemas de concesión de licencias.

Durante el Código y Prebuild, las organizaciones deben aplicar prácticas de desarrollo seguras establecidas a todos los códigos y cambios generados por AI. Los auxiliares de codificación de IA y los agentes de desarrollo autónomos deben funcionar dentro de límites de seguridad definidos, y su producción debe estar sujeta a los mismos requisitos de seguridad que el código de escritura humana.

Esta actividad se centra en la identificación y prevención de vulnerabilidades de seguridad antes de que los cambios generados por IA entren en los repositorios de código fuente de confianza o procedan a través del pipeline de construcción CI/CD.

Mapa de actividades NIST Secure Software Development Framework (SSDF), el perfil AI SSDF (NIST SP 800-218A), y la orientación de seguridad del OWASP a las prácticas de CI/CD viables y a los instrumentos de código abierto sugeridos, son ilustrativos y no están encomendados por estos marcos.

### AI-Assisted Code Development

**Objetivo:** Ensure AI-generated code is reviewed, testing, and validated for security vulnerabilities, unsafe dependencies, exposed secrets, and licensing risks before being incorporated into the software delivery pipeline.

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) establece prácticas seguras de codificación, revisión de códigos, análisis de vulnerabilidad y verificación de software que se aplican tanto al software humano escrito como al software generado por IA.

[NIST SP 800-218A, el perfil AI SSDF](https://csrc.nist.gov/pubs/sp/800/218/a/final), amplía estas prácticas para abordar consideraciones de seguridad adicionales relacionadas con el desarrollo de la IA.

El código generado por AI no debe ser tratado como inherentemente seguro o confiable simplemente porque fue producido por un sistema automatizado. Los equipos de desarrollo siguen siendo responsables de verificar que el código generado cumple con sus requisitos de seguridad.

Para los equipos de DevOps, los cambios generados por IA deben incorporarse en la gestión de código fuente existente, el examen por pares, el análisis estático, el análisis de dependencia y los flujos de trabajo de gestión de la vulnerabilidad. Los controles de seguridad automatizados deben identificar posibles debilidades antes de que se fusione el código, mientras que las políticas deben evitar que los agentes de inteligencia artificial evalúen los exámenes requeridos o las puertas de seguridad.

Debe prestarse especial atención a dependencias generadas, uso inseguro de API, lógica de autenticación y autorización, manejo de secretos y cambios en configuraciones sensibles a la seguridad.

El desarrollo asistido por AI debería acelerar las actividades de codificación sin debilitar los controles establecidos de desarrollo de programas informáticos seguros.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST SSDF PW.5 | Prácticas de codificación seguras | Aplicar normas de codificación seguras al código generado por AI e identificar patrones de codificación inseguras antes de que se acepten los cambios. | [Semgrep](https://github.com/semgrep/semgrep), [Bandido](https://github.com/PyCQA/bandit) |
| NIST SSDF PW.7 | Examen y análisis del Código | Exigir revisión por pares y análisis automatizado de seguridad del código generado por AI antes de fusionar los cambios en las ramas protegidas. | [Semgrep](https://github.com/semgrep/semgrep), [SonarQube Community Build](https://www.sonarsource.com/open-source-editions/sonarqube-community-edition/) |
| NIST SSDF PW.8 | Pruebas de seguridad | Realizar pruebas de seguridad automatizadas y validar funcionalidad generada contra requisitos de seguridad definidos. | [OWASP ZAP](https://www.zaproxy.org/), [pytest](https://pytest.org/) |
| NIST SSDF PW.4, PW.7 | Examen de la dependencia de terceros | Identificar dependencias recién introducidas, escanear vulnerabilidades conocidas y revisar paquetes no aprobados o anticuados. | [OSV-Scanner](https://github.com/google/osv-scanner), [Trivy](https://github.com/aquasecurity/trivy) |
| NIST SSDF PW.5, PW.7 | Detección de secretos | Detectar credenciales codificadas, claves de API, fichas e información confidencial introducida por código o configuraciones generados por AI. | [Gitleaks](https://github.com/gitleaks/gitleaks), [detect-secrets](https://github.com/Yelp/detect-secrets) |
| NIST SSDF PO.1, PO.4 | Políticas de seguridad para el desarrollo | Establecer políticas que requieran revisión, aprobación y validación de los cambios generados por la IA antes de la integración. | [Agente de política abierta](https://www.openpolicyagent.org/), [Confeso](https://www.conftest.dev/) |
| NIST SSDF PS.3 | Inventario del componente de software | Seguimiento de las dependencias introducidas por código generado por AI y mantenimiento de registros de componentes para el análisis de vulnerabilidad. | [Syft](https://github.com/anchore/syft), [CycloneDX](https://cyclonedx.org/) |
| NIST SSDF PW.4 | Licencias y diligencia debida de dependencia | Examinar paquetes de terceros y obligaciones de licencia asociadas con código generado y dependencias recién introducidas. | [ScanCode Toolkit](https://github.com/aboutcode-org/scancode-toolkit), [ORT](https://github.com/oss-review-toolkit/ort) |
| NIST SP 800-218A; NIST SSDF PO.3, PW.7 | Rendición de la rendición de cuentas en materia de desarrollo | Definir la responsabilidad por los cambios generados por la AI y asegurar que las contribuciones automatizadas sigan sujetas a las políticas establecidas de revisión y autorización del depósito. | [Agente de política abierta](https://www.openpolicyagent.org/), [Semgrep](https://github.com/semgrep/semgrep) |

*Las referencias marco identifican las prácticas de seguridad relevantes. La selección y la implementación de herramientas dependen del entorno de desarrollo y de los requisitos de seguridad de la organización.*

#### Pruebas de seguridad esperadas

- Se documentan requisitos de codificación seguros aplicables al código generado por AI.
- Registros de revisiones y aprobaciones de código para cambios generados por AI.
- Resultados de las pruebas de seguridad de aplicación estática.
- Informes de análisis de vulnerabilidad de dependencia.
- Resultados de detección de secretos y registros de remediación.
- Resultados de ejecución y validación de pruebas automatizados.
- Inventarios del componente de software que identifican las dependencias introducidas.
- Informes de análisis de licencias para el software de terceros aplicable.
- Registros de la aplicación de la política de seguridad y cambios rechazados.
- Traceable pull requests linking generated changes to review and validation outcomes.

Estos artefactos proporcionan pruebas de que el desarrollo asistido por AI sigue las prácticas establecidas de desarrollo de software seguro y que el código generado se evalúa antes de entrar en el proceso de construcción y despliegue.

Las conclusiones de seguridad identificadas durante la fase 1 deben resolverse o documentarse adecuadamente antes de que los cambios afectados procedan a la fase 2: Construir y Despliegar.

## Recursos adicionales

- [NIST Secure Software Development Framework (SP 800-218)](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI SSDF Profile (SP 800-218A)](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/)
- [Las mejores prácticas de OpenSSF](https://bestpractices.coreinfrastructure.org/)
- [Herramienta de Seguridad OpenSSF](https://openssf.org/)
