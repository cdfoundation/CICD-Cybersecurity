---
title: "Producir software seguro (PW)"
linkTitle: "Producir software seguro (PW)"
weight: 7
layout: docs
description: >
 Producir software seguro (PW) Tareas de fase 3

---

<span id="33-producir-software-bien-asegurado-pw-para-tareas-posteriores-al-despliegue"></span>

### Producir software seguro (PW) para tareas de despliegue de puestos

Las organizaciones deben producir software bien protegido con vulnerabilidades mínimas de seguridad en sus versiones.

<br>

**PW.1**

<strong>Software de diseño para cumplir con los requisitos de seguridad y Mitigate Riesgos de Seguridad: </strong> Identificar y evaluar los requisitos de seguridad para el software; determinar cuáles son los riesgos de seguridad que el software puede enfrentar durante el funcionamiento y cómo el diseño y la arquitectura del software deben mitigar esos riesgos; y justificar cualquier caso en que el análisis basado en riesgos indica que los requisitos de seguridad deben ser relajados o renunciados (seguro por diseño) es clave para mejorar la seguridad del software y también ayuda a mejorar la eficiencia del desarrollo.

<br>

Para satisfacer la PW.1 del SSDF en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Mantener un registro impermeable de cada componente de software en cada versión

- Para las auditorías, las investigaciones y la respuesta a la vulnerabilidad sigue siendo accesible asegurar datos de prueba

- Permitir a los compradores y usuarios de aguas abajo verificar independientemente el origen y la integridad de cada componente


<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="15">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.1.1:</strong>
        <p>Use formas de modelado de riesgos, como modelado de amenazas, modelado de ataques o mapeo de superficies de ataque para ayudar a evaluar el riesgo de seguridad para el software.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.1.2:</strong>
        <p>Seguimiento y mantenimiento de los requisitos de seguridad del software, riesgos y decisiones de diseño.</p>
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
      <p> Análisis estadístico y dinámico que se ejecuta contra bases de códigos desplegadas en espejos de escenificación para detectar patrones inseguros.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/wapiti-scanner/wapiti">Wapiti</a>
      <p>Escáner de seguridad de aplicaciones web para aplicaciones implementadas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">Zap (Zed Attack Proxy)</a>
      <p>Pruebas activas y pasivas de aplicaciones en vivo para vulnerabilidades.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://community.chef.io/tools/chef-inspec">Inspección</a>
      <p>Validaciones que las aplicaciones desplegadas cumplen normas de codificación seguras.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io">Ortelius</a>
      <p>10 minutos sincronizando a OSV.dev para la nueva detección de vulnerabilidad en artefactos desplegados.</p>
   </td>
  </tr>   <tr>
    <td>
      <a href="https://www.open-scap.org/features/standards/">OpenSCAP</a>
      <p>Sistemas de análisis para el cumplimiento de las bases de referencia relacionadas con la codificación de la seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://falco.org/">Falco</a>
      <p>Registro y Monitoreo - Detecta comportamientos inseguros a tiempo de ejecución (por ejemplo, llamadas de sistema inseguro).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://wazuh.com/">Wazuh</a>
      <p>Supervisa la aplicación y los registros del sistema operativo para eventos relacionados con la seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/Neo23x0/auditd">AuditD</a>
      <p>Captura llamadas de sistema de bajo nivel relacionadas con la ejecución de códigos.</p>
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
      <a href="https://hoppr.dev/">Hoppr</a>
      <p>Hoppr es un kit de utilidad SBOM / cadena de suministro: el procesamiento SBOM y el movimiento de los “materiales” de cadena de suministro se alinean con la colección de procedencias/mantenimiento/participación.</p>
     </td>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-track/">OWASP Dependency-Track</a>
      <p>Rastrea continuamente SBOMs para nuevas vulnerabilidades</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://trivy.dev/docs/latest/guide/">Trivy</a>
      <p>Scans implementó contenedores/sistemas de ficheros para CVEs conocidos en código y dependencias.</p>
   </td>
  </tr>
   <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escaneo de vulnerabilidad centrado para artefactos desplegados.</p>
   </td>
  </tr>
</table>


**PW.2**

<strong>Revise el diseño de software para verificar el cumplimiento de los requisitos de seguridad e información de riesgo:</strong>Ayuda a asegurar que el software satisfaga los requisitos de seguridad y atienda satisfactoriamente la información de riesgo identificada.

<br>

Para satisfacer el SSDF PW.2 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Verificación continua que implementó el código (fuente o binario) no ha sido manipulado.

- Evaluación continua de la vulnerabilidad de las aplicaciones y componentes desplegados.

- La revisión del código posterior a la liberación desencadena cuando se detecta una vulnerabilidad o un incidente.

- Pruebas verificables que el software implementado coincide con el código aprobado y revisado.


<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="13">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.2.1:</strong>
        <p>Ten (1) una persona cualificada (o personas) que no estaban involucrados con el diseño y/o (2) procesos automatizados instantáneamente en la cadena de herramientas revisan el diseño del software para confirmar y hacer cumplir que cumple con todos los requisitos de seguridad y aborda satisfactoriamente la información de riesgo identificada.</p>
      </div>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/sigstore/cosign">Sigstore Cosign</a>
      <p> Verificar los contenedores desplegados y los binarios fueron firmados a tiempo de construcción.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/sigstore/rekor">Rekore</a>
      <p> Almacene datos de verificación y certificados en un registro de tamper-evidentes.</p>
  </td>
  </tr>
  <tr>
      <td>
      <a href="https://in-toto.io/">In-Toto</a>
      <p>Asegurar que el código implementado coincida con los pasos de construcción revisados.</p>
  </td>
  </tr>
    <tr>
      <td>
      <a href="https://github.com/Tripwire/tripwire-open-source">Tripwire OSS </a>
      <p>Monitor desplegó archivos para cambios no autorizados.</p>
  </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/semgrep/semgrep/">Semgrep</a>
      <p> El examen refleja el código desplegado para cuestiones de seguridad o violaciones de las políticas.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://codeql.github.com/">GitHub CodeQL</a>
      <p>Consultas de código avanzadas para detectar patrones de vulnerabilidad.</p>
      </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/wapiti-scanner/wapiti">Wapiti</a>
      <p>Exploración de la vulnerabilidad en la Web contra los puntos finales desplegados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io">Ortelius</a>
      <p>Seguimiento de vulnerabilidades a puntos finales vivos para tiempos de remediación rápidos.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">Zap (Zed Attack Proxy)</a>
      <p>Pruebas de DAST automatizadas y manuales para aplicaciones en vivo.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sullo/nikto/">Nikto</a>
      <p>Escaneo de vulnerabilidad centrado en el servidor.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.open-scap.org/features/standards/">OpenSCAP</a>
      <p>Los resultados de mapa a las bases de referencia de cumplimiento.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://defectdojo.com/community">DefectoDojo</a>
      <p>Seguimiento de vulnerabilidades encontradas durante los exámenes posteriores al despliegue y enlace a la remediación
    </td>
  </tr>
</table>


<br>

**PW.4**

<p><strong>Reutilizar el software existente, bien asegurado cuando es factible en lugar de duplicar la funcionalidad:</strong> Disminuir los costos del desarrollo de software, acelerar el desarrollo de software, y disminuir la probabilidad de introducir vulnerabilidades de seguridad adicionales en el software mediante la reutilización de módulos de software y servicios que ya han tenido su postura de seguridad verificada. Esto es particularmente importante para el software que implementa funcionalidad de seguridad, tales como módulos criptográficos y protocolos.</p><br>
<p> Nota: PW.3 fue trasladado a PW.4 </p>

<br>

Para satisfacer la PW.4 del SSDF en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- La detección de vulnerabilidades se desarrolla continuamente en entornos de producción o equivalentes a la producción.

- Los resultados se recortan y se asignan rápidamente.

- Hay un camino automatizado o semiautomatizado para la rehabilitación (por ejemplo, parche, reconstrucción de imágenes o actualización de componentes).

- Toda actividad es auditable y está vinculada a artefactos de liberación.

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="18">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.4.1:</strong>
        <p>Adquirir y mantener componentes de software bien protegidos (por ejemplo, bibliotecas de software, módulos, middleware, frameworks) de desarrolladores comerciales, de código abierto y otros desarrolladores de terceros para su uso por el software de la organización.</p>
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
      <a href="https://git-scm.com/">Git</a>
      <p> Las tiendas firmaron informes de vulnerabilidad y metadatos de patch commit.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/rekor">Rekore</a>
      <p> Resultado del análisis de registros, remediaciones y firmas inmutablemente.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io">Ortelius</a>
      <p>Auditoría y seguimientos de retención de evidencias que entornos están ejecutando qué versión, permitiendo la redistribución selectiva de edificios reparados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://trivy.dev/docs/latest/guide/">Trivy</a>
      <p> Escaneos que ejecutan contenedores, sistemas de archivos y grupos de Kubernetes; también genera SBOMs.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escaneo de vulnerabilidad impulsado por SBOM para imágenes y directorios.</p>
    </td>
  </tr>
    <tr>
      <td>
      <a href="https://github.com/quay/claircore">Clair </a>
      <p>Monitoriza registros de contenedores para imágenes vulnerables.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openvas.org/">OpenVAS / Greenbone</a>
      <p>Escaneo de vulnerabilidad de red y host.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p>Genera SBOMs de entornos desplegados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://owasp.org/www-project-dependency-track/">OWASP Dependency-Track</a>
      <p>CWatches SBOMs for new CVEs and policy violations.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/nix-community/vulnix">Vulnix</a>
      <p>Escaneo de vulnerabilidad basado en Nix de entrada SBOM.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kyverno.io/">Kyverno</a>
      <p>Controlador de admisión nativo de Kubernetes que refuerza los umbrales de vulnerabilidad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://falco.org/">Falco</a>
      <p>Detecta anomalías de tiempo de ejecución que pueden indicar explotación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sullo/nikto/">Nikto</a>
      <p>Escaneo de vulnerabilidad centrado en el servidor.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://keel.sh/">Keel</a>
      <p>Automatiza los redespliegue de contenedores cuando se empuja una nueva imagen.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kured.dev/">Kured</a>
      <p>Reiniciar el nodo de Kubernetes automatizados para el parche del kernel.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://defectdojo.com/community">DefectoDojo</a>
      <p>Centraliza los datos de vulnerabilidad de los escáneres; asigna tareas de remediación y rastrea SLAs./p Conf
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/TheHive-Project/TheHive">La Hive</a>
      <p> Respuesta y coordinación de incidentes de vulnerabilidad urgente./p
    </td>
  </tr>
</table>


**PW.5**

<strong>Crear código fuente por Adhering to Secure Coding Practices:</strong> Disminuir el número de vulnerabilidades de seguridad en el software, y reducir los costos minimizando las vulnerabilidades introducidas durante la creación de código fuente que cumplen o superan los criterios de gravedad de la vulnerabilidad definidos por la organización.

<br>

Para satisfacer la PW.5 del SSDF en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Verificación continua de la integridad, el cumplimiento y la postura de seguridad para el software desplegado.

- Comprobaciones continuas para asegurar que el software de ejecución todavía cumple con los requisitos de seguridad que tenía en libertad.

- Detectar la deriva, las vulnerabilidades recién introducidas y los cambios de configuración.

- Mantener evidencia verificable de estos cheques con el tiempo.


<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="16">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>PW.5.1:</strong>
        <p>Siga todas las prácticas de codificación seguras que sean apropiadas para los idiomas de desarrollo y el medio ambiente para satisfacer las necesidades de la organización.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://trivy.dev/docs/latest/guide/">Trivy</a>
      <p>Exploraciones continuas de contenedores desplegados, sistemas de archivos y grupos de Kubernetes.</p>
   </td>
  </tr>
   <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Detectar CVEs en SBOMs desplegados o imágenes.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/quay/claircore">Clair </a>
      <p>Escaneo de vulnerabilidad continuo para las imágenes del registro.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p> Generar SBOMs de sistemas operativos para la vigilancia continua.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://community.chef.io/tools/chef-inspec">Inspección</a>
      <p> Definir y ejecutar controles de cumplimiento (CIS, NIST, org-specific policies) contra entornos desplegados.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.open-scap.org/features/standards/">OpenSCAP</a>
      <p>Evaluar los sistemas de ejecución contra las bases de referencia de seguridad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/aquasecurity/kube-bench">Kube-bench </a>
      <p>Validar los despliegues de Kubernetes contra los parámetros de referencia de la CEI.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/aquasecurity/kube-hunter/">Kube-hunter </a>
      <p>Identifique las posibles rutas de ataque en los grupos Kubernetes desplegados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://falco.org/">Falco</a>
      <p>Detectar cambios de tiempo de ejecución en archivos, procesos y comportamiento de red.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://aide.github.io/">AIDE</a>
      <p>El monitoreo de integridad de archivos para asegurar que los binarios/configs no se alteran.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://osquery.io/">osquery</a>
      <p>Sistema de consultas para detectar cambios de configuración no autorizados.</p>
      </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openpolicyagent.org/">Agente de política abierta</a>
      <p>Aplicar políticas de cumplimiento continuas en tiempo de ejecución.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kyverno.io/">Kyverno</a>
      <p>Kubernetes-native policy engine to prevent insecure updates.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://defectdojo.com/community">DefectoDojo</a>
      <p>Centralizar los resultados de verificación y seguir las cuestiones con el tiempo./p
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/sigstore/rekor">Rekor</a>
      <p>Almacene los informes de verificación firmados en un libro mayor a prueba de manipulación.</p>
    </td>
  </tr>
</table>

**PW.6**

<strong>Configurar los procesos de compilación, intérprete y construcción para mejorar la seguridad ejecutable:</strong> Disminuir el número de vulnerabilidades de seguridad en el software y reducir costos eliminando vulnerabilidades antes de que se produzcan pruebas.

<br>

Para satisfacer la PW.6 del SSDF en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Ejecutar escaneos programados en contenedores en funcionamiento, VMs y registros; integrarse con monitoreo SBOM

- Mantener SBOMs para el software implementado; monitorear nuevos CVEs.

- Resultados de los resultados (CVSS, EPSS); prioriza las correcciones basadas en la severidad &quot; explotabilidad.

- Auto-recompild/redeploy cuando se encuentran disponibles imágenes parcheadas.

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="9">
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
      <a href="https://trivy.dev/docs/latest/guide/">Trivy</a>
      <p>Trivy ejecuta escáneres semanales en todas las imágenes de contenedores de producción y anfitriones → resultados se firman y se registran en Rekor.</p>
   </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p>Regenera SBOMs para artefactos desplegados, y marca nuevos CVEs.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://defectdojo.com/community">DefectoDojo</a>
      <p>CVSS puntuación + asignación SLA a los propietarios./p
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://keel.sh/">Keel</a>
      <p>Auto-reconstrucción/redistribución cuando las imágenes reparadas están disponibles</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://kured.dev/">Kured</a>
      <p>Reiniciar el nodo de Kubernetes automatizados para el parche del kernel.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://argoproj.github.io/rollouts/">Argo Rollouts</a>
      <p> Utilizar rollos canarios/apilados para versiones parcheadas.</p>
  </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.openvas.org/">OpenVAS</a>
      <p>Ejecute los escaneos programados en contenedores en funcionamiento, VMs y registros; integre con el monitoreo SBOM</p>
    </td>
  <tr>
    <td>
      <a href="https://github.com/sigstore/rekor">Rekor</a>
      <p>Almacene registros firmados de detección, triaje, fijación y verificación</p>
  </td>
  </tr>
</table>


**PW.7**

<strong>Revise y/o analice el Código legible para identificar vulnerabilidades y verificar el cumplimiento de los requisitos de seguridad:</strong> Ayuda a identificar vulnerabilidades para que puedan ser corregidos antes de que el software sea liberado para prevenir la explotación. Utilizar métodos automatizados reduce el esfuerzo y los recursos necesarios para detectar vulnerabilidades. El código legible por humanos incluye código fuente, scripts y cualquier otra forma de código que una organización considere legible por humanos.

<br>

Para satisfacer la PW.7 del SSDF en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Mantenga un registro que muestre que la versión desplegada pasó por el proceso de revisión de código requerido de la organización y/o análisis automatizado.

- Asegúrese de que todos los parches de emergencia/hotfix empujados después del despliegue también son revisados o analizados, incluso si se hace después de la liberación.

- Mantener la prueba auditiva-Ley

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="5">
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
      <a href="https://github.com/semgrep/semgrep">Semgrep</a>
      <p> Ejecute SAST contra el código exacto vinculado a los binarios desplegados; incluya el análisis de dependencia</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://codeql.github.com/">GitHub CodeQL</a>
      <p>Análisis de código de re-correo en espejos de producción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://defectdojo.com/community">DefectoDojo</a>
      <p>Mantiene registros inmutables de todas las revisiones, aprobaciones y funcionamientos de análisis automatizados</p>
    </td>
  <tr>
    <td>
      <a href="https://github.com/sigstore/rekor">Rekor</a>
      <p>Firmas firmadas, historia de rama protegida, resultados de escaneo.</p>
    </td>
  </tr>
</table>


**PW.8**

<strong>Probar Código ejecutable para identificar vulnerabilidades y verificar el cumplimiento de los requisitos de seguridad:</strong> Ayuda a identificar vulnerabilidades para que puedan ser corregidos antes de que el software sea liberado para prevenir la explotación. Usando métodos automatizados reduce el esfuerzo y los recursos necesarios para detectar vulnerabilidades y mejora la trazabilidad y repetibilidad. El código ejecutable incluye binarios, ejecutados directamente portecode y código fuente,
y cualquier otra forma de código que una organización considere ejecutable.

<br>

Para satisfacer la PW.8 del SSDF en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Pruebas continuas ejecutables desplegadas para vulnerabilidades

- Verificar el cumplimiento de los requisitos de seguridad

- Feed Findings Back into Development

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="9">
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
      <p>Scans implementó contenedores/sistemas de ficheros para CVEs conocidos en código y dependencias.</p>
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
      <a href="https://ortelius.io">Ortelius</a>
      <p>10 minutos sincronizando a OSV.dev para la nueva detección de vulnerabilidad en artefactos desplegados.</p>
   </td>
  </tr>
  <tr>
      <td>
      <a href="https://www.openvas.org/">OpenVAS / Greenbone</a>
      <p>Escaneo de vulnerabilidad de red y host.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://community.chef.io/tools/chef-inspec">Inspección</a>
      <p>Resultado del análisis de mapas a las normas de seguridad (NIST, CIS, OWASP ASVS)</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.open-scap.org/features/standards/">OpenSCAP</a>
      <p>Salidas de exploración de cumplimiento, perfiles de referencia, docs de excepción.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/wapiti-scanner/wapiti">Wapiti</a>
      <p>DAST, fuzzing, y monitoreo de tiempo de ejecución para detectar comportamiento inseguro</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.zaproxy.org/">Zap (Zed Attack Proxy)</a>
      <p>DAST/fuzzing reports.</p>
    </td>
  </tr>
</table>


**PW.9**

<strong>Configurar software para tener configuraciones seguras por defecto: </strong> Ayudar a mejorar la seguridad del software en el momento de la instalación para reducir la probabilidad de que el software se despliegue con ajustes de seguridad débiles, lo que pone en mayor riesgo de compromiso.

<br>

Para satisfacer la PW.9 del SSDF en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Comprobar software e infraestructura desplegadas contra la base de configuración segura de la organización (por ejemplo, NIST 800-53, CIS Benchmarks, DISA STIGs).

- Utilizar herramientas de gestión de políticas como código y configuración para mantener los sistemas desplegados en cumplimiento.

- Integrar los controles de configuración en el monitoreo de tiempo de ejecución

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="9">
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
      <a href="https://ortelius.io">Ortelius</a>
      <p>Monitorea continuamente la deriva en configuraciones de contenedores.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://community.chef.io/tools/chef-inspec">Inspección</a>
      <p>Comparar los sistemas desplegados con las bases de datos de configuración seguras (NIST, CIS, STIG)</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.open-scap.org/features/standards/">OpenSCAP</a>
      <p>Comparar los sistemas desplegados con las bases de datos de configuración seguras (NIST, CIS, STIG).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://falco.org/">Falco</a>
      <p>Monitorear continuamente los cambios de configuración; desviaciones de alerta o auto-remediación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://wazuh.com/">Wazuh</a>
      <p>Registros de detección de derivaciones, acciones de rehabilitación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/ansible/ansible-examples">Ansible</a>
      <p>Gestión de políticas como código y configuración para asegurar que todos los despliegues coincidan con la base de referencia</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/saltstack/salt">Saltstack</a>
      <p>Config playbooks, enforcement logs, policy change history.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://git-scm.com/">Git</a>
      <p>Almacene los resultados del escaneo firmados y los registros de detección de deriva en sistemas de tamper-evidentes.</p>
    </td>
  </tr>
</table>
