---
title: "Producir software seguro (PW)"
linkTitle: "Producir software seguro (PW)"
weight: 7
layout: docs
description: >
 Producir software seguro (PW) Tareas de la fase 2

---

<span id="23-producir-software-bien-asegurado-pw-para-las-tareas-de-build-y-deploy"></span>

### Producir software seguro (PW) for Build and Deploy Tasks

Las organizaciones deben producir software bien protegido con vulnerabilidades mínimas de seguridad en sus versiones.

<br>

**PW.1**

<strong>Software de diseño para cumplir con los requisitos de seguridad y Mitigate Riesgos de Seguridad: </strong> Identificar y evaluar los requisitos de seguridad para el software; determinar cuáles son los riesgos de seguridad que el software puede enfrentar durante el funcionamiento y cómo el diseño y la arquitectura del software deben mitigar esos riesgos; y justificar cualquier caso en que el análisis basado en riesgos indica que los requisitos de seguridad deben ser relajados o renunciados (seguro por diseño) es clave para mejorar la seguridad del software y también ayuda a mejorar la eficiencia del desarrollo.

<br>

Para satisfacer el SSDF PW.1 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque se desplaza a:

- Incrustar los controles de seguridad directamente en el proceso de construcción

- Validación de los productos de construcción (binarios, contenedores, paquetes) están endurecidos y libres de las debilidades de nivel de diseño conocidos

- Conservación de la trazabilidad de los requisitos de diseño a los artefactos desplegados

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.1.1:</strong>
        <p>Use formas de modelado de riesgos, como modelado de amenazas, modelado de ataques o mapeo de superficies de ataque para ayudar a evaluar el riesgo de seguridad para el software.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.1.2:</strong><p>Seguimiento y mantenimiento de los requisitos de seguridad del software, riesgos y decisiones de diseño.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.1.3:</strong>
        <p>Cuando proceda, construya apoyo para utilizar funciones y servicios de seguridad estandarizados (e.g., habilitar el software para integrarse con los sistemas existentes de gestión de registros, gestión de la identidad, control de acceso y gestión de la vulnerabilidad) en lugar de crear implementaciones patentadas de funciones y servicios de seguridad.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/semgrep/semgrep">Semgrep</a>
      <p> Evita que el código inseguro se envase y desplegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://aquasecurity.github.io/trivy">Trivy</a>
      <p>Garantiza que los artefactos desplegados se ajusten a las configuraciones de referencia seguras</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">Zap (Zed Attack Proxy)</a>
      <p>Ejecutar las listas de componentes aprobadas y las bases de referencia de seguridad antes del despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p>Genera SBOMs para aplicaciones desplegadas para la vigilancia en curso.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://dependencytrack.org">OWASP Dependency-Track</a>
      <p>Ejecutar las listas de componentes aprobadas y las bases de referencia de seguridad antes del despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escaneo de vulnerabilidad centrado para artefactos desplegados.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://nixos.org">Nix</a>
      <p>Garantías que construyen artefactos coinciden con el diseño aprobado por la seguridad exactamente, sin diferencias de deriva ni ambientales.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href=" https://guix.gnu.org">GNU Guix</a>
      <p>Garantiza que todos los artefactos desplegados se construyan desde un entorno rastreable y verificable que se ajuste a las bases de referencia de seguridad del diseño.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href=" https://bazel.build">Bazel</a>
      <p>Ejecute reglas de construcción seguras, previene cambios no autorizados y produce productos idénticos a través de agentes de construcción.</p>
    </td>
  <tr>
    <td>
      <a href="https://reproducible-builds.org">Marco de Construcción Reproducible</a>
      <p>Fortalece la seguridad de la cadena de suministro detectando modificaciones no autorizadas entre fuente y despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/chainguard-dev/apko">Apko (Chainguard)</a>
      <p>Implementa principios de diseño seguros como superficie mínima de ataque y selección de dependencia verificada.</p>
   </td>
 </tr>
  <tr>
    <td>
      <a href="https://www.sigstore.dev">Sigstore(Cosign,Fulcio, Rekor)</a>
      <p> Garantiza que los artefactos provienen de un proceso de construcción confiable y verificado y no han sido alterados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://notaryproject.dev">Notario</a>
      <p>Proporciona seguridad criptográfica que los artefactos desplegados son auténticos e inalterables.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://in-toto.io">In-Toto</a>
      <p>Fortalece la integridad y la rendición de cuentas en todo el oleoducto de construcción a despliegue.</p>
   </td>
 </tr>
  <tr>
    <td>
      <a href="https://theupdateframework.io">Marco de actualización (TUF)</a>
      <p>Protege la integridad de los canales de distribución de despliegue y actualización.</p>
   </td>
 </tr>
  <tr>
    <td>
      <a href="https://www.openssl.org">OpenSSL</a>
      <p>Generar y gestionar claves para la firma de artefactos de construcción. Implementar TLS/SSL para una comunicación segura entre agentes de construcción y repositorios de artefactos.</p>
   </td>
 </tr>
  <tr>
    <td>
      <a href="https://gnupg.org/">GnuPG</a>
      <p>Firme código fuente, compromete y construya salidas y verifique firmas antes de desplegar artefactos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.bouncycastle.org/">Bouncy Castle</a>
      <p>Incrustar la firma y verificación criptográficas en tuberías de construcción Java/.NET.</p>
   </td>
 </tr>
  <tr>
    <td>
      <a href="https://keylime.dev/">Keylime</a>
      <p>Validar que los entornos de despliegue satisfagan las necesidades de integridad basadas en hardware antes del despliegue.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://attest.org/">Ethereum Attestation Service (EAS)</a>
      <p>Publicar certificados criptográficos de procedencia de construcción o aprobación de despliegue y proporcionar un registro de auditoría descentralizado, a prueba de manipulación de los datos de confianza de artefactos.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://kyverno.io/">Kyverno</a>
      <p>Fortalecer políticas de diseño de despliegue seguro (por ejemplo, imágenes de base aprobadas, configuraciones no autorizadas).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openpolicyagent.org/">OPA</a>
      <p>Requisitos de diseño de seguridad a tiempo de construcción (por ejemplo, aprobación de dependencia, umbrales de CVE)Aplicar políticas coherentes desde la construcción de oleoductos hasta el tiempo de ejecución.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href=" https://spiffe.io/">SPIFFE/SPIRE</a>
      <p>Velar por que las cargas de trabajo desplegadas satisfagan las necesidades de seguridad para la autenticación mutua y la identidad de la carga de trabajo nula, a fin de crear tiempo de prueba para la integridad del despliegue.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://hermetoproject.github.io/hermeto/">Hermeto</a>
      <p>Las dependencias de pre-fijo para las construcciones herméticas, genera SBOMs, y asegura que las creaciones reproducibles con seguimiento explícito de dependencia y compruebas verificables.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-threat-dragon/">OWASP Threat Dragon</a>
       <p>Incrusta modelos de amenaza en CI/CD, asegurando que los requisitos de seguridad estén vinculados a componentes arquitectónicos antes de construir. (PW.1.1 y PW.1.2) </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-amass/">OWASP Amass</a>
      <p>Ayuda a refinar las necesidades de seguridad en torno a la exposición a la red y el inventario de activos. (Meets PW.1.1) </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://cairis.org/index.html">CAIRIS</a>
       <p>Integra los requisitos de seguridad en los modelos de sistemas, que pueden ser validados en la construcción &quot; desplegable. (Meets PW.1.1) </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://threagile.io/">Threagile</a>
        <p>Incrusta modelos de amenaza en CI/CD, asegurando que los requisitos de seguridad estén vinculados a componentes arquitectónicos antes de construir. (Meets PW.1.1)</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://open-needs.org/">Necesidades abiertas</a>
      <p>Herramienta de gestión de requisitos para definir, rastrear y validar los requisitos de seguridad. Documenta los requisitos de seguridad y los vincula a comprometer y construir productos.(PW.1.1 y PW.1.2)</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://rmtoo.florath.net/">rmtoo</a>
          <p>Herramienta de gestión de requisitos usando el control de texto y versión para trazabilidad. Soporta la trazabilidad del diseño a través de la construcción, asegurando que los requisitos se lleven a los artefactos finales.(Meets PW.1.2)</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openrmf.io/">OpenRMF® OSS</a>
      <p>Herramienta marco de cumplimiento y gestión de riesgos de código abierto para el seguimiento de RMF (NIST 800-37) controles. Los requisitos de seguridad mapa a los controles formales de cumplimiento que se pueden verificar en la construcción &quot; artefactos de despliegue &quot; . (Meets PW1.2) </p>
    </td>
  </tr>
</table>


**PW.2**

<strong>Revise el diseño de software para verificar el cumplimiento de los requisitos de seguridad e información de riesgo:</strong>Ayuda a asegurar que el software satisfaga los requisitos de seguridad y atienda satisfactoriamente la información de riesgo identificada.

<br>

Para satisfacer el SSDF PW.2 en un contexto de construcción e implementación utilizando herramientas de código abierto, el es:

- Validación de las decisiones de arquitectura de seguridad antes de desplegarse

- Revisión de los configs IaC y CI/CD para asegurar que cumplan las bases de referencia de seguridad

- Realizar reglas de diseño automáticamente en la construcción de tuberías

- Desconfiguraciones erróneas y brechas de seguridad antes de la liberación

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.2.1:</strong>
        <p>Ten (1) una persona cualificada (o personas) que no estaban involucrados con el diseño y/o (2) procesos automatizados instantáneamente en la cadena de herramientas revisan el diseño del software para confirmar y hacer cumplir que cumple con todos los requisitos de seguridad y aborda satisfactoriamente la información de riesgo identificada.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openpolicyagent.org/">OPA</a>
      <p>Puerta de cumplimiento de diseño automatizada en CI/CD</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kyverno.io/">Kyverno</a>
      <p>Validates configuraciones de implementación coinciden con la arquitectura de seguridad aprobada.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.checkov.io">Checkov</a>
      <p>Ejecute reglas de segmentación de red, requisitos de cifrado y predeterminados seguros.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kics.io">KICS (Mantener la infraestructura como código seguro)</a>
      <p>Añade la automatización de revisión IaC al proceso de construcción.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/semgrep/semgrep/">Semgrep</a>
      <p>Revisión de código automatizada para alinearse con los requisitos de diseño de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://aquasecurity.github.io/trivy">Trivy (Escaneo de Config)</a>
      <p>Config compliance verification before deploymenting.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://threatspec.org">ThreatSpec</a>
      <p>Garantiza que se apliquen los requisitos de diseño basados en modelos de amenazas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/lyft/cartography">Cartografía</a>
      <p>Verificación de arquitectura post-build/pre-deploy. Detección de las desviaciones de la arquitectura prevista.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kube-score.com">kube-score</a>
      <p>Revisión Kubernetes se manifiesta para el cumplimiento del diseño antes del despliegue.Asegura la configuración de seguridad de la cápsula coinciden con los diseños de implementación aprobados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/dependabot">Dependabot</a>
      <p>Actualización de dependencia automatizada PRs con alertas de vulnerabilidad. Ayuda a verificar las dependencias cumplen con los requisitos de seguridad (por ejemplo, sin CVEs conocido, versiones mínimas). </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openrmf.io/">OpenRMF</a>
      <p>Herramienta de seguimiento del Marco de Gestión de Riesgos Abiertos. Puede mapear los requisitos de seguridad de nivel de diseño a los controles NIST 800-53 y verificar que esos controles se implementen en los configs de construcción. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://eslint.org/">ESLint</a>
      <p>Corre en tuberías CI/CD o como gancho pre-commit para bloquear fusiones si el código viola las reglas de seguridad o arquitectura aprobadas antes de construir.</p>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escáner de vulnerabilidad impulsado por SBOM para imágenes/sistemas de ficheros. Valida que las dependencias de la construcción coinciden con las bases de referencia de seguridad y están libres de componentes no autorizados. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/quay/clair">Clair</a>
      <p>Análisis estadístico de vulnerabilidad para imágenes de contenedores. Confirma que las imágenes finales cumplen con los requisitos de seguridad de diseño antes del despliegue. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://terrasolid.com/products/terrascan/">Terrascan</a>
      <p>IaC scan and policy enforcement (OPA-based). Las fuerzas aprobaron el diseño de seguridad en Terraform, Kubernetes, Docker y AWS CloudFormation configs antes de desplegarse.  </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.gerritcodereview.com/">Gerrit</a>
      <p>Herramienta de revisión y aprobación del código. Ejecute el examen humano contra los requisitos de diseño y seguridad antes de combinarse para liberar ramas.  </p>
  </td>
  </tr>
 </table>

<br>

**PW.4**

<p><strong>Reutilizar el software existente, bien asegurado cuando es factible en lugar de duplicar la funcionalidad:</strong> Disminuir los costos del desarrollo de software, acelerar el desarrollo de software, y disminuir la probabilidad de introducir vulnerabilidades de seguridad adicionales en el software mediante la reutilización de módulos de software y servicios que ya han tenido su postura de seguridad verificada. Esto es particularmente importante para el software que implementa funcionalidad de seguridad, tales como módulos criptográficos y protocolos.</p><br>
<p> Nota: PW.3 fue trasladado a PW.4 </p>

<br>

Para satisfacer el SSDF PW.4 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque se desplaza a:

- Baking secure defaults into application code, containers, and deployment manifests

- Eliminación de características inseguras, heredadas o innecesarias de la construcción de artefactos

- Aplicación automática de los ajustes de seguridad de referencia durante el despliegue

- Hacer cumplir los estándares de endurecimiento antes de la liberación

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.4.1:</strong><p>Adquirir y mantener componentes de software bien protegidos (por ejemplo, bibliotecas de software, módulos, middleware, frameworks) de desarrolladores comerciales, de código abierto y otros desarrolladores de terceros para su uso por el software de la organización.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.4.2:</strong>
        <p>Crear y mantener componentes de software bien protegidos internamente después de los procesos de SDLC para satisfacer las necesidades comunes de desarrollo de software interno que no pueden ser mejor atendidos por componentes de software de terceros.</p>
        </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.4.3:</strong>
        <p>Movedo a PW.1.3</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.4.4:</strong>
        <p>Verifique que los componentes comerciales, de código abierto y todos los demás componentes de software de terceros cumplan con los requisitos definidos por la organización a lo largo de sus ciclos de vida.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kyverno.io">Kyverno</a>
      <p>Garantiza que los manifiestos cumplan con los defectos de referencia seguros antes del despliegue.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openpolicyagent.org/">OPA</a>
      <p>Valida las configuraciones predeterminadas cumplen los requisitos de seguridad.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.checkov.io">Checkovn</a>
      <p>Detecta y bloquea predeterminados inseguros en Terraform, Helm o CloudFormation antes de la liberación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kics.io">KICS (Mantener la infraestructura como código seguro)</a>
      <p>Validados endurecidos por defectos en la provisión de infraestructuras en la nube.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://aquasecurity.github.io/trivy">Trivy</a>
      <p>Comprobación de cumplimiento de config automatizado durante el CI/CD.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://cisecurity.org/cis-cat-lite"> CIS-CAT Lite</a>
      <p>Automatiza las pruebas de cumplimiento para predeterminados seguros.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/dev-sec">Marco de endurecimiento de DevSec</a>
      <p> Hornea por defectos endurecidos en contenedores o imágenes VM antes de la liberación.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://kube-score.com">kube-score</a>
      <p>validación previa al despliegue de predeterminados seguros en manifiestos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.open-scap.org">OpenSCAP </a>
      <p>Garantiza que las imágenes del sistema operativo desplegadas se ajusten a los defectos endurecidos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://cyclonedx.org/">CycloneDX</a>
      <p>Formato SBOM para documentar componentes/configuraciones exactas en la construcción final; ayuda a verificar los defectos seguros están presentes.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/opensbom-generator/spdx-sbom-generator">SPDX</a>
      <p>SBOM estándar para registrar todos los componentes, licencias y procedencia; puede confirmar la inclusión de dependencias endurecidas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://artifacthub.io/">ArtifactHub</a>
      <p>Catálogo de gráficos Helm verificados, operadores OLM, etc.; puede hacer cumplir el uso de paquetes curados, seguros por defecto.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://jfrog.com/community/download-artifactory-oss/">JFrog Artifactory OSS</a>
      <p>Gerente de depósito para almacenar artefactos firmados, verificados con controles de acceso.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sonatype.com/products/nexus-community-edition-download">Sonartype Nexus OSS</a>
      <p>Host artifacts and enforce policy checks before they’re promote.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://goharbor.io/">Puerto</a>
      <p>Registro de la OCI con análisis de vulnerabilidad, firma de contenidos y aplicación de políticas para imágenes.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.gitlab.com/ee/user/project/repository/signed_commits/">GitLab Signing</a>
      <p>Commit/tag para la firma en GitLab CE para la procedencia.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://codeql.github.com/">GitHub CodeQL</a>
      <p>Detecta patrones de código que violan los requisitos de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.aquasec.com/products/trivy/">AquaSec Trivy</a>
      <p>Escanea imágenes de contenedores, IaC, y configs para impagos inseguros.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/ossf/allstar">Allstar</a>
      <p>GitHub App enforcing security policies in repos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-samm/">OWASP SAMM</a>
      <p>Modelo de madurez de seguridad para guiar prácticas predeterminadas seguras.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-application-security-verification-standard/">OWASP ASVS</a>
      <p>Requisitos de seguridad de la aplicación para verificar los defectos seguros.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-defectdojo/">OWASP Defectdojo</a>
      <p>Seguimiento central de la vulnerabilidad; asegura que los problemas encontrados en las construcciones se fijan antes de la liberación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
      <p>Detecta las dependencias vulnerables conocidas en las construcciones.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://about.gitea.com/">Gitea</a>
      <p>Servicio de Git auto hospedado con apoyo de firma/policía.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://about.gitlab.com/">GitLab (Community Edition)</a>
      <p>Plataforma Git con firma, escaneo, integración de políticas CI/CD.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.pytest.org/en/stable/index.html">Pytest</a>
      <p>Pruebas automatizadas para confirmar el trabajo predeterminado.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.selenium.dev/">Selenio</a>
      <p>Automatización de prueba funcional/UI para verificar la configuración segura.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://playwright.dev/">Playwright</a>
      <p>Automatización de prueba funcional/UI para verificar la configuración segura.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">OWASP ZAP</a>
      <p>El escáner DAST para verificar los defectos de la aplicación no son explotables.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://testng.org/">TestNG</a>
      <p>	Marco de prueba Java para cheques de seguridad/funcionales</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://cucumber.io/">Cucumber</a>
      <p>Marco BDD para verificar los requisitos funcionales + de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/quay/clair">Clair</a>
      <p>Escáner de vulnerabilidad de imagen para los registros OCI.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escáner de vulnes impulsado por SBOM para construcciones e imágenes</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/PyCQA/bandit">Bandido para pitón</a>
      <p>Detecta patrones de código inseguros/defaults en Python.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://semgrep.dev/">Semgrep</a>
      <p>Encuentra patrones de violación de políticas en código.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://brakemanscanner.org/">Brakeman</a>
      <p>Detecta problemas de seguridad específicos de Rails/defaults.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://gitleaks.io/">Gitleaks</a>
      <p>Detecta secretos en código (previene la exposición de credos predeterminados).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://trufflesecurity.com/">TruffleHog</a>
      <p>Encuentra secretos en repos/history para evitar defectos inseguros.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
      <p>Detecta dependencias de conocidos vulnerabilidades en builds</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://oss-review-toolkit.github.io/ort/">OSS Toolkit de revisión (ORT)</a>
      <p>Automatiza los controles de licencia/seguridad; bloquea los componentes no compatibles.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://fossa.com/">FOSSA (Community Edition)</a>
      <p>Escaneo de licencia/dependencia; asegura el cumplimiento de las políticas predeterminadas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://scancode-toolkit.readthedocs.io/en/stable/">ScanCode Toolkit</a>
      <p>Detecta licencias, derechos de autor y metadatos de seguridad en artefactos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/tern-tools/tern">Tern</a>
      <p>Inspección de imágenes de contenedores para detalles de dependencia/componente.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://openpolicyagent.org/">Agente de política abierta (OPA)</a>
      <p>Policy-as-code for build &quot; deployed; bloques insecure defaults in configs/manifests.</p>
  </td>
  </tr>
 <tr>
    <td>
      <a href="https://github.com/kpcyrd/rebuilderd">reconstruido</a>
      <p>reconstruido verifica de forma independiente los paquetes binarios pueden reproducirse de la fuente, que es un mecanismo fuerte para la integridad/validación de componentes de terceros y para preservar/verificar pruebas de integridad de la liberación.</p>
     </td>
     </tr>

</table>

**PW.5**

<strong>Crear código fuente por Adhering to Secure Coding Practices:</strong> Disminuir el número de vulnerabilidades de seguridad en el software, y reducir los costos minimizando las vulnerabilidades introducidas durante la creación de código fuente que cumplen o superan los criterios de gravedad de la vulnerabilidad definidos por la organización.

<br>

Para satisfacer el SSDF PW.5 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque se desplaza a:

- Los artefactos de software se almacenan en depósitos seguros y controlados.

- Sólo las construcciones aprobadas y verificadas se almacenan y desplegan.

- El acceso a los depósitos es restringido y auditable.

- Los controles de venganza e integridad se aplican antes de que se acepten o despleguen artefactos.


<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.5.1:</strong>
        <p>Siga todas las prácticas de codificación seguras que sean apropiadas para los idiomas de desarrollo y el medio ambiente para satisfacer las necesidades de la organización.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://jfrog.com/community/download-artifactory-oss/">Artifactory Community Edition</a>
      <p>Actúa como el repositorio central de objetos de confianza.</p>
   </td>
  </tr>
   <tr>
    <td>
      <a href="https://www.sonatype.com/products/nexus-repository">Nexus Repository OSS</a>
      <p>Actúa como el repositorio central de objetos de confianza.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://goharbor.io">Puerto</a>
      <p>Actúa como el repositorio central de objetos de confianza.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sigstore.dev">Sigstore(Cosign,Fulcio, Rekor)</a>
      <p>Garantiza que el contenido del repositorio sea auténtico y libre de manipuladores.</p>
    </td>
  </tr>
    <tr>
      <td>
      <a href="https://quay.github.io/clair/">Clair </a>
      <p>Garantiza que los artefactos almacenados cumplan con los requisitos de vulnerabilidad antes del despliegue</p>
  </td>
  </tr>
  <tr>
      <td>
      <a href="https://in-toto.io">In-Toto</a>
      <p>Ejecute los controles de procedencia en la ingestión del repositorio.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://theupdateframework.io">Marco de actualización (TUF)</a>
      <p>Protege contra el repositorio y la actualización de la manipulación.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://notaryproject.dev">Notario (v2)</a>
      <p>Controla la ingesta de cadena de suministro y almacenamiento de artefactos internos.</p>
    </td>
  </tr>
    <tr>
    <td>
      <a href="https://tekton.dev/docs/chains">Tekton Chains </a>
      <p>Los artefactos de repositorio Ties de vuelta para asegurar tuberías de construcción.</p>
    </td>
  </tr>

  <tr>
    <td>
      <a href="https://semgrep.dev/">Semgrep</a>
      <p>	Funciona como parte del oleoducto CI para escanear automáticamente código para fallos de seguridad, violaciones de políticas y patrones inseguros antes de que se construyan artefactos. Apoya reglas como código para hacer cumplir políticas de construcción seguras.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/PyCQA/bandit">Bandido para pitón</a>
      <p>Analizador estático centrado en Python que comprueba funciones inseguras, cripto débil y problemas comunes de seguridad antes de empaquetar o desplegar.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://findbugs.sourceforge.net/">FindBugs</a>
      <p>Análisis estático de Java Legacy; se puede utilizar para marcar patrones de código inseguros conocidos antes de construir. Superado por SpotBugs.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://spotbugs.readthedocs.io/">SpotBugs</a>
      <p>Reemplazo moderno para FindBugs. Escáner de código de Java para hacer cumplir prácticas de código seguro antes de compilar artefactos finales.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sonarsource.com/open-source-editions/sonarqube-community-edition/">SonarQube</a>
      <p>Plataforma SAST integral; puede integrarse en el CI/CD para hacer cumplir las puertas de calidad, deteniendo las construcciones que fallan las reglas de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">OWASP ZAP</a>
      <p>Corresponde a aplicaciones construidas o asentadas en entornos predesplegables para detectar vulnerabilidades explotables, asegurando que no se promueva una versión insegura.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/Arachni/arachni">Arachni</a>
      <p>Escáner de vulnerabilidad de aplicación web que puede ser parte de la etapa QA de una construcción para asegurar la disponibilidad de liberación segura.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
      <p>Escaneos para dependencias con experiencia en la construcción, bloqueando versiones inseguras de ser implementadas.</p>
    </td>
  </tr>
 </table>

**PW.6**

<strong>Configurar los procesos de compilación, intérprete y construcción para mejorar la seguridad ejecutable:</strong> Disminuir el número de vulnerabilidades de seguridad en el software y reducir costos eliminando vulnerabilidades antes de que se produzcan pruebas.

<br>

Para satisfacer a SSDF PW.6 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque cambia para hacer las pruebas de seguridad continuas y automáticas para que cada constructor y cada candidato de despliegue sea evaluado en una barra de seguridad, con pruebas capturadas para las puertas de auditoría y liberación.:

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.6.1:</strong>
        <p>Utilice compilador, intérprete y construir herramientas que ofrezcan características para mejorar la seguridad ejecutable.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.6.2:</strong>
        <p>Determinar qué compiladores, intérpretes y herramientas de construcción deben ser utilizados y cómo cada uno debe configurarse, luego implementar y utilizar las configuraciones aprobadas.</p>
      </div>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/semgrep/semgrep">Semgrep</a>
      <p>SAST basado en reglas rápidas con la integración de CI.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://www.sonarsource.com/open-source-editions/sonarqube-community-edition/">SonarQube Community</a>
      <p>Calidad de código general + reglas básicas de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://bandit.readthedocs.io/en/latest/">Bandido</a>
      <p>Python SAST linters.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/golangci/golangci-lint/">Gosec</a>
      <p>Ve a los forros del SAST.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/cookpad/brakeman-linter-action">Brakeman</a>
      <p>Rails SAST linters.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://find-sec-bugs.github.io/">FindSecBugs</a>
      <p>Literaturas Java SAST.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://trivy.dev/docs/latest/guide/">Trivy</a>
      <p>Vulnerability scan images/filesystems against SBOMs.</p>
   </td>
  </tr>
   <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Vulnerability scan images/filesystems against SBOMs.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p>Generar SBOM (SPDX/CycloneDX) durante la construcción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-track/">OWASP Dependency Track</a>
      <p>Seguimiento y alerta continuo de SBOM post-build./p
    </td>
 </tr>
  <tr>
    <td>
      <a href="https://github.com/gitleaks/gitleaks">Gitleaks</a>
      <p> Block compromete/construye secretos; corre en CI y como ganchos precommitidos.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://reproducible-builds.org">Construcciones reproducibles</a>
      <p>Proporciona métodos, directrices y herramientas de apoyo para las construcciones deterministas, garantizando la integridad y verificabilidad de los productos fuente a binario.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://bazel.build">Bazel</a>
      <p>Sistema de construcción con hermética (sandboxed) ejecución y seguimiento explícito de dependencia, previniendo dependencias ocultas o no verificadas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://mesonbuild.com">Meson</a>
      <p>Sistema de construcción determinista de alta velocidad que soporta la reproducibilidad y la configuración estricta como código.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://maven.apache.org">Apache Maven</a>
      <p>Ejecuta la resolución de dependencia controlada y apoya obras reproducibles para proyectos basados en Java y JVM.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.yoctoproject.org">Proyecto Yocto</a>
      <p>Crea entornos de construcción reproducibles y controlados para imágenes de Linux incrustadas, evitando la deriva ambiental.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://source.android.com">Sistema de construcción de AOSP</a>
      <p>Utiliza las cadenas de herramientas preconstruidas y los entornos de sandboxed para construir Android seguro y reproducible.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://hermetoproject.github.io/hermeto/">Hermeto</a>
      <p>Herramienta CLI para pre-compartir dependencias para apoyar las construcciones herméticas, generando SBOMs y garantizando la construcción de contenedores aislados por red con una gestión de dependencia reproducible.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://hoppr.dev/">Hoppr</a>
      <p>Hoppr es un kit de utilidad SBOM / cadena de suministro: el procesamiento SBOM y el movimiento de los “materiales” de cadena de suministro se alinean con la colección de procedencias/mantenimiento/participación.</p>
    </td>
  </tr>
</table>

**PW.7**

<strong>Revise y/o analice el Código legible para identificar vulnerabilidades y verificar el cumplimiento de los requisitos de seguridad:</strong> Ayuda a identificar vulnerabilidades para que puedan ser corregidos antes de que el software sea liberado para prevenir la explotación. Utilizar métodos automatizados reduce el esfuerzo y los recursos necesarios para detectar vulnerabilidades. El código legible por humanos incluye código fuente, scripts y cualquier otra forma de código que una organización considere legible por humanos.

<br>

Para satisfacer a SSDF PW.7 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque se desplaza a:

- Ejecutando el escaneo automatizado de códigos en CI

- Asegurar los requisitos de revisión manual/peer se aplican antes de fusionarse para liberar ramas

- Verificar código coincide con las políticas de seguridad definidas anteriormente en PW.1 y validadas en PW.2- Capturing prueba de auditoría que se completó la revisión antes de que se promuevan los artefactos de construcción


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
      <a href="https://semgrep.dev">Semgrep</a>
      <p>Corre automáticamente en el CI antes de construir artefactos de despliegue.
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://www.sonarqube.org">SonarQube Community Edition</a>
      <p>Integra con CI/CD para hacer cumplir código limpio antes de la liberación
      </td>
  </tr>
  <tr>
    <td>
      <a href="https://codeql.github.com">CodeQL</a>
      <p>Detectar los patrones de inyección SQL, XSS o de deserialización insegura en base a código.</p>
    </td>
 </tr>
 <tr>
    <td>
      <a href="https://gitleaks.io">GitLeaks</a>
      <p>Protege contra fugas secretas en artefactos desplegados</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com">GitHub</a> y <a href="https://gitlab.com">GitLab</a>
      <p>Requiere dos revisores para cualquier cambio de código en los módulos críticos de seguridad.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.defectdojo.org">DefectoDojo</a>
      <p>Proporciona una pista de auditoría verificable para completar la revisión de la seguridad.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sigstore.dev">Sigstore Cosign</a>
      <p>Proporciona una pista de auditoría verificable para completar la revisión de la seguridad.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
      <p>Analiza continuamente las dependencias de cada construcción para nuevas CVEs. Puede funcionar en cada compromiso o noche en CI/CD.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">OWASP ZAP</a>
      <p>Puede ser automatizado en CI/CD para volver a probar entornos de estadificación para vulnerabilidades a medida que se implementa el nuevo código.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://retirejs.github.io/">Retire.js</a>
      <p>Centrado en bibliotecas JavaScript; detecta vulnerabilidades recién reveladas en paquetes frontend/back-end durante las construcciones.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://fossa.com/product/open-source-vulnerability-management">Fossa</a>
      <p>Escaneos dependencias para vulnerabilidades y cuestiones de licencia, integrando con construyes para captar nuevos hallazgos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/PyCQA/bandit">Bandido para pitón</a>
      <p>Corre en CI/CD para proyectos de Python para capturar problemas de seguridad recién introducidos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/Checkmarx/kics">Checkmarx KICS</a>
      <p>Detectar Vulnerabilidades Conocidas – Compara los componentes y configuraciones de IaC contra las mejores prácticas de seguridad conocidas y los marcos de cumplimiento (CIS Benchmarks, NIST, PCI-DSS).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/danmar/cppcheck">Cppcheck para C++</a>
      <p>Re-scans C/C++ código después de cada compilación para asegurar que no se introduzcan nuevos problemas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/find-sec-bugs/find-sec-bugs">FindSecBugs</a>
      <p>Extensión a SpotBugs que captura fallos de seguridad en Java bytecode continuamente durante el ciclo de construcción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://codeql.github.com/">GitHub CodeQL</a>
      <p>Realiza consultas de seguridad continuas en el código con cada solicitud de tirada o escaneo programado.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://pmd.github.io/">PMD</a>
      <p>Ejecuta la calidad del código y las reglas de seguridad en cada commit/build.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://spotbugs.github.io/">SpotBugs</a>
      <p>Análisis estático de Java integrado en el oleoducto de construcción para la detección continua de la vulnerabilidad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://danger.systems/js/">Danger JS</a>
      <p>Automatiza las reglas de revisión de PR relacionadas con la seguridad, evitando que el código inseguro se fusione.</p>
  </td>
  </tr>
 </table>

<br>


**PW.8**

<strong>Probar Código ejecutable para identificar vulnerabilidades y verificar el cumplimiento de los requisitos de seguridad:</strong> Ayuda a identificar vulnerabilidades para que puedan ser corregidos antes de que el software sea liberado para prevenir la explotación. Usando métodos automatizados reduce el esfuerzo y los recursos necesarios para detectar vulnerabilidades y mejora la trazabilidad y repetibilidad. El código ejecutable incluye binarios, ejecutados directamente portecode y código fuente,
y cualquier otra forma de código que una organización considere ejecutable.

<br>

Para satisfacer la PW.8 del SSDF en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Realización de pruebas de seguridad contra el artefacto final en entornos de estancamiento o de despliegue previo

- Validación de la configuración de tiempo de ejecución, dependencias y permisos del artefacto

- Asegurar el cumplimiento de las bases de referencia de seguridad a nivel ejecutable

- Capturing evidence of artifact test results for compliance gates

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="8">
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
      <a href="https://trivy.dev/docs/latest/guide/">Trivy</a>
      <p>Ejecutar como un paso de CI después de la construcción de imagen, antes de empujar al registro</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Confirma que el ejecutable final cumple con los umbrales de vulnerabilidad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p> Feeds SBOM into SCA tools like Dependency-Track for ongoing monitoring</p>
  <tr>
    <td>
      <a href="https://www.open-scap.org/features/standards/">OpenSCAP</a>
      <p>Garantiza que el artefacto final coincida con los requisitos de configuración seguros.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://cisecurity.org/cis-cat-lite">CIS-CAT Lite</a>
      <p>Paso de aplicación de las bases de referencia antes de la promoción a la producción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">Zap (Zed Attack Proxy)</a>
      <p>Pruebas de seguridad de tiempo de ejecución previas a la liberación.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://in-toto.io"> In-toto</a> + <a href=" https://www.sigstore.dev">Sigstore Cosign Attestations</a>
      <p>Proporciona pruebas verificables de cumplimiento y auditorías.</p>
  </td>
  </tr>
</table>


**PW.9**

<strong>Configurar software para tener configuraciones seguras por defecto: </strong> Ayudar a mejorar la seguridad del software en el momento de la instalación para reducir la probabilidad de que el software se despliegue con ajustes de seguridad débiles, lo que pone en mayor riesgo de compromiso.

<br>

Para satisfacer el SSDF PW.9 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque se desplaza a:

- Insertar configs seguros en las imágenes de contenedores, binarios e IaC

- Eliminación de características inseguras o no utilizadas antes del embalaje

- Aplicación de las bases de referencia de seguridad (CIS, STIG, NIST) en el proceso de construcción

- Validación de esos defectos como parte de CI/CD

- Evitar que los defectos inseguros se deslicen en los candidatos a la liberación

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="11">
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
      <a href="https://github.com/dev-sec">Marco de endurecimiento de DevSec</a>
      <p>Automatiza el endurecimiento de base durante la creación de imagen.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/chainguard-dev/apko">Chainguard Apko</a>
      <p> Produce imágenes de contenedores seguras por defecto.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href=" https://aquasecurity.github.io/trivy/"> Trivy</a>
      <p>Puerta de la CI para bloquear los defectos inseguros de ser construido/desplegado.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.checkov.io">Checkov</a>
      <p>Evita que los impagos inseguros de IaC alcancen el despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kics.io"> KICS</a>
      <p>Evita que los impagos inseguros de IaC alcancen el despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.open-scap.org/">OpenSCAP</a>
      <p>Produce evidencia de cumplimiento antes de la promoción de artefactos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sigstore.dev">Sigstore Cosign</a> + <a href="https://in-toto.io">In-Toto</a>
      <p>Garantiza que sólo se pueden desplegar artefactos endurecidos y verificados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://cisecurity.org/cis-cat-lite/">CIS-CAT Lite</a>
      <p>Verificar los defectos endurecidos coinciden con los requisitos de CIS antes de la liberación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kyverno.io"> Kyverno</a>
      <p>Aplicación de políticas para los manifiestos y los configs en el tiempo de construcción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openpolicyagent.org/">OPA Conftest</a>
      <p>Codifica los defectos seguros como políticas de CI/CD ejecutables.</p>
    </td>
  </tr>
</table>
