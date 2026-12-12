---
title: "Preparar la organización (PO)"
linkTitle: "Preparar la organización (PO)"
weight: 5
layout: docs
description: >
 Preparar la organización (PO) Tareas de fase 1

---

<span id="11-preparar-la-organización-po-para-las-tareas-de-código-y-preconstrucción"></span>

## Preparar la organización (PO) para tareas de código y preparación

Las organizaciones deben asegurarse de que su gente, sus procesos y su tecnología estén preparados para realizar un desarrollo seguro de software a nivel de organización. Muchas organizaciones encontrarán algunas prácticas de PO que también serán aplicables a los subconjuntos de su desarrollo de software, como grupos o proyectos de desarrollo individuales.

<br>

<span id="po2-implementar-roles-y-responsabilidades"></span>

### PO.2 Implementar funciones y responsabilidades

Asegúrese de que todos dentro y fuera de la organización involucrada en el SDLC estén preparados para cumplir sus funciones y responsabilidades relacionadas con el SDLC en todo el SDLC.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="2">
      <strong>PO.2.1</strong>:
      <p>Crear nuevas funciones y modificar las responsabilidades de las funciones existentes según sea necesario para abarcar todas las partes del SDLC. Examinar periódicamente y mantener las funciones y responsabilidades definidas, actualizarlas según sea necesario.</p>
      <div style="height: 16px"></div>
      <p style="font-style: italic">Designe a un grupo de individuos como propietarios de códigos para cada proyecto, y revise la lista anualmente.</p>
    </td>
    <td>
      <p><a href="https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners/">GitHub CODEOWNERs</a></p>
      <p>GitHub CODEOWNERS es una característica del repositorio que permite a los equipos definir formalmente quién posee qué partes de la base de código y quién debe revisar los cambios antes de que se fusionen.</p>
    </td>
  </tr>
  <tr>
    <td>
      <p><a href="https://docs.gitlab.com/user/project/codeowners/">GitLab CODEOWNERS</a></p>
      <p>GitLab CODEOWNERS es una característica del repositorio que permite a los equipos definir formalmente quién posee qué partes de la base de código y quién debe revisar los cambios antes de que se fusionen.</p>
    </td>
  </tr>
</table>

<br>

<span id="po3-implementar-cadenas-de-herramientas-de-soporte"></span>

### PO.3 Implementar herramientas de apoyo

Utilizar la automatización para reducir el esfuerzo humano y mejorar la precisión, reproducibilidad, usabilidad y amplitud de las prácticas de seguridad en todo el SDLC, así como proporcionar una manera de documentar y demostrar el uso de estas prácticas. Las herramientas y herramientas pueden utilizarse en diferentes niveles de la organización, como por ejemplo en toda la organización o proyecto específico, y pueden abordar una parte particular del SDLC, como un pipeline de construcción.

<br>
<table style="width:100%">
<tr>
  <th style="width: 30%">Tareas</th>
  <th style="width: 70%">Herramientas</th>
</tr>
<tr>
  <td rowspan="20">
    <div style="padding-top: 8px; padding-bottom: 8px">
      <strong>PO.3.1</strong>:
      <p>Especifique qué herramientas o tipos de herramientas deben o deben incluirse en cada cadena de herramientas para mitigar los riesgos identificados, así como cómo se integrarán los componentes de la cadena de herramientas entre sí.</p>
      <div style="height: 16px"></div>
      <p style="font-style: italic">Utilice fábricas de software y/o plantillas de software para estandarizar la cadena de herramientas.</p>
    </div>
    <div style="padding-top: 8px; padding-bottom: 8px">
      <strong>PO.3.2</strong>:
      <p>Siga las prácticas recomendadas de seguridad para desplegar, operar y mantener herramientas y herramientas.</p>
      <div style="height: 16px"></div>
      <p style="font-style: italic">Utilice la configuración basada en código para las cadenas de herramientas (e.g., tuberías-como-código, toolchains-as-code).</p>
    </div>
    <div style="padding-top: 8px; padding-bottom: 8px">
      <strong>PO.3.3</strong>:
      <p>Configurar herramientas para generar artefactos de su apoyo a prácticas seguras de desarrollo de software definidas por la organización.</p>
      <div style="height: 16px"></div>
      <p style="font-style: italic">Uso de herramientas existentes (por ejemplo, seguimiento del flujo de trabajo, seguimiento de problemas, cartografía de flujo de valor) crear una pista de auditoría de las acciones seguras relacionadas con el desarrollo que se realizan con fines de mejora continuos. Recordar las aprobaciones, rechazos y solicitudes de excepción como parte del sistema de flujo de trabajo y seguimiento.</p>
    </div>
</td>
  <td>
    <p><a href="https://backstage.io/docs/features/software-templates/">Plantillas de software de backstage</a></p>
    <p>Las plantillas de software de backstage son un mecanismo de estandarización y andamiaje que ayuda a los equipos a crear nuevos servicios, tuberías e infraestructura de una manera coherente y compatible. Las plantillas de software de backstage permiten a los equipos de plataforma definir caminos dorados para crear componentes de software. Una plantilla captura las mejores prácticas, herramientas requeridas y estándares de organización, luego genera repositorios, configs y documentación automáticamente.</p>
  </td>
</tr>
<tr>
  <td>
    <p><a href="https://konflux-ci.dev/">Konflux-ci fábrica de software para Tekton</a></p>
    <p>La fábrica de software Konflux para Tekton es un sistema de construcción de CI seguro y estandarizado que se encuentra en la parte superior de Tekton para convertir los pipelines crudos en una fábrica de suministro de software de confianza. Konflux es Tekton con correderas. Tekton proporciona el motor de tuberías (tareas, tuberías, ejecución de Kubernetes). Konflux añade la capa de fábrica que impone cómo se permite que esos oleoductos funcionen para que se puedan confiar en los productos <a href="https://in-toto.io/docs/what-is-in-toto/">en</a> marco.</p>
  </td>
</tr>
<tr>
  <td>
    <p><a href="https://cdevents.dev/">CDF CDEvents</a></p>
    <p>CDEvents es una especificación común para eventos de entrega continua, permitiendo la interoperabilidad en el ecosistema completo de producción de software.</p>
  </td>
</tr>
<tr>
  <td>
    <p><a href="https://www.jenkins.io/solutions/pipeline/">Jenkins Jenkinsfile</a></p>
    <p>Un Jenkins Jenkinsfile es una definición declarativa o escrita de un pipeline CI/CD, escrito como código y almacenado directamente en un repositorio de origen. Un Jenkinsfile describe cómo el software está construido, probado, escaneado, empaquetado y desplegado. Debido a que vive junto con el código de aplicación, permite la automatización de pipelines como códigos, versionados, revisados y auditables.</p>
  </td>
</tr>
<tr>
  <td>
    <p><a href="https://docs.github.com/en/actions/about-github-actions/understanding-github-actions">GitHub Actions (.github/workflows)</a></p>
    <p>El directorio GitHub Actions .github/workflows es la ubicación central donde la automatización CI/CD se define como código para un repositorio GitHub. El directorio contiene archivos YAML que definen flujos de trabajo. Cada flujo de trabajo describe cuándo debe ejecutarse la automatización y qué trabajos y pasos se ejecutan en respuesta a eventos de repositorio.</p>
  </td>
</tr>
<tr>
  <td>
    <p><a href="https://docs.gitlab.com/ci/pipelines/">GitLab CI/CD (.gitlab-ci.yml)</a></p>
    <p>El archivo GitLab CI/CD .gitlab-ci.yml es la definición de tubería única y autorizada que le dice a GitLab cómo construir, probar, asegurar y desplegar una aplicación. .gitlab-ci.yml es un archivo de configuración basado en YAML, basado en tuberías como código almacenado en la raíz de un repositorio. Define qué trabajos funcionan, en qué orden y en qué condiciones se producen cambios.</p>
  </td>
</tr>
<tr>
  <td>
    <p><a href="https://github.com/armory/dinghy/">Spinnaker Dinghy</a></p>
    <p>Spinnaker Dinghy es un servicio de configuración como código que permite a los equipos definir y gestionar tuberías de implementación de Spinnaker usando Git, en lugar de hacer clic a través de la UI. Dinghy permite que los oleoductos Spinnaker se escriban como archivos JSON o YAML y se almacenan en un repositorio de origen. Cuando se cometen cambios, Dinghy sincroniza automáticamente esas definiciones de oleoductos en Spinnaker, manteniendo implementaciones consistentes y versionado.</p>
  </td>
</tr>
<tr>
  <td>
    <p><a href="https://argo-cd.readthedocs.io/en/stable/user-guide/ci_automation/">Argo CD</a></p>
    <p>Argo CD es una herramienta de entrega continua basada en GitOps para Kubernetes que implementa automáticamente y mantiene aplicaciones en sincronía con lo declarado en Git. Argo CD trata a Git como la única fuente de verdad para las aplicaciones de Kubernetes. En lugar de empujar implementaciones desde un pipeline de CI, Argo CD tira el estado deseado de Git y reconcilia continuamente los racimos de funcionamiento para que coincida.</p>
  </td>
</tr>
<tr>
  <td>
    <p><a href="https://pipelinesascode.com/">Tekton Pipelines-as-Code</a></p>
    <p>Tekton Pipelines-as-Code es una forma impulsada por Git para definir y ejecutar los pipelines Tekton CI/CD directamente desde las solicitudes de tiradas—tratando pipelines como artefactos de código de primera clase.</p>
  </td>
</tr>
<tr>
  <td>
    <p><a href="https://opentofu.org/">OpenTofu</a></p>
    <p>OpenTofu es una infraestructura de código abierto (IaC) herramienta utilizada para definir, proveer y gestionar la infraestructura de cloud y on-prem utilizando archivos de configuración declarativos.</p>
  </td>
</tr>
<tr>
  <td>
    <p><a href="https://konflux-ci.dev/docs/building/hermetic-builds/">Konflux-ci</a></p>
    <p>Konflux es una plataforma CI de código abierto, nativa de la nube diseñada para producir artefactos de software confiables, reproducibles y verificables para cadenas de suministro de software modernas. Prioriza la construcción de integridad, procedencia y repetibilidad, haciéndolo bien adaptado para entornos regulados, empresariales y de infraestructura crítica.</p>
    <p><strong>Python:</strong>
      <a href="https://packaging.python.org/en/latest/specifications/pylock-toml/#pylock-toml-spec">
        pylock.toml
      </a> (preferido, más nuevo estándar)
    </p>
    <ul>
      <li>
        <a href="https://docs.astral.sh/uv/pip/compile/">uv</a> - usa pylock.toml
      </li>
      <li>
        <a href="https://github.com/conda/conda-lock/">conda-lock</a> — reproducible, menos estándar
      </li>
      <li>
        <a href="https://pip.pypa.io/en/stable/cli/pip_freeze/">pip freeze</a> - no totalmente reproducible
      </li>
    </ul>
    <p><strong>JavaScript:</strong></p>
    <ul>
      <li>
        <a href="https://docs.npmjs.com/cli/v7/configuring-npm/package-lock-json">
          paquete-lock.json
        </a> - uso con
        <a href="https://docs.npmjs.com/cli/v9/commands/npm-ci">npm ci</a>
      </li>
      <li>
        <a href="https://classic.yarnpkg.com/lang/en/docs/cli/install/">yarn.lock</a>
      </li>
    </ul>
    <p><strong>Java / Kotlin / Groovy:</strong>
      <a href="https://maven.apache.org/guides/mini/guide-reproducible-builds.html">Maven</a>,
      <a href="https://docs.gradle.org/current/userguide/working_with_files.html#sec:reproducible_archives">Gradle</a>
    </p>
    <p><strong>C# / .NET:</strong>
      <a href="https://learn.microsoft.com/en-us/nuget/consume-packages/package-references-in-project-files#locking-dependencies">
        Archivo de bloqueo de NuGet
      </a>,
      <a href="https://www.nuget.org/packages/DotNet.ReproducibleBuilds/">DotNet.ReproducibleBuilds</a>
    </p>
    <p><strong>C++:</strong> <a href="https://bazel.build/external/overview">Bazel</a></p>
    <p><strong>Rust:</strong> <a href="https://crates.io/">Cargo</a></p>
    <p><strong>Golang:</strong> <a href="https://go.dev/blog/rebuild">Go reproducible builds</a></p>
    </td>
</tr>
<tr>
  <td>
    <p><a href="https://getcomposer.org/">PHP Composer</a></p><p>Composer es el administrador de dependencia estándar para PHP, utilizado para declarar, instalar y gestionar bibliotecas de terceros requeridas por una aplicación PHP. Composer permite a los desarrolladores definir qué paquetes PHP su proyecto depende y resuelve automáticamente, descarga e instala las versiones correctas. Asegura que cada entorno - ordenadores portátiles desarrolladores, sistemas CI y producción- utiliza el mismo conjunto de dependencia.</p>
  </td>
</tr>
<tr>
<td>
  <p><a href="https://slsa.dev/">SLSA Framework</a></p><p>El Marco SLSA (Niveles de cadena de suministro para artefactos de software) es un marco de seguridad que define cómo construir software de una manera que sea verificable, resistente al manipulador y confiable.</p>
</td>
</tr>
<tr>
<td>
  <p><a href="https://docs.github.com/en/issues/tracking-your-work-with-issues/">Problemas de GitHub</a></p><p>GitHub Issues es un sistema integrado de seguimiento utilizado para gestionar el trabajo, los errores, las solicitudes de características y las discusiones directamente dentro de un repositorio GitHub.</p>
</td>
</tr>
<tr>
<td>
  <p><a href="https://docs.gitlab.com/topics/plan_and_track/">Seguimiento de trabajo de GitLab</a></p><p>GitLab Work Tracking es el sistema integrado de GitLab para la planificación, el seguimiento y la gestión del trabajo, desde ideas y requisitos hasta el código, las soluciones de seguridad y la entrega. </p>
</td>
</tr>
<tr>
<td>
  <p><a href="https://www.bugzilla.org/">Bugzilla</a></p><p>Bugzilla es un sistema de seguimiento de fallos de código abierto y gestión de problemas utilizado para informar, rastrear y gestionar defectos de software y solicitudes de mejora durante todo el ciclo de vida del desarrollo.</p>
</td>
</tr>
<tr>
<td>
  <p><a href="https://www.redmine.org/">Redmine</a></p><p>Redmine es una herramienta de gestión de proyectos de código abierto y de seguimiento de cuestiones utilizada por los equipos de software para planificar el trabajo, rastrear fallos y tareas, y gestionar los proyectos con el tiempo.</p>
</td>
</tr>
<tr>
<td>
  <p><a href="https://mantisbt.org/">Mantis Bug Tracker</a></p><p>Mantis Bug Tracker (a menudo llamado MantisBT) es un sistema de seguimiento de fallos y números basado en web diseñado para ser simple, rápido y ligero.</p>
</td>
</tr>
<tr>
<td>
  <p><a href="https://trac.edgewall.org/">Trac</a></p><p>Trac es un sistema de gestión de proyectos de código abierto y basado en la web que integra estrictamente los tickets, un wiki y la navegación por código fuente. Es conocido por ser ligero, centrado en texto y fácil de desarrollar.</p>
</td>
</tr>
<tr>
<td>
  <p><a href="https://in-toto.io/docs/what-is-in-toto/">en el marco</a></p><p>in-tototo es un marco de código abierto para asegurar la cadena de suministro de software mediante el registro criptográfico y la verificación de cada paso de cómo se construye, prueba y libera el software.</p>
</td>
</tr>
</table>
<br>

<span id="po4-definir-y-usar-criterios-para-chequeos-de-seguridad-del-software"></span>

### PO.4 Definir y utilizar criterios para los controles de seguridad del software

Ayuda a asegurar que el software resultante del SDLC cumple con las expectativas de la organización definiendo y utilizando criterios para comprobar la seguridad del software durante el desarrollo.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="6">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.4.1:</strong>
        <p>Definir los criterios para los controles de seguridad de software y el seguimiento en todo el SDLC.</p>
        <div style="height: 16px"></div>
        <p style="font-style: italic">Añada criterios de seguridad del software a los controles existentes (por ejemplo, la definición de hecho en metodologías ágiles de SDLC).</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.4.2:</strong>
        <p>Implementar procesos, mecanismos, etc. para reunir y salvaguardar la información necesaria en apoyo de los criterios.</p>
        <div style="height: 16px"></div>
        <p style="font-style: italic">Recopilar registros de auditoría para repositorios de código.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.4.3:</strong>
        <p>Implementar procesos, mecanismos, etc. para reunir y salvaguardar la información necesaria en apoyo de los criterios.</p>
        <div style="height: 16px"></div>
        <p style="font-style: italic">Sólo permite que el personal autorizado tenga acceso a la información reunida, e impida cualquier alteración o eliminación de la información. Gestione cuidadosamente la lista de propietarios de repositorios y propietarios de organizaciones que tienen la capacidad de ver registros de auditoría, eliminar organizaciones y eliminar repositorios de código, y revise la lista anualmente.</p>
      </div>
    </td>
    <td>
      <p><a href="https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/configuring-issue-templates-for-your-repository">Plantillas de edición de GitHub</a></p><p>Las plantillas de edición de GitHub son formas y directrices predefinidas que aparecen cuando alguien abre un nuevo problema en un repositorio. Ayudan a los equipos a recopilar información consistente y de alta calidad para fallos, solicitudes de características, problemas de seguridad o preguntas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <p><a href="https://docs.gitlab.com/user/project/description_templates/">GitLab Descripción Plantillas</a></p><p>GitLab Descripción Las plantillas son predefinidas plantillas de Markdown que automáticamente poblan el campo de descripción cuando alguien crea un asunto GitLab, Merge Request (MR), o Epics.</p>
    </td>
  </tr>

  <tr>
    <td>
      <p><strong>GitHub</strong></p>
      <p><a href="https://docs.github.com/en/organizations/keeping-your-organization-secure/managing-security-settings-for-your-organization/reviewing-the-audit-log-for-your-organization">Registros de auditoría</a></p>
    </td>
  </tr>

  <tr>
    <td>
      <p><strong>GitLab</strong></p>
      <p><a href="https://docs.gitlab.com/user/compliance/audit_events/">Registros de auditoría</a></p>
    </td>
  </tr>

  <tr>
    <td>
      <p><strong>GitHub</strong></p>
      <ul>
        <li><a href="https://docs.github.com/en/organizations/managing-peoples-access-to-your-organization-with-roles/roles-in-an-organization/">Funciones en una organización</a></li>
        <li><a href="https://docs.github.com/en/organizations/managing-user-access-to-your-organizations-repositories/managing-repository-roles/repository-roles-for-an-organization">Funciones del repositorio GitHub</a></li>
      </ul>
    </td>
  </tr>

  <tr>
    <td>
      <p><strong>GitLab</strong></p>
      <ul>
        <li><a href="https://docs.gitlab.com/user/permissions/">Funciones y permisos</a></li>
      </ul>
    </td>
  </tr>
</table>

<br>

<span id="po5-implementar-y-mantener-entornos-seguros-para-el-desarrollo-de-software"></span>

### PO.5 Implementar y mantener entornos seguros para el desarrollo de software

Asegurar que todos los componentes de los entornos para el desarrollo de software estén fuertemente protegidos de las amenazas internas y externas para prevenir los compromisos de los entornos o el software que se está desarrollando o manteniendo dentro de ellos. Ejemplos de entornos para el desarrollo de software incluyen el desarrollo, la construcción, la prueba y los entornos de distribución.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="2">
      <strong>PO.5.1:</strong>
      <p>Separar y proteger cada entorno involucrado en el desarrollo de software.</p>
      <div style="height: 16px"></div>
      <p style="font-style: italic">Requiere autenticación multifactorial, claves SSH, compromisos firmados y aprobaciones de cambio de código para repositorios de código a nivel de organización.</p>
    </td>
    <td>
      <p><strong>GitHub Organization Settings</strong></p>
      <ul>
        <li><a href="https://docs.github.com/en/organizations/keeping-your-organization-secure/managing-two-factor-authentication-for-your-organization/requiring-two-factor-authentication-in-your-organization">Requisitos de autenticación multifactorial</a></li>
        <li><a href="https://docs.github.com/en/organizations/managing-organization-settings/managing-the-commit-signoff-policy-for-your-organization/">Requiriendo compromisos firmados</a></li>
        <li><a href="https://docs.github.com/en/organizations/managing-organization-settings/managing-pull-request-reviews-in-your-organization/">Requiriendo aprobación de código y protegiendo la rama principal</a></li>
      </ul>
    </td>
  </tr>

  <tr>
    <td>
      <p><strong>GitLab</strong></p>
      <ul>
        <li><a href="https://docs.gitlab.com/security/two_factor_authentication/">Requisitos de autenticación multifactorial</a></li>
        <li><a href="https://docs.gitlab.com/user/project/repository/push_rules/">Requirir compromisos firmados mediante reglas de empuje</a></li>
        <li><a href="https://docs.gitlab.com/user/project/repository/branches/protected/">Requiriendo aprobaciones de cambio de código protegiendo la rama principal</a></li>
      </ul>
    </td>
  </tr>
</table>

<br>

> Nota: _Configurar de forma segura el repositorio de código y los servidores CI/CD_ - este es un tema complejo, más allá del alcance de este documento. _Configurar de forma segura los puntos finales de desarrollo (i.e., ordenadores portátiles para desarrolladores)_ - este es un tema complejo, más allá del alcance de este documento.
