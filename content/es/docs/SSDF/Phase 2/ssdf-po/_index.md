---
title: "Preparar la organización (PO)"
linkTitle: "Preparar la organización (PO)"
weight: 5
layout: docs
description: >
 Preparar la organización (PO) Tareas de la fase 2

---


<span id="21-preparar-la-organización-po---tareas-de-build-y-deploy"></span>

### Preparar la organización (PO) Construir y Desplorar tareas
Las organizaciones deben asegurarse de que su gente, sus procesos y su tecnología estén preparados para realizar un desarrollo seguro de software a nivel de organización. Muchas organizaciones encontrarán algunas prácticas de PO que también serán aplicables a los subconjuntos de su desarrollo de software, como grupos o proyectos de desarrollo individuales.

<br>

**PO.1**
<strong>Definir requisitos de seguridad para el desarrollo de software</strong>: Asegurar que los requisitos de seguridad para el desarrollo de software sean conocidos en todo momento para que puedan tenerse en cuenta en todo el SDLC y la duplicación de esfuerzos se puede minimizar porque la información de los requisitos se puede recopilar una vez y compartir (por ejemplo, las políticas de la organización, los objetivos empresariales y la estrategia de gestión del riesgo) y fuentes externas (por ejemplo, leyes y reglamentos aplicables).

<br>

Para satisfacer el SSDF PO.1 en un contexto Build and Deploy utilizando herramientas de código abierto, el enfoque cambia de definir simplemente a:

- Realizar políticas de seguridad sobre dependencias, códigos y configuraciones.

- Verificar el cumplimiento de las bases de referencia establecidas para la seguridad antes del despliegue.

- Garantizar artefactos cumplen con los requisitos de DoD, NIST o seguridad organizativa.



<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.1.1:</strong>
        <p>Identificar y documentar todos los requisitos de seguridad para las infraestructuras y procesos de desarrollo de software de la organización, y mantener los requisitos con el tiempo.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.1.2:</strong>
        <p>Identificar y documentar todos los requisitos de seguridad para que el software desarrollado por las organizaciones cumpla y mantenga los requisitos con el tiempo.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openpolicyagent.org/"> Agente de política abierta</a>
      <p>Motor de políticas de uso general utilizando Rego para aplicar políticas en todos los servicios, CI/CD e infraestructura.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.conftest.dev/">Confeso</a>
      <p> Utiliza el lenguaje Rego de OPA para probar Kubernetes manifiestos, Terraform y Dockerfiles contra requisitos de seguridad predefinidos.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://www.chef.io/products/chef-inspec">InSpec</a>
      <p>Pruebas de infraestructura y aplicaciones desplegadas contra marcos de cumplimiento (por ejemplo, CIS Benchmarks, NIST 800-53).</p>
    </td>
  </tr>
     <tr>
    <td>
      <a href="https://kyverno.io/"> Kyverno</a>
      <p>Kubernetes-native policy engine to enforce secure configuraciones at deployment time.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.checkov.io/">Checkov</a>
      <p>Scans Infrastructure-as-Code (IaC) durante la construcción para garantizar el cumplimiento de los requisitos de seguridad antes de desplegarse</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://aquasecurity.github.io/trivy/">Trivy</a>
      <p>Escanea imágenes de contenedores, IaC y SBOM para vulnerabilidades y configuraciones erróneas antes del despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/quay/clair">Clair</a>
      <p>Análisis estadístico para las imágenes de contenedores para asegurarse de que cumplen con los requisitos de seguridad antes de empujar al registro.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escaneo de vulnerabilidad para imágenes de contenedores y sistemas de archivos para validar artefactos contra la política antes de desplegarse.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://sigstore.dev/">Sigstore Cosign</a>
      <p>Firme y verifique imágenes de contenedores y otros artefactos de construcción para garantizar la integridad y la procedencia.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://conforma.dev/">Conforma</a>
      <p>Verificar de forma segura los artefactos de cadena de suministro y aplicar políticas sobre cómo fueron construidos y probados. Construido con Sigstore y Agente de Política Abierta, puede verificar el cumplimiento de la procedencia de SLSA con las políticas extensibles.</p>
    </td>
  </tr>
  </table>



**PO.2**

<strong>Implementar funciones y responsabilidades: </strong> Asegúrese de que todos dentro y fuera de la organización involucrada en el SDLC estén preparados para cumplir sus funciones y responsabilidades relacionadas con el SDLC en todo el SDLC.

<br>

Para satisfacer el SSDF PO.2 en un contexto Build and Deploy utilizando herramientas de código abierto, el enfoque cambia a:

- Realización de un control de acceso basado en funciones (RBAC) para limitar quién puede desencadenar construye, aprueba cambios e implementa.

- Proporcionar registros de auditoría y trazabilidad de las medidas para la rendición de cuentas.

- El personal autorizado examina los cambios y despliegues de código.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.2.1:</strong>
        <p>Crear nuevas funciones y modificar las responsabilidades de las funciones existentes según sea necesario para abarcar todas las partes del SDLC. Examinar periódicamente y mantener las funciones y responsabilidades definidas, actualizarlas según sea necesario.</p><br>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.2.2:</strong>
        <p>Proporcionar capacitación basada en el papel a todo el personal con responsabilidades que contribuyan a asegurar el desarrollo. Examinar periódicamente la competencia del personal y la capacitación basada en el papel, y actualizar la capacitación según sea necesario</p><br>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.2.3:</strong>
        <p>Obtener la administración superior o autorizar el compromiso oficial para asegurar el desarrollo, y transmitir ese compromiso a todos con las funciones y responsabilidades relacionadas con el desarrollo.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.keycloak.org/">Keycloak</a>
      <p>Gestión de la identidad y el acceso de código abierto para hacer cumplir RBAC en tuberías CI/CD y herramientas de implementación.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://dexidp.io/">Dex</a>
      <p>Proveedor Federado OpenID Connect para integrar las identidades de los desarrolladores en sistemas de construcción e implementación para el acceso basado en roles.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.vaultproject.io/">Vault by HashiCorp</a>
      <p>Gestiona y controla el acceso a secretos basados en roles definidos durante las construcciones y despliegues.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://argo-cd.readthedocs.io/">Argo CD</a>
      <p>GitOps herramienta de implementación con RBAC para controlar quién puede sincronizar, aprobar, o despliegues de reabastecimiento.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://plugins.jenkins.io/role-strategy/">Jenkins con complemento de estrategia de rol</a>
      <p>Añade RBAC fino a los pipelines Jenkins, limitando las acciones de construcción y despliegue a los roles autorizados.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://tekton.dev/">Tekton Pipelines</a>
      <p>Kubernetes-native CI/CD with Kubernetes RBAC to control pipeline execution permissions.</p>
     </td>
  </tr>
   <tr>
    <td>
      <a href="https://fluxcd.io/">Flux CD</a>
      <p>Herramienta GitOps que refuerza RBAC para los flujos de trabajo de despliegue y que requiere aprobaciones para cambios.</p>
     </td>
  </tr>
  <tr>
     <td>
      <a href="https://kubernetes.io/docs/reference/access-authn-authz/rbac/">Kubernetes RBAC</a>
      <p>Control de acceso integrado para restringir quién puede desplegar, modificar o eliminar las cargas de trabajo.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://gitea.io/">Gitea</a>
      <p>Servicio Git auto hospedado con funciones de usuario y permisos de repositorio para hacer cumplir la aprobación y revisar los flujos de trabajo.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.elastic.co/beats/auditbeat">Auditorías</a>
      <p>Proporciona registros de auditoría para la construcción y el despliegue de acciones, ayudando a hacer un seguimiento del cumplimiento de las responsabilidades asignadas.</p>
     </td>
  </tr>
 </table>


**PO.3**

<strong>Implementar herramientas de apoyo</strong>: Utilizar la automatización para reducir el esfuerzo humano y mejorar la precisión, reproducibilidad, usabilidad y amplitud de las prácticas de seguridad en todo el SDLC, así como proporcionar una manera de documentar y demostrar el uso de estas prácticas
prácticas. Las herramientas y herramientas se pueden utilizar en diferentes niveles de la organización, como por ejemplo para toda la organización o para proyectos específicos, y pueden abordar una parte particular del SDLC, como un pipeline de construcción.

<br>

Para satisfacer SSDF PO.3 en un contexto de compilación y despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Asegurar las herramientas de construcción y despliegue se configuran de forma segura y se mantienen parcheadas.

- Protección contra ataques de cadena de suministro dirigidos contra el pipeline CI/CD.

- Verificar la integridad de herramientas y artefactos antes de usar.

- Controlar y monitorear el acceso a las cadenas de herramientas.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.3.1:</strong>
        <p>Especifique qué herramientas o tipos de herramientas deben o deben incluirse en cada cadena de herramientas para mitigar los riesgos identificados, así como cómo se integrarán los componentes de la cadena de herramientas entre sí.</p><br>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.3.2:</strong><p>Siga las prácticas recomendadas de seguridad para desplegar, operar y mantener herramientas y herramientas.</p><br>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.3.3:</strong>
        <p>Configurar herramientas para generar artefactos de su apoyo a prácticas seguras de desarrollo de software definidas por la organización.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://sigstore.dev/">Sigstore Cosign</a>
      <p>Señala y verifica la construcción de artefactos para evitar el despliegue de software manipulado.</p>
  </tr>
  <tr>
    <td>
      <a href="https://slsa.dev/">SLSA Framework + slsa-verifier</a>
      <p>Garantiza la construcción de la procedencia y verifica la integridad de los artefactos antes de desplegarse.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://gitleaks.io/">Gitleaks</a>
      <p>Scans repos y construir tuberías para secretos antes de construir ejecución.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://argo-cd.readthedocs.io/">Argo CD</a>
      <p>GitOps herramienta de implementación con RBAC para controlar quién puede sincronizar, aprobar, o despliegues de reabastecimiento.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://aquasecurity.github.io/trivy/">Trivy</a>
      <p>Escaneos contenedores de herramientas CI/CD y dependencias para vulnerabilidades.</p>
     </td>
  </tr>
  <tr>
   <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p>Genera SBOMs para construir artefactos para rastrear componentes utilizados en la cadena de herramientas.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://konflux-ci.dev/docs/building/hermetic-builds/">Hermetic construye con Konflux-ci</a>
      <p>Construir con dependencias fijas y pre-traídas en entornos aislados para permitir construcciones reproducibles y verificables.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://hermetoproject.github.io/hermeto/">Hermeto</a>
      <p>Las dependencias de pre-fijo para las construcciones herméticas, genera SBOMs y asegura que los contenedores reproducibles y aislados por la red se construyen con sumas verificables.</p>
     </td>
  </tr>
   <tr>
  <td>
     <a href="https://github.com/quay/clair">Clair</a>
      <p>Analiza imágenes de contenedores usadas en construcciones/despliegue para vulnerabilidades.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.vaultproject.io/">Vault by HashiCorp</a>
      <p>Protege secretos usados por herramientas de construcción/distribución, asegurando que no estén expuestos en tuberías.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openpolicyagent.org/">Agente de política abierta (OPA)</a>
      <p>Aplicar la política como código en el CI/CD y los flujos de trabajo de despliegue utilizando Rego para prevenir acciones inseguras.</p>
     </td>
  </tr>
  <tr>
    <td>
      <a href="https://konflux-ci.dev/">Konflux-ci fábrica de software para Tekton</a>
      <p>Ejecuta las <a href="https://in-toto.io/docs/what-is-in-toto/">En el marco</a> usando oleoductos como código</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.elastic.co/beats/auditbeat">Auditorías</a>
      <p>Monitores y registros Actividad de cadena de herramientas CI/CD para la integridad y el cumplimiento.</p>
     </td>
  </tr>
 </table>



**PO.4**
<strong>Definir y utilizar criterios para los controles de seguridad del software:</strong> Ayuda a asegurar que el software resultante del SDLC cumple con las expectativas de la organización definiendo y utilizando criterios para comprobar la seguridad del software durante el desarrollo.

<br>

Para satisfacer el SSDF PO.4 en un contexto Build and Deploy utilizando herramientas de código abierto, el enfoque cambia a:

- Aplicar pruebas de seguridad y prácticas de validación coherentes antes de su puesta en libertad.

- Controles de seguridad automatizados en tuberías CI/CD.

- Utilizando procesos estandarizados para verificar, firmar y rastrear artefactos.

- Integrar las puertas de seguridad para que no se desplegue artefacto inseguro.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.4.1:</strong>
        <p>Definir los criterios para los controles de seguridad de software y el seguimiento en todo el SDLC.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.4.2:</strong>
        <p>Implementar procesos, mecanismos, etc. para reunir y salvaguardar la información necesaria en apoyo de los criterios.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-check/">OWASP Dependency-Check</a>
      <p>Automatiza el análisis de dependencia de código abierto en las construcciones para hacer cumplir la detección de vulnerabilidad consistente.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://semgrep.dev/">Semgrep</a>
      <p>Análisis estadístico integrado en las construcciones para asegurar controles de seguridad de códigos consistentes antes de desplegarse.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://bandit.readthedocs.io/">Bandido (para Python)</a>
      <p>Forro de seguridad de Python en tuberías de construcción para mantener controles consistentes de lenguaje específico.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://aquasecurity.github.io/trivy">Trivy</a>
      <p>La vulnerabilidad constante y el escaneo IaC antes del despliegue.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Mantiene un escaneo de vulnerabilidad constante para todos los artefactos de construcción.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://www.chef.io/products/chef-inspec">InSpec</a>
      <p>Automatiza los controles de cumplimiento antes del despliegue para asegurar que las prácticas coincidan con las normas de organización.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://sigstore.dev/">Sigstore Cosign</a>
      <p>Estándariza la firma de artefactos y la verificación así que sólo se despliegan construcciones de confianza.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openpolicyagent.org/">Agente de política abierta (OPA)</a>
      <p>Fortalece las políticas de despliegue a nivel de toda la organización en todos los entornos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.defectdojo.org/">DefectoDojo</a>
      <p>Centraliza y estandariza los flujos de trabajo de seguimiento y remediación de vulnerabilidad a través de las construcciones.</p>
    </td>
  </tr>
</table>

**PO.5**
<strong>Implementar y mantener entornos seguros para el desarrollo de software:</strong> Velar por que todos los componentes de los entornos para el desarrollo de programas informáticos estén fuertemente protegidos de las amenazas internas y externas para evitar compromisos de los
ambientes o el software que se está desarrollando o manteniendo dentro de ellos. Ejemplos de entornos para el desarrollo de software incluyen el desarrollo, la construcción, la prueba y los entornos de distribución.

<br>

Para satisfacer el SSDF PO.5 en un contexto Build and Deploy utilizando herramientas de código abierto, el enfoque cambia a:

- Proteger la infraestructura CI/CD de amenazas internas y externas.

- Hardening build servers, container registries, and deployment systems.

- Garantizar entornos de construcción y despliegue son parcheados, monitoreados y controlados por el acceso.

- Prevención de código malicioso o manipulación en la cadena de suministro de software.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="14">
      <div style="padding-top: 8px; padding-bottom: 8px">
      <strong>PO.5.1:</strong>
      <p>Separar y proteger cada entorno involucrado en el desarrollo de software.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.5.2:</strong>
        <p>Puntos finales de desarrollo seguros y endurecidos (i.e., endpoints for software designers, developers, testers, builders, etc.) para realizar tareas relacionadas con el desarrollo utilizando un enfoque basado en el riesgo.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://plugins.jenkins.io/configuration-as-code/">Configuración de Jenkins como código + complemento de estrategia de rol</a>
      <p>Garantiza que Jenkins construya servidores con configs codificados y RBAC para limitar el acceso a trabajos de construcción críticos.</p>
    </td>
  </tr>
    <tr>
    <td>
      <a href="https://tekton.dev/">Tekton Pipelines</a>
      <p>Kubernetes-native CI/CD framework with RBAC.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://argo-cd.readthedocs.io/">Argo CD</a>
      <p>Implementación de GitOps con RBAC y firmaron la ejecución de compromisos para despliegues de producción.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://www.vaultproject.io/">Vault by HashiCorp</a>
      <p>Protege secretos en entornos de construcción y despliegue, evitando fugas en tuberías.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://sigstore.dev/">Sigstore Cosign</a>
      <p>Los signos construyen artefactos y los verifica antes del despliegue para asegurar que no se haya producido ninguna manipulación.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://in-toto.io/">In-toto</a>
      <p>Proporciona seguridad en la cadena de suministro de software de extremo a extremo, asegurando que cada paso en la construcción/distribución sea firmado y verificado.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://www.chef.io/products/chef-inspec">InSpec</a>
      <p>Ejecuta exploraciones de cumplimiento en curso contra servidores de desarrollo y construcción; ejecute los parámetros CIS/NIST.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://slsa.dev/">SLSA + Slsa-verificador</a>
      <p>Verifica la procedencia de la construcción, asegurando que los artefactos provienen de un entorno de construcción confiable y no comprometido.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://aquasecurity.github.io/trivy/">Trivy</a>
      <p>Escáneos construyen o despliegan contenedores de infraestructura e imágenes para vulnerabilidades y configuraciones erróneas.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://falco.org/">Falco</a>
      <p>Seguridad de tiempo de ejecución para construir y desplegar entornos para detectar comportamientos maliciosos o actividad no autorizada.</p>
    </td>
  </tr>
 <tr>
    <td>
      <a href="https://www.elastic.co/beats/auditbeat">Auditorías</a>
      <p>Monitores construyen e implementan servidores para cambios de integridad de archivos, acceso no autorizado y eventos de seguridad</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://kyverno.io/">Kyverno</a>
      <p>Ejecute las políticas de seguridad de Kubernetes en entornos de despliegue (por ejemplo, no hay cápsulas privilegiadas).</p>
    </td>
  </tr>
  </table>
