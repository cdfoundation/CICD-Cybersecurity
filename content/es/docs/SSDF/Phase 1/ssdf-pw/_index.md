---
title: "Producir software seguro (PW)"
linkTitle: "Producir software seguro (PW)"
weight: 7
layout: docs
description: >
 Producir software seguro (PW) Tareas de fase 1

---

<span id="13-producir-software-bien-asegurado-pw--tareas-de-código-y-precompilación"></span>

## Producir software seguro (PW) Tareas para Código y Prebuild

Las organizaciones deben producir software bien protegido con vulnerabilidades mínimas de seguridad en sus versiones.

<br>

**PW.1**

<strong>Software de diseño para cumplir con los requisitos de seguridad y Mitigate Riesgos de Seguridad: </strong>Identificar y evaluar los requisitos de seguridad para el software; determinar cuáles son los riesgos de seguridad que el software puede enfrentar durante el funcionamiento y cómo el diseño y la arquitectura del software deben mitigar esos riesgos; y justificar cualquier caso en que el análisis basado en riesgos indica que los requisitos de seguridad deben ser relajados o renunciados (seguro por diseño) es clave para mejorar la seguridad del software y también ayuda a mejorar la eficiencia del desarrollo.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <strong>PW.1.1:</strong>
      <p>Utilizar formas de modelado de riesgos, como el modelado de amenazas, el modelado de ataques o el mapeo de superficies de ataque, para ayudar a evaluar el riesgo de seguridad para el software.</p>
      <br>
      <strong>PW.1.2:</strong>
      <p>Seguimiento y mantenimiento de los requisitos de seguridad del software, riesgos y decisiones de diseño.</p>
      <br>
      <strong>PW.1.3:</strong>
      <p>Cuando proceda, construya apoyo para utilizar funciones y servicios de seguridad estandarizados (e.g., habilitar el software para integrarse con los sistemas existentes de gestión de registros, gestión de la identidad, control de acceso y gestión de la vulnerabilidad) en lugar de crear implementaciones patentadas de funciones y servicios de seguridad.</p>
    </td>
    <td>
      <a href="https://owasp.org/www-project-threat-dragon/">OWASP Threat Dragon</a>
      <p>Utilizado antes de la codificación para documentar componentes del sistema, flujos de datos y límites de confianza, luego enumerar amenazas y requisitos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-amass/">OWASP Amass</a>
      <p>Ayuda a definir los requisitos de seguridad mediante la identificación de dependencias externas conocidas, API o servicios con los que el código interactuará, lo que informa el modelado de amenazas y el diseño seguro.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://cairis.org/index.html">CAIRIS</a>
      <p>Ayuda a los equipos de seguridad y los desarrolladores a capturar, gestionar y rastrear los requisitos de seguridad desde el diseño inicial a través del desarrollo, asegurando la alineación de seguridad precompilada.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://threagile.io/">Threagile</a>
      <p>Permite “modificar como código” en precompilado, por lo que los requisitos de seguridad pueden ser automatizados y controlados por versiones junto con el código de aplicación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://open-needs.org/">Necesidades abiertas</a>
      <p>Centraliza y estructura requisitos de seguridad para que estén disponibles para el modelado de amenazas, los exámenes de diseño y la validación temprana.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://rmtoo.florath.net/">rmtoo</a>
      <p>Útil en la fase de diseño y planificación para mantener una lista estructurada de requisitos de seguridad y vincularlos a casos de prueba, modelos de amenazas o módulos de código, asegurando que la seguridad se aborde antes de la codificación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openrmf.io/">OpenRMF® OSS</a>
      <p>En el precompilado, puede definir los requisitos exactos de seguridad RMF que la base de código debe cumplir, incluyendo las bases de referencia de control, y vincularlas con elementos de diseño o tareas de desarrollo.</p>
    </td>
  </tr>
 </table>

<br>

**PW.2**

<strong>Revisar el diseño de software para verificar el cumplimiento de los requisitos de seguridad e información de riesgo</strong>: Ayuda a asegurar que el software satisfaga los requisitos de seguridad y atienda satisfactoriamente la información de riesgo identificada.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
        <strong>PW.2.1:</strong>
        <p>Ten (1) una persona cualificada (o personas) que no estaban involucrados con el diseño y/o (2) procesos automatizados instantáneamente en la cadena de herramientas revisan el diseño del software para confirmar y hacer cumplir que cumple con todos los requisitos de seguridad y aborda satisfactoriamente la información de riesgo identificada.
      </p>
    </td>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
      <p>Dependencias del proyecto de análisis (directo y transitivo) contra la base de datos de vulnerabilidad nacional (NVD) y otras fuentes para detectar vulnerabilidades conocidas (CVEs). Ayuda a confirmar si un componente cumple con los requisitos de seguridad antes de su inclusión.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/dependabot">Dependabot</a>
      <p>Herramienta de monitoreo y actualización de dependencia automatizada integrada con GitHub. Detecta dependencias vulnerables y crea solicitudes de tirada para actualizarlas, asegurando que solo se utilicen versiones seguras.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openrmf.io/">OpenRMF</a>
      <p>Administrar el Marco de Gestión de Riesgos (RMF) artifacts de cumplimiento, incluyendo controles NIST 800-53. Se puede utilizar para confirmar que componentes de software seleccionados cumplen las bases de referencia de control de seguridad establecidas antes de la aprobación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://eslint.org/">ESLint</a>
      <p>JavaScript/TypeScript linter que impone estándares de codificación seguros y banderas patrones de codificación inseguras antes de alcanzar la producción. Ayuda a validar que los componentes de código personalizado se alinean con requisitos de codificación seguros.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.github.com/en/code-security/concepts/code-scanning/codeql/codeql-code-scanning">GitHub CodeQL</a>
      <p>Plataforma de análisis de códigos automatizada para identificar vulnerabilidades y problemas de calidad de código en varios idiomas. Confirma que los componentes de código cumplen con las políticas de seguridad antes de la integración.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escáner de vulnerabilidad de código abierto para las imágenes de contenedores y los sistemas de archivos. Asegura que los componentes containerizzatos cumplan con los requisitos de vulnerabilidad y cumplimiento antes del despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/quay/clair">Clair</a>
      <p>Análisis estatico de vulnerabilidad para las imágenes de contenedores. Integra en CI/CD para detectar vulnerabilidades en las imágenes de base y componentes de capa antes de que sean promovidos.</p>
  </tr>
  <tr>
    <td>
      <a href="https://trivy.dev/">Trivy</a>
      <p>Escáner de vulnerabilidad integral para las imágenes de contenedores, los sistemas de archivos y los repositorios Git. Validates que los componentes seleccionados no tienen vulnerabilidades ni configuraciones erróneas conocidas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.checkov.io/">Checkov</a>
      <p>Análisis estadístico de la infraestructura como código (IaC) para detectar las configuraciones de seguridad (Terraform, Kubernetes, CloudFormation). Garantiza que los componentes del IaC cumplan las bases de referencia de seguridad definidas antes de su uso.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://terrasolid.com/products/terrascan/">Terrascan</a>
      <p>Escáner de políticas como código para Terraform, Kubernetes, Docker y otros marcos IaC. Confirma que los componentes de infraestructura cumplen con los requisitos de seguridad y cumplimiento.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.gerritcodereview.com/">Gerrit</a>
      <p>Aunque no es un escáner de vulnerabilidad, impone flujos de trabajo de revisión y aprobación humanos que pueden incluir listas de verificación de validación de requisitos de seguridad antes de la aprobación de componentes.</p>
    </td>
  </tr>
</table>

<br>

**PW.4**

Reutilizar el software existente, bien asegurado cuando sea factible en lugar de duplicar la funcionalidadAligerar los costos del desarrollo de software, acelerar el desarrollo de software, y disminuir la probabilidad de introducir vulnerabilidades de seguridad adicionales en el software mediante la reutilización de módulos de software y servicios que ya han tenido su postura de seguridad verificada. Esto es particularmente importante para el software que implementa funcionalidad de seguridad, tales como módulos criptográficos y protocolos.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.4.1:</strong>
        <p>Adquirir y mantener componentes de software bien protegidos (por ejemplo, bibliotecas de software, módulos, middleware, frameworks) de desarrolladores comerciales, de código abierto y otros desarrolladores de terceros para su uso por el software de la organización.<p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.4.2:</strong>
        <p>Crear y mantener componentes de software bien protegidos internamente después de los procesos de SDLC para satisfacer las necesidades comunes de desarrollo de software interno que no pueden ser mejor atendidos por componentes de software de terceros.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.4.3:</strong>
        <p>Movedo a PW.4.4</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.4.4:</strong>
        <p>Verifique que los componentes comerciales, de código abierto y todos los demás componentes de software de terceros cumplan con los requisitos definidos por la organización a lo largo de sus ciclos de vida.</p>
      </div>
    </td>
  </tr>
   <tr>
     <td>
      <a href="https://cyclonedx.org/">CycloneDX</a>
      <p>Generado durante la compilación/preconstruido para validar los datos de componentes contra los criterios de aceptación definidos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/opensbom-generator/spdx-sbom-generator">SPDX</a>
      <p>Se utiliza para verificar que todos los componentes cumplen con los requisitos de licencia y seguridad antes de la integración.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://artifacthub.io/">ArtifactHub</a>
      <p>Asegura que sólo los paquetes investigados, firmados y compatibles con las políticas sean fuente para las construcciones.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://jfrog.com/community/download-artifactory-oss/">JFrog Artifactory OSS</a>
      <p>Actúa como fuente controlada para los componentes que cumplen normas de seguridad definidas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sonatype.com/products/nexus-community-edition-download">Sonatype Nexus OSS</a>
      <p>Evita el uso de componentes que fallan los requisitos de seguridad o las comprobaciones de políticas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://goharbor.io/">Puerto</a>
      <p>Ejecuta las reglas que sólo escanean, firman y las imágenes compatibles con las políticas se almacenan y utilizan en las construcciones.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.gitlab.com/ee/user/project/repository/signed_commits/">GitLab Signing</a>
      <p>nforces firmó la política de compromiso en fusionar solicitudes antes de que se acepte el código.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://codeql.github.com/">GitHub CodeQL</a>
      <p>Corre en el CI para comprobar el código contra las consultas de seguridad predefinidas antes de la integración.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.aquasec.com/products/trivy/">AquaSec Trivy</a>
      <p>Fortalecer los criterios de aceptación de la seguridad (por ejemplo, no hay CVEs crítico) antes de promover componentes.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/dependabot">Dependabot</a>
      <p>Crea PRs para cumplir con las versiones de seguridad definidas por políticas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/ossf/allstar">Allstar</a>
      <p>Garantiza que los repositorios cumplan los criterios de configuración definidos antes de permitir fusiones.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-samm/">OWASP SAMM</a>
      <p>Proporciona un marco para definir las prácticas de garantía de seguridad y los objetivos de vencimiento. Ayuda a establecer criterios para asegurar los procesos de desarrollo, incluidos los controles previos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-application-security-verification-standard/">OWASP ASVS</a>
      <p>Define los requisitos detallados de verificación de seguridad para aplicaciones. Se puede utilizar como referencia para pruebas de seguridad precompiladas automáticas y manuales.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-defectdojo/">OWASP Defectdojo</a>
      <p>Vulnerability management and security test orquestation platform. Centralizes results from scanners and ensures issues are tracked against acceptance criteria.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
      <p>Dependencias del proyecto de análisis para vulnerabilidades conocidas (CVEs) y falla construye si no cumplen con los criterios.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://git-scm.com/">Git</a>
      <p>VCS que soporta la firma de compromiso y ganchos para ejecutar cheques precompilados (forro, escaneos de seguridad).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://about.gitea.com/">Gitea</a>
      <p>Ligero servicio Git auto hospedado con la aplicación de políticas de repositorio (por ejemplo, compromisos firmados, requisitos de revisión).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://about.gitlab.com/">GitLab (Community Edition)</a>
      <p>Plataforma Git con integración CI/CD para realizar controles de seguridad antes de fusionarse.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://code.visualstudio.com/">Visual Studio Code</a>
      <p>Soporta extensiones para forro, análisis de vulnerabilidad y pre-commitir la firma de códigos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://eclipseide.org/">Eclipse</a>
      <p>IDE de Java con plugins para análisis estático, análisis de dependencia y aplicación de reglas de codificación seguras.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.jetbrains.com/idea/">IDEA IntelliJ (Community Edition)</a>
      <p> IDE Java con plugins para análisis estático, codificación segura y generación SBOM.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://junit.org/">JUnit</a>
      <p>Marco de prueba de unidad Java; puede integrarse con las suites de prueba de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://nunit.org/">NUnit</a>
      <p>Marco de pruebas NET; apoya la integración con pruebas de validación de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.pytest.org/en/stable/index.html">Pytest</a>
      <p>Marco de pruebas Python; puede realizar pruebas basadas en normas de seguridad como parte de la CI.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.selenium.dev/">Selenio</a>
      <p> Herramienta de prueba del navegador automatizado; puede validar el comportamiento seguro (e.g., auth flows).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://playwright.dev/">Playwright</a>
      <p>Pruebas del navegador de extremo a extremo con soporte para escenarios centrados en la seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">OWASP ZAP</a>
      <p>Pruebas de seguridad de aplicaciones dinámicas (DAST) herramienta para encontrar problemas de seguridad en la ejecución de aplicaciones durante las etapas de prueba.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://testng.org/">TestNG</a>
      <p>Marco de prueba para Java; se integra con la automatización de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://cucumber.io/">Cucumber</a>
      <p>Marco de pruebas BDD; puede definir las pruebas de aceptación de seguridad en lenguaje simple.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://trivy.dev/docs/latest/guide/">Aqua Trivy</a>
      <p>Escanea contenedores, sistemas de archivos y repos para vulnerabilidades y configuraciones erróneas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/quay/clair">Clair</a>
      <p>Escaneo de vulnerabilidad estático para las imágenes de contenedores antes del despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escáner de vulnerabilidad para contenedores y sistemas de archivos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/PyCQA/bandit">Bandido para pitón</a>
      <p>Analizador estático específico de Python para problemas comunes de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://semgrep.dev/">Semgrep</a>
      <p>Análisis estático multilingüe usando reglas de seguridad personalizadas o predefinidas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://brakemanscanner.org/">Brakeman</a>
      <p>Analizador estático específico para vulnerabilidades de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://gitleaks.io/">Gitleaks</a>
      <p>Detecta secretos codificados duros en los repositorios de Git pre-commit o en CI.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://trufflesecurity.com/">TruffleHog</a>
      <p>Detecta secretos e información sensible en la historia del código y se compromete.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sigstore.dev/">Sigstore</a>
      <p>Marco de código abierto para la firma de artefactos de software (commits, contenedores) usando pruebas criptográficas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
      <p> Dependencias del proyecto de análisis (directo y transitivo) para CVEs conocida usando NVD y otras fuentes. Puede hacer cumplir criterios de “no vulnerabilidades críticas/altas” antes de que el edificio pase.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://oss-review-toolkit.github.io/ort/">OSS Toolkit de revisión (ORT)</a>
      <p>Garantiza que los componentes seleccionados cumplan con los criterios de licencia y seguridad antes de fusionarse en línea principal.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://fossa.com/">FOSSA (Community Edition)</a>
      <p>Puede bloquear fusiones o construcciones que violen las reglas de licencias o contengan vulnerabilidades conocidas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://scancode-toolkit.readthedocs.io/en/stable/">ScanCode Toolkit</a>
      <p>Asegura que se cumplan los criterios de concesión de licencias antes de que los componentes sean aceptados en la construcción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/tern-tools/tern">Tern</a>
      <p>Proporciona inventario de componentes para validar contra los criterios de aceptación predefinidos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://openpolicyagent.org/">Agente de política abierta (OPA)</a>
      <p>Ejecute las políticas de seguridad, cumplimiento y configuración durante las puertas del CI/CD antes de la liberación.</p>
    </td>
  </tr>
 </table>

**PW.5**
<strong>Crear código fuente por Adhering to Secure Coding Practices:</strong>
Disminuir el número de vulnerabilidades de seguridad en el software, y reducir los costos minimizando las vulnerabilidades introducidas durante la creación de código fuente que cumplen o superan los criterios de gravedad de la vulnerabilidad definidos por la organización.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <strong>PW.5.1:</strong>
      <p>
        PW.5.1 Siga todas las prácticas de codificación seguras que sean apropiadas para los idiomas y el medio ambiente del desarrollo para satisfacer las necesidades de la organización.
      </p>
    </td>
    <td>
      <a href="https://semgrep.dev/">Semgrep</a>
      <p>egrabado en CI para escanear código cambiado y bloquear se fusiona si las reglas fallan; también puede ejecutar localmente para cheques pre-commitir.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/PyCQA/bandit">Bandido para pitón</a>
      <p>Corre en precompilado para fallar los oleoductos cuando se encuentran problemas de alta perseverancia en el código Python.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://findbugs.sourceforge.net/">FindBugs</a>
      <p>Escaneo código Java antes del embalaje para encontrar vulnerabilidades y malas prácticas de codificación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://spotbugs.readthedocs.io/">SpotBugs</a>
      <p>Integrado en CI para detectar vulnerabilidades Java pre-release.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sonarsource.com/open-source-editions/sonarqube-community-edition/">SonarQube</a>
      <p>Corre en el CI para marcar problemas de seguridad antes de fusionarse; apoya puertas de calidad para la ejecución.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">OWASP ZAP</a>
      <p>Puede ejecutarse en entornos de prueba antes de la liberación de producción para capturar problemas de seguridad en tiempo de ejecución.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/Arachni/arachni">Arachni</a>
      <p>Corresponde a casos de estadificación o prueba antes del despliegue para capturar problemas explotables.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
      <p>Los bloques construyen que incluyen componentes con vulnerabilidades que superan los umbrales de gravedad.</p>
    </td>
  </tr>
</table>

<br>

**PW.6**
<strong>Configurar los procesos de compilación, intérprete y construcción para mejorar ejecutables
Seguridad: </strong> Disminuir el número de vulnerabilidades de seguridad en el software y reducir costos eliminando vulnerabilidades antes de que se produzcan pruebas.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.6.1:</strong>
        <p>Utilice compilador, intérprete y construir herramientas que ofrezcan características para mejorar la seguridad ejecutable</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.6.2:</strong>
        <p>Determinar qué compiladores, intérpretes y herramientas de construcción deben ser utilizados y cómo cada uno debe configurarse, luego implementar y utilizar las configuraciones aprobadas.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://sigstore.dev">Sigstore Cosign</a>
      <p>Firma y verifica la integridad/autenticidad del código fuente y dependencias preconstruidas antes de compilar.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://gnupg.org">GnuPG (GPG)</a>
      <p>Verifica firmas criptográficas de tarballs fuente y dependencias antes de construir.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://oss-review-toolkit.org">OSS Toolkit de revisión (ORT)</a>
      <p>Escaneos y dependencias de auditoría para cuestiones relacionadas con la concesión de licencias y la seguridad antes de que se incluyan en una compilación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://mesonbuild.com/">Meson</a>
      <p>Integrado en CI para detectar vulnerabilidades Java pre-release.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/tern-tools/tern">Tern</a>
      <p>Analiza capas de imagen de contenedores para identificar componentes de código abierto y licencias antes de utilizar como base para construcciones.</p>
    </td>
  </tr>
 <tr>
    <td>
      <a href="https://scancode-toolkit.readthedocs.io">ScanCode Toolkit</a>
      <p>Detecta licencias, derechos de autor y paquetes en código fuente antes de construir para garantizar el cumplimiento y la seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escaneo código fuente e imágenes base contenedor para vulnerabilidades conocidas antes de que se incluyan en las construcciones.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p>Genera SBOMs de código fuente y dependencias antes de construir para documentar y verificar componentes.</p>
    </td>
  </tr>
  </table>


**PW.7**

<strong>Revise y/o analice el Código legible para identificar vulnerabilidades y verificar el cumplimiento de los requisitos de seguridad:</strong> Ayuda a identificar vulnerabilidades para que puedan ser corregidos antes de que el software sea liberado para prevenir la explotación. Utilizar métodos automatizados reduce el esfuerzo y los recursos necesarios para detectar vulnerabilidades. El código legible por humanos incluye código fuente, scripts y cualquier otra forma de código que una organización considere humanreadable.


<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.7.1:</strong>
        <p>Determinar si la revisión de código (una persona mira directamente el código para encontrar problemas) y/o análisis de código (herramientas se utilizan para encontrar problemas en el código, ya sea de forma totalmente automatizada o en conjunto con una persona) debe ser utilizado, según la definición de la organización.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.7.2:</strong>
        <p>Realizar el análisis de código y/o código basado en los estándares de codificación seguros de la organización, y registrar y recortar todos los problemas descubiertos y remediaciones recomendadas en el sistema de seguimiento de flujos de trabajo del equipo de desarrollo.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
      <p>Dependencias del proyecto de análisis (por ejemplo, Maven, Npm, Python) contra el NVD para CVEs conocida antes de construir, permitiendo la pronta remediación de bibliotecas vulnerables.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">OWASP ZAP</a>
      <p>Principalmente una prueba de seguridad de aplicación dinámica (DAST) herramienta, pero en un sentido precompilado, no se utiliza generalmente — puede ser ejecutada contra el desarrollo local construye para la detección temprana de fallas. PW.7 Prebuild aplicabilidad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sonarsource.com/open-source-editions/sonarqube-community-edition/">SonarQube</a>
      <p>Realiza controles de calidad SAST y código para muchos idiomas, detectando vulnerabilidades, fallos y olores de código antes de la compilación o la integración.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://retirejs.github.io/">Retire.js</a>
      <p>Escríbenos Código JavaScript y manifiestos de paquete para bibliotecas vulnerables conocidas antes de empaquetar.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://fossa.com/product/open-source-vulnerability-management">Fossa Community Edition</a>
      <p>Realiza análisis de dependencia para temas de licencia y vulnerabilidad antes de construir. La versión comercial SaaS es patentada.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/semgrep/semgrep">Semgrep</a>
      <p>Herramienta SAST ligera y personalizable. Usa reglas para detectar problemas de seguridad y antipatrones en código fuente antes de construir.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/PyCQA/bandit">Bandido para pitón</a>
      <p>Scans Fuente de Python para problemas comunes de seguridad antes de construir (por ejemplo, uso de funciones inseguras, contraseñas codificadas).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kics.io">Checkmarx KICS</a>
      <p>Herramienta de análisis estadístico para IaC (Terraform, Kubernetes YAML, etc.) encontrar configuraciones erróneas antes del despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/danmar/cppcheck">Cppcheck para C++</a>
      <p>Análisis estadístico para la fuente C/C++ para detectar comportamientos indefinidos, problemas de memoria y fallas comunes de seguridad antes de la compilación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/find-sec-bugs/find-sec-bugs">FindSecBugs</a>
      <p>Un plugin para SpotBugs para detectar vulnerabilidades de seguridad específicas de Java antes de construir.</p>
    </td>
   <tr>
    <td>
      <a href="https://codeql.github.com/">GitHub CodeQL</a>
      <p>Realiza un análisis profundo de código semántico usando un lenguaje de consulta para detectar vulnerabilidades antes de construir. Excelente para el SAST automatizado en tuberías CI.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://pmd.github.io/">PMD</a>
      <p>Scans Java, Apex, JavaScript, XML y otros códigos para fallos, código no utilizado y posibles problemas de seguridad antes de la compilación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://spotbugs.github.io/">SpotBugs</a>
      <p>Análisis estadístico para Java bytecode; detecta patrones de fallos y vulnerabilidades potenciales Prebuild (cuando se ejecutan en archivos de clase compilados en CI antes de empaquetarse).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://danger.systems/js/">Danger JC</a>
      <p>Los automatistas obtienen cheques de solicitud — imponen las directrices de seguridad/contribución, evitan que los patrones inseguros se fusionen en código antes de construir.</p>
    </td>
  </tr>
</table>

<br>


**PW.8**

<strong>Probar Código ejecutable para identificar vulnerabilidades y verificar el cumplimiento de los requisitos de seguridad: </strong> Ayuda a identificar vulnerabilidades para que puedan ser corregidos antes de que el software sea liberado para prevenir la explotación. Utilizar métodos automatizados reduce el esfuerzo y los recursos necesarios para detectar vulnerabilidades y mejora la trazabilidad y repetibilidad. El código ejecutable incluye binarios, directamente ejecutados bytecode y código fuente, y cualquier otra forma de código que una organización considere ejecutable.


<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.8.1:</strong>
        <p>Determinar si las pruebas de código ejecutables deben realizarse para encontrar vulnerabilidades no identificadas por exámenes, análisis o pruebas anteriores y, en caso afirmativo, qué tipos de pruebas deben utilizarse.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.8.2:</strong>
        <p>Analice las pruebas, diseñe las pruebas, realice las pruebas y documente los resultados, incluyendo la grabación y triaging todos los problemas descubiertos y las remediaciones recomendadas en el sistema de seguimiento de flujos de trabajo o emisión del equipo de desarrollo.</p>
      </div>
</td>
   </tr>
   <tr>
    <td>
      <a href="https://semgrep.dev">Semgrep</a>
      <p>	Motor SAST que escanea código fuente contra las reglas de seguridad antes de construir, capturando vulnerabilidades tempranamente.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://bandit.readthedocs.io">Bandido (Python)</a>
      <p>Análisis estadístico para el código Python para encontrar problemas comunes de seguridad antes del embalaje.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://find-sec-bugs.github.io">FindSecBugs</a>
      <p>plugin de seguridad para SpotBugs para detectar vulnerabilidades en Java/Scala/Groovy code Prebuild.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="http://cppcheck.sourceforge.net">Cppcheck</a>
      <p>Análisis estadístico para C/C++ para detectar fallas de seguridad antes de construir artefactos de compilación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://pmd.github.io">PMD</a>
      <p>Análisis estático basado en reglas para Java, Apex, JavaScript y XML para vulnerabilidades y problemas de codificación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://spotbugs.github.io">SpotBugs</a>
      <p>Detección general de fallos y vulnerabilidad en código Java antes de generar salida.</p>
    </td>
  </tr>
<tr>
  <td>
    <a href="https://codeql.github.com">GitHub CodeQL</a>
    <p>Análisis de código semántico para encontrar vulnerabilidades antes de construir.</p>
  </td>
</tr>
<tr>
  <td>
    <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
    <p>Herramienta SCA que identifica las dependencias vulnerables en los manifiestos antes del embalaje.</p>
  </td>
</tr>
<tr>
  <td>
    <a href="https://retirejs.github.io/retire.js/">Retire.js</a>
    <p>Scans JavaScript and Node.js dependencies for known vulnerabilities before release.</p>
  </td>
</tr>
<tr>
  <td>
    <a href="https://github.com/anchore/grype">Grype</a>
    <p>Herramienta SSCA para escanear dependencias de código fuente e imágenes de base Prebuild para CVEs.</p>
  </td>
</tr>
<tr>
  <td>
    <a href="https://github.com/anchore/syft">Syft</a>
    <p>Genera SBOMs del código fuente antes de construir para verificar el inventario de componentes.</p>
  </td>
</tr>
<tr>
  <td>
    <a href="https://kics.io">Checkmarx KICS</a>
    <p>Escanea archivos de infraestructura como código para las configuraciones erróneas antes del despliegue.</p>
  </td>
</tr>
 <tr>
  <td>
    <a href="https://gitleaks.io">Gitleaks</a>
    <p>Busca código e historia de git para secretos antes de construir.</p>
  </td>
</tr>
<tr>
  <td>
    <a href="https://trufflesecurity.com">TruffleHog</a>
    <p>Busca código e historia de git para secretos antes de construir.</p>
  </td>
</tr>
</table>

**PW.9**

<strong>Configurar software para tener configuraciones seguras por defecto:</strong> Ayudar a mejorar la seguridad del software en el momento de la instalación para reducir la probabilidad de que el software se despliegue con ajustes de seguridad débiles, lo que pone en mayor riesgo de compromiso.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.9.1:</strong>
        <p>Definir una base de referencia segura determinando cómo configurar cada configuración que tenga un efecto en la seguridad o un entorno relacionado con la seguridad para que los ajustes por defecto sean seguros y no debiliten las funciones de seguridad proporcionadas por la plataforma, la infraestructura de red o los servicios.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.9.2:</strong>
        <p>Implementar la configuración predeterminada (o grupos de ajustes predeterminados, si son aplicables), y documentar cada configuración para los administradores de software.</p>
      </div>
</td>
   </tr>
   <tr>
    <td>
      <a href="https://kics.io">KICS (Checkmarx)</a>
      <p>Encuentra misconfiguraciones e inseguros defectos en los archivos IaC antes de construir.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openpolicyagent.org">Agente de política abierta (OPA)</a>
      <p>Motor de políticas como código para imponer reglas de configuración seguras en tuberías Prebuild.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://yamllint.readthedocs.io">Yamllint</a>
      <p>Valida los archivos de configuración YAML, asegurando la corrección de la estructura antes de nuevos controles de reglas de seguridad.</p>
    </td>
  </tr>
  </table>
