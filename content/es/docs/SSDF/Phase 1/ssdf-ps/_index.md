---
title: "Proteger el software (PS)"
linkTitle: "Proteger el software (PS)"
weight: 6
layout: docs
description: >
 Proteger el software (PS) Tareas de fase 1

---

<span id="12-tareas-de-proteger-el-software-ps-para-código-y-precompilación"></span>

## Proteger el software (PS) Tareas para Código y Prebuild

Las organizaciones deben proteger a todos los componentes de su software de la manipulación y el acceso no autorizado.

<br>

<span id="ps1-proteger-todas-las-formas-de-código-contra-el-acceso-no-autorizado-y-la-manipulación"></span>

### PS.1: Proteger todas las formas de código de acceso no autorizado y tamizado

Ayuda a prevenir cambios no autorizados en el código, tanto inadvertidos como intencionales, que podrían eludir o negar las características de seguridad previstas del software.
Para el código que no está destinado a ser accesible públicamente, esto ayuda a prevenir el robo del software y puede hacer que sea más difícil o que consume mucho tiempo para que los atacantes encuentren vulnerabilidades en el software.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="30">
      <strong>PS.1.1:</strong>
      <p>
        Almacene todas las formas de código – incluyendo código fuente, código ejecutable y configuración-como-código – basado en el principio de mínimo privilegio para que sólo el personal autorizado, herramientas, servicios, etc. tengan acceso.
      </p>
      <div style="height: 16px"></div>
      <p style="font-style: italic">
        Almacene todo el código fuente y el código de configuración en un repositorio de código, y restrinja el acceso a él basado en la naturaleza del código. Por ejemplo, el código de código abierto destinado al acceso público puede necesitar su integridad y disponibilidad protegida; otro código también puede necesitar su confidencialidad protegida.
      </p>
    </td>
    <td>
      <a href="https://github.com/">GitHub</a><p>Proporciona un repositorio de código fuente centralizado con control de acceso, auditabilidad y cumplimiento del flujo de trabajo que apoya las prácticas de SSDF para la gestión segura de códigos y el control de cambio.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://gitlab.com/">GitLab</a><p>Proporciona un control integrado de fuentes, CI/CD y flujos de trabajo de seguridad que permiten la gobernanza, trazabilidad y procesos de desarrollo seguros ajustados por el SSDF.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://bitbucket.org/">Bitbucket</a><p>Apoya el SSDF mediante la gestión del código fuente con acceso basado en el papel, las opciones de integridad y los flujos de trabajo obligatorios de revisión.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://sourceforge.net/">Fuente</a><p>Organiza y distribuye proyectos de código abierto con control de versiones y gestión de versiones que respaldan los requisitos de SSDF para la procedencia de códigos y la transparencia.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://subversion.apache.org/">Subversion</a><p>Proporciona un control centralizado de versiones que permite las prácticas de SSDF para el seguimiento de cambios, las rutas de auditoría y el acceso controlado al código fuente.</p>
    </td>
  </tr>
  <tr>
     <td>
      <a href="https://git-scm.com/">Git</a><p>Permite que la historia, la trazabilidad y los flujos de trabajo de desarrollo distribuidos sean fundamentales para la integridad y la rendición de cuentas de las fuentes del SSDF.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://gitbucket.github.io/">GitBucket</a><p>Ofrece un repositorio basado en Git con control de acceso y funciones de colaboración que apoyan la gobernanza del desarrollo segura del SSDF.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://gitea.com/">Gitea</a><p>Proporciona repositorios Git ligeros y auto hospedados que soportan los requisitos SSDF para la gestión y auditabilidad de fuentes controladas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://gittuf.dev/">gittuf</a><p>Fortalece el cumplimiento del SSDF mediante la aplicación de políticas criptográficas y metadatos fiduciarios verificables sobre los repositorios Git y los flujos de trabajo.</p>
    </td>
  </tr>
  <tr>
  <td>
      <a href="https://docs.github.com/en/authentication/managing-commit-signature-verification/signing-commits">GitHub Signing Commits</a><p>Garantiza la integridad de la fuente alineada por SSDF verificando criptográficamente la identidad de los autores del compromiso.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sigstore.dev/">Sigstore</a><p>Permite la verificación de artefactos alineados por SSDF a través de registros criptográficos sin llave y auditables y de transparencia.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners/">Github CODEOWNERS</a><p>Ejecute la separación de funciones y la rendición de cuentas del SSDF exigiendo a los propietarios designados que revisen y aprueben los cambios de código.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/features/code-review">GitHub Code Review</a><p>Apoya el desarrollo seguro del SSDF mediante la ejecución de exámenes entre pares, controles de políticas y puertas de aprobación antes de la integración de códigos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.gitlab.com/user/project/codeowners/">Gitlab CODEOWNERS</a><p>Ejecuta la asignación de responsabilidades del SSDF mediante cambios automáticamente en los revisores responsables.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.gitlab.com/development/code_review/">Directrices de revisión del Código de Gitlab</a><P>Establece normas de revisión alineadas por el SSDF que reducen los defectos y los riesgos de seguridad antes de fundir código.</p>
    </td>
  </tr>
</table>

<br>

<span id="ps2-proporcionar-un-mecanismo-para-verificar-la-integridad-del-software-lanzado"></span>

### PS.2 Proporcionar un mecanismo para verificar la integridad de la liberación de software

Ayuda a los compradores de software asegurar que el software que adquieren es legítimo y no ha sido manipulado.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="10">
      <strong>PS.2.1:</strong>
      <p>
        Ponga a disposición de los compradores de software información de verificación de la integridad de software.
      </p>
      <div style="height: 16px"></div>
      <p style="font-style: italic">
        Post cryptographic hashes for release files on a well-secured website.
      </p>
    </td>
    <td>
      <a href="https://infra.apache.org/release-signing.html">Apache Infrastructure Signing Releases</a><p>Soporta a SSDF asegurando que los lanzamientos de software de Apache sean criptográficos y verificables, estableciendo la procedencia de confianza y protegiendo contra artefactos de distribución manipulados.</p>
    </td>
  <tr>
    <td>
      <a href="https://www.openpgp.org/">OpenPGP</a><p>Proporciona mecanismos criptográficos alineados por SSDF para firmar y verificar códigos y artefactos para garantizar la autenticidad, integridad y no repudiación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.gnupg.org/">La Guardia de Privacidad de GNU</a><p>Implementa normas OpenPGP para permitir prácticas SSDF para firmar código fuente, compromete y libera con identidad de desarrollador verificable.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://letsencrypt.org/">Encriptemos</a><p>Soporta la entrega segura de SSDF mediante la emisión de certificados TLS gratuitos y automatizados que protegen los canales de distribución de software y los servicios de desarrolladores de intercepción y manipulación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.ejbca.org/">EJBCA Community</a><p>Permite el cumplimiento de SSDF proporcionando un PKI de código abierto para la gestión de certificados utilizados para autenticar desarrolladores, sistemas y artefactos de software.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.dogtagpki.org/">Sistema de certificados de Dogtag</a><p>Apoya los requisitos de confianza e identidad de SSDF mediante la emisión y gestión de certificados digitales para la firma segura de software y la autenticación de infraestructura.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openxpki.org/">OpenXPKI</a><p>Proporciona la gestión del ciclo de vida de certificados alineados por SSDF para establecer, auditar y hacer cumplir la confianza en todo el desarrollo del software y los pipelines de liberación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://smallstep.com/product/team/devops/index.html/">Step-CA</a><p>Permite la automatización SSDF de la identidad criptográfica mediante la emisión de certificados de corta duración para desarrolladores, sistemas CI/CD y flujos de trabajo de firma de software.</p>
    </td>
  </tr>
</table>

<br>

<span id="ps3-archivar-y-proteger-cada-versión-de-software"></span>

### PS.3 Archivo y protección de cada lanzamiento de software

Preserve lanzamientos de software para ayudar a identificar, analizar y eliminar vulnerabilidades descubiertas en el software después de la liberación.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>

  <tr>
    <td rowspan="28">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PS.3.1:</strong>
        <p>
          Archivo seguro de los archivos necesarios y datos de soporte (por ejemplo, información de verificación de la integridad, datos de procedencia) para ser retenido para cada lanzamiento de software.
        </p>
        <div style="height: 16px"></div>
        <p style="font-style: italic">
          Almacene los archivos de liberación, las imágenes asociadas, etc. en los repositorios siguiendo la política establecida de la organización. Permita el acceso sólo lectura a ellos por el personal necesario y sin acceso de nadie más.
        </p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PS.3.2:</strong>
        <p>
          Recopilar, salvaguardar, mantener y compartir datos de procedencia para todos los componentes de cada lanzamiento de software (por ejemplo, en un proyecto de ley de software de materiales (SBOM)).
        </p>
        <div style="height: 16px"></div>
        <p style="font-style: italic">
          Poner los datos de procedencia a disposición de los compradores de software de acuerdo con las políticas de la organización, preferiblemente utilizando formatos basados en estándares.
        </p>
      </div>
    </td>
    <td>
      <a href="https://docs.github.com/en/get-started/learning-about-github/access-permissions-on-github/">Permisos de acceso en GitHub</a><p>Ejecute el control de acceso basado en el papel de SSDF restringiendo quién puede ver, modificar o administrar los repositorios de código fuente.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.gitlab.com/user/permissions/">GitLab Roles and Permissions</a><p>Apoya la gobernanza del SSDF definiendo funciones granulares que imponen menos privilegios y separación de funciones en todo el SDLC.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.github.com/en/organizations/managing-user-access-to-your-organizations-repositories/managing-repository-roles/repository-roles-for-an-organization/">Funciones del repositorio GitHub para una organización</a><p>Implementa controles organizativos del SSDF estandarizando niveles de permisos en equipos y repositorios.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.gitlab.com/user/permissions/">GitLab Roles and Permissions</a><p>Implementa controles organizativos del SSDF estandarizando niveles de permisos en equipos y repositorios.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io/">Ortelius</a><p>Extende los controles SSDF más allá del código fuente mediante la aplicación del acceso, la trazabilidad y la rendición de cuentas sobre el software desplegado, las SBOM y los metadatos en el medio ambiente en vivo a través de un gemelo digital centrado en el despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/aetheris-ai/aibom-generator/">AI SBOM Generator</a><p>Soporta a SSDF generando y manteniendo automáticamente proyectos de software precisos de materiales que mejoran la visibilidad de los componentes y la trazabilidad de la vulnerabilidad en todo el SDLC.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://cyclonedx.org/">CycloneDX</a><p>Permite la transparencia de los componentes alineados por el SSDF proporcionando un formato SBOM estandarizado optimizado para la seguridad, integridad y análisis de riesgos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/usnistgov/swid-tools/">Identificación de software (SWID) Herramientas de etiquetado y utilidades</a><p>Support SSDF practices by uniquely identifying installed software components to enable asset inventory, provenance tracking, and vulnerability correlation.</p>
  </tr>
  <tr>
    <td>
      <a href="https://spdx.dev/">SPDX</a><p>Proporciona un estándar compatible con SSDF para documentar componentes de software, licencias y relaciones para apoyar la transparencia y el cumplimiento de la cadena de suministro.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://openssf.org/projects/bomctl/">bomctl</a><p>Apoya el consumo SSDF SBOM validando, consultando y administrando SBOMs a lo largo de los flujos de trabajo de construcción y liberación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a><p>Permite la detección de la vulnerabilidad del SSDF identificando CVEs conocidos en dependencias de terceros durante el desarrollo y la construcción de fases.</p>
    </td></tr>
  <tr>
    <td>
      <a href="https://dependencytrack.org/">Dependencia-Track</a><p>Apoya la gestión del riesgo de las SSDF analizando continuamente las SBOM para supervisar las vulnerabilidades de los componentes y el cumplimiento de las políticas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://clairproject.org/">Clair</a><p>Contribuye a SSDF escaneando imágenes de contenedores para vulnerabilidades conocidas antes del despliegue.</p>
    </td>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype/">Grype</a><p>Soporta prácticas de construcción seguras SSDF detectando vulnerabilidades conocidas en imágenes de contenedores y sistemas de archivos utilizando datos SBOM.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io/">Ortelius</a><p>Extende SSDF más allá del tiempo de construcción correlacionando y agregando SBOMs, vulnerabilidades y metadatos de despliegue para identificar qué ambientes vivos están en riesgo.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://openssf.org/projects/protobom/">Protobom</a><p>Apoya la interoperabilidad de SSDF proporcionando bibliotecas y herramientas reutilizables para generar y transformar SBOMs en formatos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft/">Syft</a><p>Permite el descubrimiento del componente SSDF generando SBOMs de código fuente, contenedores y artefactos de tiempo de ejecución.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://hoppr.dev/">Hoppr</a><p>Apoya el intercambio y descubrimiento de SSDF SBOM permitiendo una distribución segura y la recuperación de artefactos SBOM.</p>
      </td>
  <tr>
    <td>
      <a href="https://github.com/tern-tools/tern/">Tern</a><p>Contribuye a la transparencia del SSDF analizando imágenes de contenedores para producir inventarios detallados de componentes y SBOMs.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://trivy.dev/">Trivy</a><p>Apoya el desarrollo seguro de SSDF escaneando vulnerabilidades, configuraciones erróneas y secretos expuestos a través de código y artefactos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/google/aoss-verifier/">aoss-verificador</a><p>Permite validar el cumplimiento de SSDF verificando la integridad y autenticidad de los artefactos de código abierto.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://sigstore.dev/">Sigstore</a><p>Apoya la procedencia de SSDF permitiendo la firma criptográficamente verificable de artefactos y SBOMs con registros de transparencia.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.tlsnotary.org/">Protocolo Notario</a><p>Contribuye a la confianza del SSDF proporcionando pruebas criptográficas de la integridad de los datos para metadatos de seguridad y dependencia recuperados externamente.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.github.com/en/actions/">GitHub Actions</a><p>Permite la automatización del SSDF incorporando controles de seguridad, generación SBOM y aplicación de políticas directamente en los flujos de trabajo del CI.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.gitlab.com/ci/">GitLab CI/CD</a>Admite tuberías seguras SSDF mediante la integración de controles de construcción, ensayo, escaneo y liberación dentro de un sistema de CI/CD gobernado.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.jenkins.io/">Jenkins</a><p>Jenkins es un servidor de automatización de código abierto, lanzado bajo la licencia MIT, con un ecosistema extensible de plugins gobernado por la comunidad Jenkins y ampliamente utilizado para implementar controles de seguridad CI/CD alineados por SSDF.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.updatecli.io/">Updatecli</a><p>Soporta la remediación de SSDF mediante la automatización de la dependencia, configuración y actualizaciones de políticas de una manera controlada y auditable.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.mend.io/renovate/">Renovar</a><p>Permite el mantenimiento seguro del SSDF actualizando automáticamente las dependencias vulnerables, preservando al mismo tiempo los controles de revisión y aprobación.</p>
    </td>
  </tr>
 </table>

<br>
