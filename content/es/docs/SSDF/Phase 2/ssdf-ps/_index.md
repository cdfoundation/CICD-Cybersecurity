---
title: "Proteger el software (PS)"
linkTitle: "Proteger el software (PS)"
weight: 6
layout: docs
description: >
 Proteger el software (PS) Tareas de la fase 2

---


<span id="22-proteger-el-software-ps-en-tareas-de-build-y-deploy"></span>

### Proteger el software (PS) for Build and Deploy Tasks
Proteger el software (PS): Las organizaciones deben proteger todos los componentes de sus
software de manipulación y acceso no autorizado.

<br>

**PS.1**

<strong>Proteger todas las formas de código contra el acceso no autorizado y el tamizado </strong>: Ayuda a prevenir cambios no autorizados en el código, tanto inadvertidos como intencionales, que podrían eludir o negar las características de seguridad previstas del software. Para código que no está destinado a ser accesible públicamente, esto ayuda a prevenir el robo del software y puede hacer que sea más difícil o consumiendo tiempo para que los atacantes encuentren vulnerabilidades en el software.

<br>

Para satisfacer SSDF PS.1 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque cambia de definir a:

- Asegure el mismo pipeline CI/CD – asegure que sólo procesos confiables y autenticados puedan producir salidas de construcción.

- Protege las entradas y dependencias de la fuente, bloquear versiones, usar chequesums y prevenir la inyección de código malicioso en el proceso de construcción.

- Firme los artefactos y la procedencia récord, genere metadatos criptográficos verificables que demuestren lo que se construyó, de qué fuente y por quién.

- Ejecutar creaciones reproducibles para que cualquier manipulación resulte en un desajuste de precipitación/signatura.

- Restrict build system access and enforce role-based permissions, MFA, and least privilege for build servers

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PS.1.1:</strong>
        <p>Almacene todas las formas de código incluyendo código fuente, código ejecutable, y configuración-como-código basado en el principio de mínimo privilegio para que sólo el personal autorizado, herramientas, servicios, etc. tengan acceso.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.sigstore.dev/cosign/"> cosign Sigstore</a>
      <p>Salidas de construcción de señales (binarios, contenedores, SBOMs) y crear certificados; verificar en CI antes de la promoción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://git-scm.com/">Git firmó compromisos/tags</a>
      <p>Require los commits/tags firmados y rechazar insigned in CI para evitar que el código no autorizado entre en obras.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sigstore.dev/">Sigstore Fulcio + Rekor</a>
      <p>Emitir certificaciones de corta duración (Fulcio) y las firmas y certificados en un registro de transparencia (Rekor) para detectar / manipular el rastro.</p>
    </td>
  </tr>
    <tr>
    <td>
      <a href="https://slsa.dev/">Probada SLSA (generadores + verificador)</a>
      <p>Emitir y firmar construir la procedencia; verificar quién / qué / dónde construyó el artefacto antes de que pueda enviar.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://in-toto.io//">In-toto</a>
      <p>Definir un diseño de cadena de suministro y verificar los materiales/productos de cada paso para asegurar que nada fue manipulado a través del gasoducto.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/tektoncd/chains">Tekton Chains</a>
      <p>Firme automáticamente los resultados de la tarea (imágenes, archivos) en pipelines de Tekton y las cerraduras (por ejemplo, en Rekor).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/notaryproject/notation">Notación (CNCF Notary v2)</a>
      <p>Firme artefactos OCI (imágenes, diagramas Helm) durante la construcción para la verificación posterior en registros y grupos.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://nixos.org/ ">Nix</a>
      <p>Cierre los insumos y haga que los cambios determinísticos sean detectables por el desajuste de precipitación/probación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://bazel.build/ ">Bazel</a>
      <p>Cierre los insumos y haga que los cambios determinísticos sean detectables por el desajuste de precipitación/probación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://grafeas.io/">Grafeas</a>
      <p>Las firmas persistas, los SBOM y los metadatos de política para auditar construyen integridad a través de los servicios.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://goharbor.io/">Puerto</a>
      <p>Fortalezca la confianza en el contenido, las cuentas de robot y la política sobre quién puede empujar/pull; requiera artefactos firmados antes de la liberación..</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/policy-controller">Sigstore Policy Controller</a>
      <p>Controlador de admisión que bloquea imágenes no firmadas/incorrectamente firmadas; aplica políticas clave/issuje/subjeto.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kyverno.io/">Kyverno </a>
      <p>Kubernetes políticas que requieren firmas de imagen, pin por digest, y prohíben las etiquetas mutables en implementaciones.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/open-policy-agent/gatekeeper">OPA Gatekeeper</a>
      <p>Implementaciones de puertas con políticas personalizadas (por ejemplo, “sólo firmaron imágenes de registros/espacios de nombres aprobados”).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/deislabs/ratify">Ratificar</a>
      <p>Verifica firmas/testaciones de la OCI (Cosign/Notación) en el momento de la admisión y bloquea todo lo que falla la verificación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sse-secure-systems/connaisseur">Connaisseur</a>
      <p>Controlador de admisión Kubernetes dedicado a verificar las firmas de imágenes de contenedores antes de la programación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.sigstore.dev/cosign/">Sigstore Cosign </a>
      <p>Verifique las firmas/testaciones como una puerta de liberación en su oleoducto de CD antes de aplicar manifiestos.</p>
    </td>
  </tr>
</table>


**PS.2**

<strong>Proporcionar un mecanismo para verificar la integridad del software:</strong> Ayuda a los compradores de software a asegurar que el software que adquieren es legítimo y no ha sido manipulado. Haga información de verificación de integridad de software disponible para los compradores de software.

<br>

Para satisfacer el SSDF PS.2 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque cambia a:

- Generar artefactos de integridad para cada liberación

- Artefactos Bind a la fuente versionada

- Publicar materiales de verificación

- Requiere controles de integridad como una puerta de liberación

- Exponer datos de verificación a los consumidores

- Control de admisión basado en la integridad

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="16">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PS.2.1:</strong>
        <p>Ponga a disposición de los compradores de software información de verificación de la integridad de software.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://docs.sigstore.dev/cosign/">Cosign Sigstore</a>
      <p>Firme binarios, imágenes de contenedores, SBOMs y certificados durante la construcción; soporta la firma sin claves.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://git-scm.com/">Git firmó compromisos/tags</a>
      <p>Firme etiquetas de liberación para atar criptográficamente la fuente al artefacto construido.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sigstore.dev/">Sigstore Fulcio + Rekor</a>
      <p>Fulcio emite certificaciones de firma efímeras; Rekor registra todas las firmas en un registro de transparencia de tamper-evident para la verificación aguas abajo.</p>
    </td>
  </tr>
    <tr>
    <td>
      <a href="https://slsa.dev/">Probada SLSA (generadores + verificador)</a>
      <p>Genera automáticamente metadatos de procedencia que describan el origen de la construcción, los insumos y el proceso. Valida los archivos de procedencia para asegurar la integridad del artefacto antes de la distribución.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://in-toto.io/">In-toto</a>
      <p>Define un diseño de cadena de suministro de software verificable; crea metadatos de enlace probando cada paso de construcción.</p>
    </td>
  </tr>
<tr>
    <td>
      <a href="https://grafeas.io/">Grafeas</a>
      <p>Almacenes metadatos (firmas, sumas de comprobación, SBOMs) para que pueda ser consultado para la verificación.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://www.gnu.org/software/coreutils/">GNU Coreutils / sha256sum</a>
      <p>Crear y publicar cheques para artefactos de liberación para que los destinatarios puedan verificar manual o automáticamente la integridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://goharbor.io/">Puerto</a>
      <p>Forzar la confianza en el contenido; asegurar que sólo las imágenes firmadas se almacenan y se distribuyen con la política sobre quién puede empujar/pull; exigir los artefactos firmados antes de la liberación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/policy-controller">Sigstore Policy Controller</a>
      <p>Controlador de admisión de Kubernetes que hace cumplir las políticas de firma/probación antes del despliegue. Controlador de admisión que bloquea las imágenes no firmadas/incorrectamente firmadas; aplica políticas clave/issuer/subject.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kyverno.io/">Kyverno</a>
      <p>Las políticas de Kubernetes que requieren firmas de imágenes, pin by digest, y prohíben las etiquetas mutables en implementaciones. Valida firmas y digeres para las imágenes de contenedores antes de ser implementadas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/open-policy-agent/gatekeeper">OPA Gatekeeper</a>
      <p>	Control personalizado de admisión para hacer cumplir la integridad del artefacto y las políticas de firma de confianza.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/deislabs/ratify">Ratificar</a>
      <p>Marco de verificación enchufable para registros/imágenes de la OCI; trabaja con Cosign, Notation, in-tototo.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sse-secure-systems/connaisseur">Connaisseur</a>
      <p>Controlador de admisión de Kubernetes dedicado a las políticas de verificación de firmas y confianza de imagen.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/notaryproject/notation">Notación</a>
      <p>Signos artefactos OCI (contenedores, mapas Helm) y los verifica antes de instalar o desplegarse.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/cosign">Sigstore Cosign </a>
      <p>Utilizado en tuberías de CD o ganchos de admisión para verificar firmas y certificados coinciden con claves de confianza/políticas antes de la promoción.</p>
    </td>
  </tr>
</table>


**PS.3**

<strong> Archivo y protección de cada lanzamiento de software:</strong> Preserve lanzamientos de software para ayudar a identificar, analizar y eliminar vulnerabilidades descubiertas en el software después de la liberación.

<br>

Para satisfacer el SSDF PS.3 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque cambia a:

- Construir: El énfasis es capturar, almacenar y asegurar cada liberación oficial (fuente, binarios, SBOM, firmas, procedencia) en almacenamiento inmutable y versionado.

- Despliegue: El énfasis es garantizar que sólo las liberaciones archivadas y protegidas se utilicen en la producción con inmutabilidad, pinificación digestiva y verificación de firmas/probación como mecanismos de ejecución.

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PS.3.1:</strong>
        <p>Archivo seguro de los archivos necesarios y datos de soporte (por ejemplo, información de verificación de la integridad, datos de procedencia) para ser retenido para cada lanzamiento de software.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PS.3.2:</strong>
        <p>Recopilar, salvaguardar, mantener y compartir datos de procedencia para todos los componentes de cada lanzamiento de software (por ejemplo, en una factura de software de materiales [SBOM]).</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
     <a href="https://git-scm.com/">Git (Etiquetado)</a>
      <p>Crear etiquetas inmutables y firmadas para cada lanzamiento; preservar la instantánea fuente para la auditoría</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://git-lfs.github.com/">Git LFS</a>
      <p>Almacene grandes artefactos de liberación binaria junto con fuente con cheques de integridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.sonatype.com/products/sonatype-nexus-repository">Nexus Repository OSS</a>
      <p> OSS Artefactos de lanzamiento de host y control de versiones (JARs, binarios, contenedores) con acceso basado en el papel y validación de la suma de comprobación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://jfrog.com/open-source/">JFrog Artifactory OSS</a>
      <p>Los productos de construcción de archivos en un repositorio controlado y versionado; soporta las sumas de comprobación y las políticas de retención.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://goharbor.io/">Puerto</a>
      <p>Almacene imágenes de contenedores con análisis de vulnerabilidad, RBAC, y confíe en contenido firmado para preservar la integridad de la liberación. Ejecute etiquetas inmutables e impida las sobreescrituras para que los artefactos desplegados siempre puedan ser rastreados de nuevo a la copia archivada.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://oss-review-toolkit.org/">OSS Toolkit de revisión</a>
      <p> (ORT)	Archivos SBOMs, archivos de licencia, e informes de vulnerabilidad junto con la liberación para el cumplimiento / auditoría.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/cosign">Sigstore Cosign</a>
      <p>Firme artefactos de liberación antes de archivar para que la integridad pueda ser verificada más adelante.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kyverno.io/">Kyverno</a>
      <p>Ejecute las imágenes digestión para asegurar que las implementaciones siempre coincidan con las versiones de liberación archivadas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/open-policy-agent/gatekeeper">OPA Gatekeeper</a>
      <p>Se despliegan las políticas para garantizar que sólo se archivan los artefactos aprobados y archivados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/deislabs/ratify">Ratificar</a>
      <p>Verifica firmas de artefactos/testaciones contra metadatos de liberación archivados antes del despliegue..</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sse-secure-systems/connaisseur">Connaisseur</a>
      <p>Controlador de Admisión que hace cumplir el despliegue de imágenes firmadas únicamente desde el archivo se</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://rclone.org/">Backblaze B2 / Rclone (Integración de OSS)</a>
      <p>Archivo a largo plazo de versiones de artefactos desplegados para la devolución o la investigación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://slsa.dev/">SLSA Provenance</a> <a href="https://www.sigstore.dev/">+ Rekor</a>
      <p>Retener la procedencia de la construcción en un registro de transparencia para que las liberaciones desplegadas puedan ser verificadas mediante originales archivados</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/kpcyrd/rebuilderd">reconstruido</a>
      <p>reconstruido verifica de forma independiente los paquetes binarios pueden reproducirse de la fuente, que es un mecanismo fuerte para la integridad/validación de componentes de terceros y para preservar/verificar pruebas de integridad de la liberación.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/testifysec">TestifySec</a>
      <p>TestifySec's approach is evidence/attestations/policy verification around builds; their Witness tool is used to create and verify attestations and enforce policies—i.e., provenance generation + policy verification.</p>
     </td>
  </tr>
</table>
