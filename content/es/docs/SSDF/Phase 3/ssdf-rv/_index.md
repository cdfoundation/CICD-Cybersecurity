---
title: "Responder a las vulnerabilidades (RV)"
linkTitle: "Responder a las vulnerabilidades (RV)"
weight: 8
layout: docs
description: >
 Responder a las vulnerabilidades (RV) Tareas de fase 3

---


<span id="34-responder-a-vulnerabilidades-rv-tareas-posteriores-al-despliegue"></span>

### Responder a las vulnerabilidades (RV) Tareas sobre el despliegue de puestos

Responder a las vulnerabilidades (RV): Las organizaciones deben identificar vulnerabilidades residuales
en sus lanzamientos de software y responder adecuadamente para abordar esas vulnerabilidades y evitar que ocurran otras similares en el futuro.


<br>

**RV.1**

<strong>Identifique y confirme las vulnerabilidades en una base continua: </strong> Ayuda a asegurar que las vulnerabilidades se identifiquen más rápidamente para que puedan ser remediadas más rápidamente de acuerdo con el riesgo, reduciendo la ventana de oportunidad para los atacantes.

<br>

Para satisfacer el SSDF RV.1 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Explorando continuamente entornos en vivo para nuevas vulnerabilidades

- Correlación de vulnerabilidades detectadas a componentes desplegados y datos SBOM

- Validación de si las vulnerabilidades son explotables en el entorno específico

- Priorización de la remediación basada en la gravedad, la explotación y el impacto operacional


<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.1.1:</strong>
        <p>Reunir información de los compradores de software, usuarios y fuentes públicas sobre vulnerabilidades potenciales en el software y componentes de terceros que el software utiliza, e investigar todos los informes creíbles.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.1.2:</strong>
        <p>Revise, analice y/o pruebe el código del software para identificar o confirmar la presencia de vulnerabilidades previamente no detectadas.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.1.3:</strong>
        <p>Tener una política que aborde la divulgación de la vulnerabilidad y la rehabilitación, y cumplir las funciones, responsabilidades y procesos necesarios para apoyar esa política.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://dependencytrack.org">OWASP Dependency Track</a>
      <p> Integra con SBOMs en vivo para detectar y alertar sobre vulnerabilidades después de la liberación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io">Ortelius</a>
      <p>Enlaces detectados vulnerabilidades directamente a las versiones de servicio implementadas para trazabilidad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.defectdojo.org">DefectoDojo</a>
      <p>Central vulnerability management hub with metrics and tracking.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://aquasecurity.github.io/trivy">Trivy</a>
      <p>Identificar vulnerabilidades en imágenes ya desplegadas en entornos Kubernetes o Docker.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Funciona con SBOM generados por Syft para comprobar continuamente nuevas CVEs.</p>
   </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.open-scap.org/">OpenSCAP</a>
      <p>Proporcione escaneos de cumplimiento programados junto con controles de vulnerabilidad.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/openvex">VEX (Vulnerabilidad Exploitability eXchange) + OpenVEX</a>
      <p>Ayuda a los equipos a priorizar la remediación filtrando vulnerabilidades no explotables.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p>MFeed vive SBOMs en escáneres como Dependency-Track o Grype.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://hoppr.dev/">Hoppr</a>
      <p>Hoppr es un kit de utilidad SBOM / cadena de suministro: el procesamiento SBOM y el movimiento de los “materiales” de cadena de suministro se alinean con la colección de procedencias/mantenimiento/participación.</p>
    </td>
  </tr>
</table>


**RV.2**

<strong>Evaluar, priorizar y corregir vulnerabilidades:</strong> Ayudar a asegurar que
las vulnerabilidades se remedian de acuerdo con el riesgo de reducir la ventana de oportunidad para los atacantes.

<br>

Para satisfacer el SSDF RV.2 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Determinación de las vulnerabilidades que más importan en el contexto desplegado

- Utilización de los requisitos de explotación, impacto empresarial y cumplimiento para la priorización

- Ejecutar medidas oportunas de remediación o mitigación en entornos vivos

- Seguimiento del estado de la remediación para el cierre con los registros de auditoría

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="8">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.2.1:</strong>
        <p>Analizar cada vulnerabilidad para reunir suficiente información sobre el riesgo para planificar su remediación u otra respuesta de riesgo.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.2.2:</strong>
        <p>Planifique y aplique respuestas de riesgo para las vulnerabilidades.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.defectdojo.org">DefectoDojo</a>
      <p>Centraliza la puntuación de riesgos, la gestión del flujo de trabajo y la presentación de informes para el progreso de la remediación.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://dependencytrack.org">OWASP Dependency Track</a>
      <p>Proporciona priorización de vulnerabilidad en tiempo real e integra con sistemas de seguimiento de problemas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io">Ortelius</a>
      <p>Permite priorizar la remediación específica del medio ambiente y evaluar los efectos.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.jenkins.io">Jenkins</a> + <a href="https://www.openpolicyagent.org">OPA (Agente de política abierta)</a>
      <p>Ejecute la remediación SLAs y automatice los despliegues de versiones fijas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/grype">Trivy</a> + <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escaneo continuo más integración con CI/CD para empujar artefactos parcheados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.github.com">GitHub/GitLab Issues + Automation Bots</a>
      <p>Asegura que no se deje la vulnerabilidad sin una acción de remediación rastreada.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/aquasecurity/kube-bench ">Kubebench</a> + <a href="https://falco.org ">Falco (Seguridad en tiempo de ejecución)</a>
      <p>Proporciona señales en tiempo real para priorizar las soluciones de seguridad operativas.</p>
    </td>
  </tr>
</table>

<br>

**RV.3**

<p><strong>Analizar las vulnerabilidades para identificar sus causas raíz: </strong> Ayuda a reducir la frecuencia de vulnerabilidades en el futuro.</p><br>

<br>

Para satisfacer el SSDF RV.3 en un contexto posterior al despliegue utilizando herramientas de código abierto, el enfoque cambia a:

- Determinación de si se originó en codificación, dependencias, procesos de construcción o configuraciones de despliegue

- Documentación de las lecciones aprendidas para prevenir la recurrencia

- Los resultados del análisis de alimentación se remontan a los requisitos de seguridad, tuberías y formación de desarrolladores

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="9">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.3.1:</strong>
        <p>Analizar las vulnerabilidades identificadas para determinar sus causas profundas.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.3.2:</strong>
        <p>Analizar las causas profundas a lo largo del tiempo para identificar patrones, como una práctica de codificación segura particular que no se sigue de forma sistemática.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.3.3:</strong>
        <p>Revise el software para vulnerabilidades similares para erradicar una clase de vulnerabilidades, y fijarlos proactivamente en lugar de esperar informes externos.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.3.4:</strong>
        <p>Revise el proceso de SDLC, y actualicelo si es apropiado para prevenir (o reducir la probabilidad de) la causa raíz recurrente en las actualizaciones del software o en el nuevo software que se crea.</p>
      </div>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://ortelius.io">Ortelius</a>
      <p>Apoya el análisis forense mediante el seguimiento de cuándo y dónde entró en el sistema un componente vulnerable.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.defectdojo.org">DefectoDojo</a>
      <p>Maintains historical data to identify trends in vulnerability origins.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com">GitHub</a>
      <p>Apoya la trazabilidad forense y la rendición de cuentas en el análisis de las causas profundas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://github.com/anchore/syft ">Syft</a> + <a href="https://dependencytrack.org">Pista de dependencia</a>
      <p>Permite el análisis SBOM de versión-diff para las investigaciones de causas profundas.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://semgrep.dev">Semgrep</a>
      <p>Ayuda a determinar si las vulnerabilidades se derivan de cuestiones de nivel de código.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://www.open-scap.org">OpenSCAP</a>
      <p>Permite el mapeo de raíz a las debilidades de configuración.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://aquasecurity.github.io/trivy">Trivy</a> + <a href="https://github.com/anchore/grype">Grype</a>
      <p> Proporciona contexto temporal para los plazos de causa raíz.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href=" https://osquery.io">OSQuery</a>
      <p>Apoya la inspección profunda durante la vulnerabilidad forense.</p>
    </td>
  </tr>
</table>
