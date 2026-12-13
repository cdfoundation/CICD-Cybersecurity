---
title: "Preparar la organización (PO)"
linkTitle: "Preparar la organización (PO)"
weight: 5
layout: docs
description: >
 Preparar la organización (PO) Tareas de fase 3

---


<span id="31-preparar-la-organización-po-tareas-post-despliegue"></span>

### Preparar la organización (PO) Tareas sobre el despliegue de puestos
Las organizaciones deben asegurarse de que su gente, sus procesos y su tecnología estén preparados para realizar un desarrollo seguro de software a nivel de organización. Muchas organizaciones encontrarán algunas prácticas de PO que también serán aplicables a los subconjuntos de su desarrollo de software, como grupos o proyectos de desarrollo individuales.

<br>

**PO.1**
<strong>Definir requisitos de seguridad para el desarrollo de software</strong>: Asegurar que los requisitos de seguridad para el desarrollo de software sean conocidos en todo momento para que puedan tenerse en cuenta en todo el SDLC y la duplicación de esfuerzos se puede minimizar porque la información de los requisitos se puede recopilar una vez y compartir (por ejemplo, las políticas de la organización, los objetivos empresariales y la estrategia de gestión del riesgo) y fuentes externas (por ejemplo, leyes y reglamentos aplicables).

<br>

Para satisfacer el SSDF PO.1 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque pasa de definir simplemente a:

- Mantener y hacer cumplir tareas de PO en sistemas en vivo.

- Hacer visibles y rastreables los requisitos de tarea en entornos desplegados.

- Auditoría y actualización de métodos y procedimientos a medida que cambian las políticas internas y externas.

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
      <p>Apoya las definiciones de las políticas de seguridad como código y las aplica en los pipelines, CI/CD y tiempo de ejecución. Ejecute las políticas de tiempo de ejecución a través de integraciones con plataformas Kubernetes, Terraform y CI/CD.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.inspec.io">InspecíficaLog</a>
      <p> Auditorías periódicas desplegadas entornos contra las normas internas y externas de seguridad.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://Ortelius.io">Ortelius Evidence Store</a>
      <p> Metadatos para requisitos de seguridad asociados y de versión por servicio y despliegue, lo que permite una visibilidad continua.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.defectdojo.org">DefectoDojo</a>
      <p> Maps security findings back to specific policy controls or regulatory frameworks.</p>
    </td>
  </tr>
</table>


**PO.2**
<strong>Implementar funciones y responsabilidades:</strong> Asegúrese de que todos dentro y fuera de la organización involucrada en el SDLC estén preparados para cumplir sus funciones y responsabilidades relacionadas con el SDLC en todo el SDLC.

<br>

Para satisfacer el SSDF PO.2 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Definir y asignar funciones para quién es responsable de las configuraciones de remediación y tiempo de ejecución.

- Mantener evidencia de lo que se desplegó, quién lo desplegó, e influir en todos los activos de software.

- Garantizar la seguridad y la gestión de parches con acciones limitadas después del despliegue.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.2.1:</strong><p>Crear nuevas funciones y modificar las responsabilidades de las funciones existentes según sea necesario para abarcar todas las partes del SDLC. Examinar periódicamente y mantener las funciones y responsabilidades definidas, actualizarlas según sea necesario.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.2.2:</strong>
        <p>Proporcionar capacitación basada en el papel a todo el personal con responsabilidades que contribuyan a asegurar el desarrollo. Examinar periódicamente la competencia del personal y la capacitación basada en el papel y actualizar la capacitación según sea necesario.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.2.3:</strong>
        <p>Obtener la administración superior o autorizar el compromiso oficial para asegurar el desarrollo, y transmitir ese compromiso a todos con las funciones y responsabilidades relacionadas con el desarrollo.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://git-scm.com/">Git</a>
      <p>Rastrea la autoría y los revisores de código, y las versiones de etiquetas y documentos que los desencadenaron. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://Ortelius.io">Ortelius Evidence Store</a>
      <p>Los asociados desplegaron servicios con personas o equipos responsables, con antecedentes históricos de cambios, despliegues y funciones. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.cncf.io/projects/backstage/">Atrás del escenario</a>
      <p>Los propietarios de servicios de listas, los equipos de reserva y las rutas de escalada que hacen que la responsabilidad posterior al despliegue sea transparente en toda la organización.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.defectdojo.org">DefectoDojo</a>
      <p>Seguimiento de las conclusiones de seguridad y asignación de responsabilidades de resolución.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kubernetes.io/blog/2019/08/06/opa-gatekeeper-policy-and-governance-for-kubernetes/">Kubernetes RBAC / OPA Gatekeepr</a>
      <p>Fortalece las políticas de acceso y los límites de función en entornos de tiempo de ejecución.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://argo-cd.readthedocs.io/en/stable/">ArgoCD</a>
      <p>Garantiza que los compromisos autorizados/distribuciones sólo afectan la producción y los registros de cada promoción y devolución.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://falco.org/">Falco</a>
      <p>Detecta actividad no autorizada en tiempo de ejecución.</p>
    </td>
  </tr>
    <tr>
    <td>
      <a href="https://prometheus.io/docs/alerting/latest/alertmanager/">Prometheus + Alertmanager</a>
      <p>Alertas basadas en la propiedad/roles</p>
    </td>
  </tr>
</table>


**PO.3**
<strong>Implementar herramientas de soporte:</strong> Utilice la automatización para reducir el esfuerzo humano y mejorar la precisión, reproducibilidad, usabilidad y amplitud de las prácticas de seguridad en todo el SDLC, así como proporcionar una manera
para documentar y demostrar el uso de estas prácticas. Las herramientas y herramientas se pueden utilizar en diferentes niveles de la organización, como por ejemplo en toda la organización o proyecto específico, y pueden abordar una parte particular del SDLC, como una
construir el oleoducto.

<br>

Para satisfacer el SSDF PO.3 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Garantizar la detección de vulnerabilidades, seguimiento de SBOM, cumplimiento y aplicación de políticas para funcionar después de la liberación.

- Mantener la herramienta de automatización segura, actualizada e integrada con el entorno en vivo.

- Mantener evidencia de que la cadena de herramientas produce (por ejemplo, SBOMs, informes de escaneo) seguir siendo confiable y actual.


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
        <p>Especifique qué herramientas o tipos de herramientas deben o deben incluirse en cada cadena de herramientas para mitigar los riesgos identificados, así como cómo se integrarán los componentes de la cadena de herramientas entre sí.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.3.2:</strong>
        <p>Siga las prácticas recomendadas de seguridad para desplegar, operar y mantener herramientas y herramientas.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PO.3.3:</strong>
        <p>Configurar herramientas para generar artefactos6 de su apoyo a prácticas seguras de desarrollo de software definidas por la organización.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-track/">OWASP Dependency Track</a>
      <p>Supervisa continuamente SBOMs para CVEs recién divulgado en software implementado. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://Ortelius.io">Ortelius Evidence Store</a>
      <p> Mantiene un registro histórico de software desplegado, componentes y sus SBOMs; enlaces a los propietarios para la rendición de cuentas. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft/">Syft</a>
      <p>Genera SBOMs de imágenes de contenedores o sistemas de archivos desplegados a pedido.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://trivy.dev/docs/latest/guide/">Trivy</a>
      <p> El contenedor posterior al despliegue, el sistema de archivos y el escaneo de vulnerabilidad de paquetes; también genera SBOMs.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/quay/clair/">Clair</a>
      <p>Escaneo continuo de registros de contenedores para vulnerabilidades.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escáner de vulnerabilidad rápida para las imágenes de contenedores y los sistemas de archivos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://in-toto.io/">In-Toto</a>
      <p>Las validaciones que los artefactos desplegados coinciden con las atestaciones criptográficas del proceso de construcción.</p>
    </td>
  </tr>
    <tr>
    <td>
      <a href="https://github.com/sigstore/cosign">Sigstore cosignia</a>
      <p>Verifica las firmas de artefactos desplegados; asegura que coincidan con las construcciones aprobadas.</p>
    </td>
  </tr>
      <tr>
    <td>
      <a href="https://github.com/sigstore/rekor">Sigstore Rekor</a>
      <p>Proporciona un registro público e inmutable para firmas y datos de procedencia.</p>
    </td>
  </tr>
  <tr>
  <td>
      <a href="https://www.openpolicyagent.org/"> Agente de política abierta</a>
      <p>Aplicar políticas de seguridad y cumplimiento de los sistemas desplegados (por ejemplo, grupos de Kubernetes).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.inspec.io">Inspección</a>
      <p>Auditoría desplegó infraestructura y aplicaciones contra las bases de referencia de seguridad y las necesidades de cumplimiento.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/TheHive-Project/TheHive">La Hive</a> <p>Plataforma de respuesta de incidentes para eventos de seguridad posteriores al despliegue. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://konflux-ci.dev/">Konflux-ci fábrica de software para Tekton</a>
      <p>Ejecuta las <a href="https://in-toto.io/docs/what-is-in-toto/">En el marco</a> mediante la validación de la seguridad de la cadena de suministro</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.defectdojo.org">DefectoDojo</a>
      <p>Seguimiento de vulnerabilidades y asignación de tareas de remediación; integrar con escáneres para actualizaciones continuas.</p>
    </td>
  </tr>
</table>


**PO.4**
<strong>Definir y utilizar criterios para los controles de seguridad del software:</strong> Ayuda a asegurar que el software resultante del SDLC cumple con las expectativas de la organización definiendo y utilizando criterios para comprobar la seguridad del software durante el desarrollo.

<br>

Para satisfacer el SSDF PO.4 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Asegurar que los datos de seguridad se sigan recopilando después de la liberación.

- Los resultados de los registros, los SBOM y el escaneo se conservan y resisten al tamper.

- Los datos están protegidos para prevenir el acceso o modificación no autorizados.

- Los datos se pueden recuperar para las auditorías, las investigaciones y los controles de cumplimiento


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
        <p>Implementar procesos, mecanismos, etc. para reunir y salvaguardar la información necesaria en apoyo de los criterios.</p><br>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://falco.org/">Falco</a>
      <p>Detección de seguridad de tiempo de ejecución para contenedores y anfitriones; genera registros de eventos para comportamientos sospechosos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/Neo23x0/auditd">AuditD</a>
      <p> Captura eventos de seguridad a nivel de sistema para Linux. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/osquery/osquery">OSQuery</a>
      <p> Telemetría de punta final y monitoreo de configuración. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://grafana.com/docs/loki/latest/get-started/overview/">Prometheus y Loki</a>
      <p> Recopilar y almacenar métricas y registros en un formato deseable.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://Ortelius.io">Ortelius Evidence Store</a>
      <p>Mantiene SBOMs versionados vinculados a cada despliegue. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft/">Syft</a>
      <p>Genera SBOMs de artefactos desplegados para la vigilancia continua./p
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.open-scap.org/features/standards/">OpenSCAP</a>
      <p>Recoge y almacena datos de la exploración de cumplimiento.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/wazuh/wazuh">Wazuh SIEM</a>
      <p>SIEM con registro de auditorías, detección de amenazas y monitoreo de cumplimiento.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Detecta CVEs en imágenes desplegadas y sistemas de archivos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://in-toto.io/">In-Toto</a>
      <p>Las validaciones que los artefactos desplegados coinciden con las atestaciones criptográficas del proceso de construcción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/rekor">Sigstore Rekor</a>
      <p>Proporciona un registro público e inmutable para firmas y datos de procedencia.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.inspec.io">Inspección</a>
      <p>Auditoría desplegó infraestructura y aplicaciones contra las bases de referencia de seguridad y las necesidades de cumplimiento.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://trivy.dev/docs/latest/guide/">Trivy</a>
      <p>Exploración continua de vulnerabilidad + generación SBOM para sistemas de funcionamiento.</p>
    </td>
    </tr>
    <tr>
    <td>
      <a href="https://www.defectdojo.org">DefectoDojo</a>
      <p>Almacena y organiza resultados de análisis de seguridad; se integra con Trivy, Grype y Dependency-Track.</p>
    </td>
  </tr>
</table>


**PO.5**
<strong>Implementar y mantener entornos seguros para el desarrollo de software:</strong> Velar por que todos los componentes de los entornos para el desarrollo de programas informáticos estén fuertemente protegidos de las amenazas internas y externas para evitar compromisos de los
ambientes o el software que se está desarrollando o manteniendo dentro de ellos. Ejemplos de entornos para el desarrollo de software incluyen el desarrollo, la construcción, la prueba y los entornos de distribución.

<br>

Para satisfacer el SSDF PO.5 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Los requisitos de seguridad para su infraestructura de desarrollo siguen siendo relevantes y aplicados después de que se libere el software.

- Tus entornos de construcción, despliegue y monitoreo siguen endurecidos y adaptados.

- Usted valida continuamente que su infraestructura de desarrollo no se ha derivado de su base de referencia segura.


<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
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
      <a href="https://www.inspec.io">Inspección</a>
      <p>Ejecuta exploraciones de cumplimiento en curso contra servidores de desarrollo y construcción; ejecute los parámetros CIS/NIST.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.open-scap.org/features/standards/">OpenSCAP</a>
      <p>Comprobar la infraestructura contra las bases de referencia de seguridad definidas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/osquery/osquery">OSQuery</a>
      <p> Supervisar nodos de construcción y despliegue para cambios no autorizados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/aquasecurity/kube-bench">Kube-bench</a>
      <p>Validates Kubernetes-based build/test clusters meet CIS benchmarks.</p>
    </td>
  </tr>
   <tr>
    <td>
      <a href="https://github.com/open-policy-agent/gatekeeper">Agente de política abierta - GateKeeper</a>
      <p>Implementar reglas para la configuración de infraestructura (Kubernetes, Terraform, CI/CD).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kyverno.io/">Kyverno</a>
      <p>Kubernetes-native policy enforcement for cluster security./p
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.jenkins.io/">Jenkins</a>
      <p> Conductos de CI/CD endurecidos con controles de acceso y registros de auditoría. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sonatype/nexus-public">Nexus Repository OSS </a>
      <p> Almacene los artefactos de construcción seguras después del despliegue; aplique controles de acceso.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/goharbor/harbor">Puerto </a>
      <p>Registro de contenedores con exploración de vulnerabilidad integrada y RBAC.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/wazuh/wazuh">Wazuh SIEM</a>
      <p>Ingiere registros de seguridad de infraestructura y alertas sobre violaciones.</p>
    </td>
  </tr>
  <tr>
   <td>
      <a href="https://falco.org/">Falco</a>
      <p>Detectar actividad no autorizada en grupos de construcción/desplegamiento o nodos corredores.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/prometheus/alertmanager">Prometheus + Alertmanager</a>
      <p>Monitorear las métricas de seguridad de infraestructura y activar notificaciones. </p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://in-toto.io/">In-Toto</a>
      <p>Las validaciones que los artefactos desplegados coinciden con las atestaciones criptográficas del proceso de construcción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/rekor">Sigstore Rekor</a>
      <p>Mantener un registro de archivos de configuración de infraestructura firmados inmutables e inmutables.</p>
    </td>
  </tr>
</table>
