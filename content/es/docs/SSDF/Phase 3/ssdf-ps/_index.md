---
title: "Proteger el software (PS)"
linkTitle: "Proteger el software (PS)"
weight: 6
layout: docs
description: >
 Proteger el software (PS) Tareas de fase 3

---

<span id="32-proteger-el-software-ps-para-tareas-post-deploy"></span>

### Proteger el software (PS) para tareas de despliegue de puestos
Proteger el software (PS): Las organizaciones deben proteger todos los componentes de sus
software de manipulación y acceso no autorizado.

<br>

**PS.1**

<strong>Proteger todas las formas de código contra el acceso no autorizado y el tamizado </strong>: Ayuda a prevenir cambios no autorizados en el código, tanto inadvertidos como intencionales, que podrían eludir o negar las características de seguridad previstas del software. Para código que no está destinado a ser accesible públicamente, esto ayuda a prevenir el robo del software y puede hacer que sea más difícil o consumiendo tiempo para que los atacantes encuentren vulnerabilidades en el software.

<br>

Para satisfacer el SSDF PS.1 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque pasa de definir simplemente a:

- Protección de artefactos desplegados (binarios, contenedores, scripts, configs) de ser alterado en la producción

- Garantizar la integridad del código después del despliegue es verificable en cualquier momento

- Mantener almacenamiento, transporte y recuperación seguros de código y artefactos

- Mantener una pista de auditoría para todas las modificaciones y acceso

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="16">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PS.1.1:</strong>
        <p>Almacene todas las formas de código incluyendo código fuente, código ejecutable, y configuración-como-código basado en el principio de mínimo privilegio para que sólo el personal autorizado, herramientas, servicios, etc. tengan acceso.</p>
      </div>
    </td>
    <td>
      <a href="https://docs.sigstore.dev/cosign/"> Cosign Sigstore</a>
      <p>Firme y verifique imágenes de contenedores, binarios y otros artefactos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.sigstore.dev/logging/overview/">Rekor Sigstore</a>
      <p> Immutable public transparency log for signatures and metadata.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://in-toto.io">In-Toto</a>
      <p>La verificación de la cadena de suministro final a fin de garantizar que los artefactos desplegados provengan de fuentes de confianza.</p>
    </td>
  </tr>
    <tr>
    <td>
      <a href="https://www.gnupg.org/">Gnu Privacy GuardG</a>
      <p>Firme y verifique cualquier tipo de archivo, incluyendo tarballs y archivos de configuración.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://goharbor.io/">Puerto</a>
      <p> Registro de contenedores con exploración de vulnerabilidad integrada, firma de contenidos y RBAC.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/sonatype/nexus-public">Sonatype Nexus OSS</a>
      <p> Repositorio de artefacto seguro con controles de acceso.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/jfrog/charts/blob/master/stable/artifactory-oss/README.md">JFrog Artifactory OSS</a>
      <p>Gestiona depósitos binarios con permisos finos.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/Tripwire/tripwire-open-source">Tripwire OSS</a>
      <p>Monitorea el sistema de archivos para cambios no autorizados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://aide.github.io/">AIDE (Entorno de detección de intrusión avanzada) </a>
      <p>Crea una base de datos de archivos y detecta alteraciones.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://falco.org/">Falco</a>
      <p>Detecta actividad sospechosa en Kubernetes o entornos de contenedores, incluyendo cambios de archivos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://open-policy-agent.github.io/gatekeeper/website/docs/install/">Kubernetes RBAC + OPA Gatekeeper</a>
      <p>Ejecute políticas basadas en el papel para el despliegue de imágenes de contenedores.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/keycloak/keycloak">Keycloak</a>
      <p>autenticación/autorización centralizada para registros de artefactos y sistemas CI/CD.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/wazuh/wazuh">Wazuh</a>
      <p> SIEM plataforma que monitorea los registros de acceso y alertas sobre anomalías.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io">Ortelius Evidence Store</a>
      <p>Rastrea qué versión de un servicio se despliega donde, y enlaces a su SBOM firmado.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p>Genera SBOMs para artefactos desplegados para la verificación posterior.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-track/">OWASP Dependency-Track</a>
      <p>Supervisa componentes en artefactos desplegados contra alimentadores CVE.</p>
    </td>
  </tr>
</table>


**PS.2**

<strong>Proporcionar un mecanismo para verificar la integridad del software:</strong> Ayuda a los compradores de software a asegurar que el software que adquieren es legítimo y no ha sido manipulado. Haga información de verificación de integridad de software disponible para los compradores de software.

<br>

Para satisfacer el SSDF PS.2 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Mantener copias exactas de cada artefacto de liberación (binarios, contenedores, configs, SBOMs)

- Registro y publicación de datos de verificación criptográfica (firmas, hashes, attestaciones)

- Asegurar a los compradores puede confirmar que lo que han coincidido con la liberación oficial de confianza

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="17">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PS.2.1:</strong>
        <p>Ponga a disposición de los compradores de software información de verificación de la integridad de software.</p>
      </div>
    </td>
    <td>
      <a href="https://goharbor.io/">Puerto</a>
      <p>Registro de contenedores con políticas de retención de imágenes, RBAC y confianza en contenidos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sonatype/nexus-public">Sonatype Nexus OSS</a>
      <p>Repositorio de artefactos para almacenar binarios y dependencias.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/jfrog/charts/blob/master/stable/artifactory-oss/README.md">JFrog Artifactory OSS</a>
      <p>Gestión binaria con control de retención y acceso.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/">GitHub</a>
      <p>Tag and store release binaries, SBOMs, and checksums.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/cosign">Sigstore cosignia</a>
      <p>Firme y verifique imágenes de contenedores, SBOMs y otros artefactos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/rekor">Sigstore Rekor</a>
      <p>Immutable transparency log for all signed artifacts and metadata.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.gnupg.org/">Gnu Privacy Guard</a>
      <p>Firme y verifique los archivos de tarballs, binarios o SBOM.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://in-toto.io/">In-Toto</a>
      <p>Proveer la verificación de la procedencia final a fin de construcción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io/">Ortelius</a>
      <p>Mapas desplegó servicios en versiones específicas y sus SBOM.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p>Genera SBOMs de artefactos desplegados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://hoppr.dev/">Hoppr</a>
      <p>Hoppr es un kit de utilidad SBOM / cadena de suministro: el procesamiento SBOM y el movimiento de los “materiales” de cadena de suministro se alinean con la colección de procedencias/mantenimiento/participación.</p>
     </td>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-track/">OWASP Dependency-Track</a>
      <p>Monitorea continuamente SBOMs para nuevas CVEs en liberaciones conservadas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://aide.github.io/">AIDE (Entorno de detección de intrusión avanzada)</a>
      <p>Controlador de integridad del sistema de archivos para detectar cambios en los artefactos almacenados.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://github.com/Tripwire/tripwire-open-source">Tripwire OSS</a>
      <p>Base de referencia y monitorear directorios de liberación almacenados para modificaciones.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/wazuh/wazuh">Wazuh</a>
      <p>SIEM que audita la actividad del repositorio de artefactos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.redhat.com/en/blog/configure-linux-auditing-auditd">AuditD</a>
      <p>Auditoría a nivel de Linux para el acceso a archivos de liberación preservados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.keycloak.org/getting-started/getting-started-kube">Kubernetes RBAC / Keycloak </a>
      <p>Restringir quién puede subir o modificar artefactos en registros.</p>
    </td>
  </tr>
</table>


**PS.3**

<strong> Archivo y protección de cada lanzamiento de software:</strong> Preserve lanzamientos de software para ayudar a identificar, analizar y eliminar vulnerabilidades descubiertas en el software después de la liberación.

<br>


Para satisfacer el SSDF PS.3 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Mantener un registro impermeable de cada componente de software en cada versión

- Para las auditorías, las investigaciones y la respuesta a la vulnerabilidad sigue siendo accesible asegurar datos de prueba

- Permitir a los compradores y usuarios de aguas abajo verificar independientemente el origen y la integridad de cada componente

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="13">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PS.3.1:</strong>
        <p>Archivo seguro de los archivos necesarios y datos de soporte (por ejemplo, información de verificación de la integridad, datos de procedencia) para ser retenido para cada lanzamiento de software.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PS.3.2:</strong>
        <p>Recopilar, salvaguardar, mantener y compartir datos de procedencia para todos los componentes de cada lanzamiento de software (por ejemplo, en una factura de software de materiales -SBOM).</p>
      </div>
    </td>
    <td>
      <a href="https://github.com/anchore/syft/"> Syft</a>
      <p>Generar SBOMs de contenedores desplegados, VMs o sistemas de archivos (formatos SPDX &amp; CycloneDX).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://trivy.dev/docs/latest/guide/">Trivy </a>
      <p>Crear SBOMs y escanear vulnerabilidades en sistemas desplegados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://in-toto.io/">In-Toto</a>
      <p>Grabar pasos de construcción y metadatos de cadena de suministro como archivos firmados “link”.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/cosign/">Cosign Attest</a>
      <p>Capture build and deployment provenance as signed attestations.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.gnupg.org/">Gnu Privacy Guard</a>
      <p>Firme SBOMs y metadatos para distribución offline o privada.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/rekor/">Rekor</a>
      <p>Almacene firmas y certificados en un registro de transparencia público inmutable.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/Tripwire/tripwire-open-source">Tripwire OSS</a>
      <p>Detectar cambios no autorizados en los archivos de procedencia almacenados localmente.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://aide.github.io/">AIDE (Entorno de detección de intrusión avanzada)</a>
      <p>Detectar cambios no autorizados en los archivos de procedencia almacenados localmente.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io/">Ortelius Evidence Store</a>
      <p>Versión y seguimiento de los servicios desplegados y sus SBOMs; vincularlos con entornos y versiones. Acceso API/UI para compartir SBOM e historial de componentes para versiones específicas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/DependencyTrack/dependency-track">Pista de dependencia</a>
      <p>Monitor continuo SBOMs preservado para nuevos CVEs.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://goharbor.io/">Puerto</a>
      <p>Adjuntar SBOMs y firmas a imágenes de contenedores en un registro.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://cyclonedx.org/capabilities/bomlink/">Portal CycloneDX BOM (OSS)</a>
      <p>Anfitrión y validación de SBOMs en una interfaz web-accesible.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://hoppr.dev/">Hoppr</a>
      <p>Hoppr es un kit de utilidad SBOM / cadena de suministro: el procesamiento SBOM y el movimiento de los “materiales” de cadena de suministro se alinean con la colección de procedencias/mantenimiento/participación.</p>
     </td>
  </tr>
</table>
