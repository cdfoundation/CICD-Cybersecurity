---
title: "Responder a las vulnerabilidades (RV)"
linkTitle: "Responder a las vulnerabilidades (RV)"
weight: 8
layout: docs
description: >
 Responder a las vulnerabilidades (RV) Tareas de la fase 2

---



<span id="24-responder-a-vulnerabilidades-rv-para-tareas-de-build-y-deploy"></span>

### Responder a las vulnerabilidades (RV) for Build and Deploy Tasks

Responder a las vulnerabilidades (RV): Las organizaciones deben identificar vulnerabilidades residuales
en sus lanzamientos de software y responder adecuadamente para abordar esas vulnerabilidades y evitar que ocurran otras similares en el futuro.


<br>

**RV.1**

<strong>Identifique y confirme las vulnerabilidades en una base continua: </strong> Ayuda a asegurar que las vulnerabilidades se identifiquen más rápidamente para que puedan ser remediadas más rápidamente de acuerdo con el riesgo, reduciendo la ventana de oportunidad para los atacantes.

<br>

Para satisfacer el SSDF RV.1 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque cambia a la recopilación continua de información de vulnerabilidad (VDP + fuentes públicas), monitorear componentes y confirmar problemas en versiones soportadas.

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
      <a href="https://github.com/google/osv-scanner">OSV-Scanner</a>
      <p>Explora continuamente manifiestos/bloqueos contra OSV; genial para confirmar nuevas revelaciones en todas las versiones soportadas..</p>
    </td>
  </tr>
   <tr>
      <td>
      <a href="https://oretlius.io">Ortelius</a>
      <p>Sincroniza continuamente versiones de Software Bill of Material de artefactos construidos a OSV.dev informando sobre vulnerabilidades descubiertas post-build.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://osv.dev">Base de datos de vulnerabilidad de OSV</a>
      <p>Consulta la base de datos de vulnerabilidad OSV.dev para paquetes de código abierto CVEs.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Escanea imágenes de contenedores y SBOMs para vulnerabilidades conocidas.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://vulners.com">Vulners CLI/API</a>
      <p>Agrega múltiples fuentes de vulnerabilidad pública.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/intel/cve-bin-tool">cve-bin-tool</a>
      <p>Comprobaciones de binarios instalados para CVEs conocida.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/semgrep/semgrep">Semgrep</a>
      <p>SAST para varios idiomas; reglas personalizables. Ejecutar en fusión a rama principal.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/PyCQA/bandit">Bandido</a>
      <p>Python forro de seguridad. Añadir a la etapa de construcción del proyecto Python.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://www.sonarsource.com/products/sonarqube/">SonarQube Community Edition</a>
      <p>Controles de calidad SAST. Ejecute en paso de construcción; bloque despliegue si se encuentran problemas de alta perseverancia.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://www.zaproxy.org">OWASP ZAP</a>
      <p>DAST; escaneos pasivos rápidos en la aplicación de estadificación implementada.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://docs.github.com/en/code-security/">Política de seguridad de GitHub</a>
      <p>Localización de políticas públicas para reporteros.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://disclose.io">Disclose.io plantillas</a>
      <p>Vulnerability Disclosure Program.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/ossf/oss-vulnerability-guide">OpenSSF Vulnerability Disclosure Guide</a>
      <p>Playbook para la implementación de la divulgación.</p>
    </td>
  </tr>

</table>


**RV.2**

<strong>Evaluar, priorizar y corregir vulnerabilidades:</strong> Ayudar a asegurar que
las vulnerabilidades se remedian de acuerdo con el riesgo de reducir la ventana de oportunidad para los atacantes.

<br>

Para satisfacer el SSDF RV.2 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque cambia a:

- Grabación de cada vulnerabilidad

- Análisis del riesgo (explotación &quot; impacto &quot;)

- Elige respuestas, publica asesorías y entrega remediaciones a través de mecanismos de confianza; incluye mitigación temporal cuando sea necesario.\


<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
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
      <a href="https://github.com/guacsec/guac">GUAC</a>
      <p>Aggregates SBOMs, attestations, and vulns to understand blast radius and prioritize fixes. </p>
    </td>
     <tr>
      <td>
      <a href="https://github.com/renovatebot/renovate">Renovar</a>
      <p>Automatiza las actualizaciones de dependencia y las relaciones públicas con las políticas de concienciación sobre el riesgo.</p>
    </td>
  </tr>
   <tr>
      <td>
      <a href="https://oretlius.io">Ortelius</a>
      <p>Muestra el radio de explosión de cada vulnerabilidad en entornos vivos.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/DefectDojo/django-DefectDojo">DefectoDojo</a>
      <p>Centraliza las vulnerabilidades de las herramientas SAST/DAST/SCA; añade la puntuación de riesgos.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/DependencyTrack/dependency-track">OWASP Dependency-Track</a>
      <p>SBOM-based vuln tracking, includes CVSS scoring and metadata.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://www.first.org/epss/">EPSS (Exploit Prediction Scoring System)</a>
      <p>Tasas de probabilidad de explotación para CVEs (priorización basada en los riesgos).</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://vulners.com">Vulners API</a>
      <p>Proporciona enlaces de explotación, PoCs y contexto adicional por CVE.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://www.first.org/cvss/calculator/">Calculadora CVSS (FIRST)</a>
      <p>Anotación de impacto estandarizada para apoyar las decisiones de triage.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://sigstore.dev">Sigstore / Cosign</a>
      <p>Señalar obras remediadas antes de desplegar (mecanismo de ejecución fiable).</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://coreruleset.org">OWASP ModSecurity CRS</a>
      <p>Reglas de WAF temporales para mitigar los buitres web no pareados.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/falcosecurity/falco">Falco</a>
      <p>Detección de tiempo de ejecución y mitigación para los problemas de contenedores no parpachados/Kubernetes.</p>
    </td>
  </tr>
</table>

<br>

**RV.3**

<p><strong>Analizar las vulnerabilidades para identificar sus causas raíz: </strong> Ayuda a reducir la frecuencia de vulnerabilidades en el futuro.</p><br>

<br>

Para satisfacer el SSDF RV.3 en un contexto de construcción e implementación utilizando herramientas de código abierto, el enfoque cambia a:

- Capturing root causes &quot; lessons learned

- Detectando patrones recurrentes con el tiempo


<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.3.1:</strong>
        <p>Analizar las vulnerabilidades identificadas para determinar sus causas profundas.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.3.2:</strong>
        <p>Analizar las causas profundas a lo largo del tiempo para identificar patrones, como una práctica de codificación segura particular que no se sigue sistemáticamente</p>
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
      <a href="https://github.com/semgrep/semgrep">Semgreps</a>
      <p>Escribir reglas específicas de org para detectar el patrón de causa raíz; el escaneo repos para erradicar clases de errores.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://codeql.github.com">CodeQL</a>
      <p>Las consultas de código profundo para identificar los constructos de codificación precisos que conducen a los buitres.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://www.sonarsource.com/products/sonarqube/downloads/">SonarQube CE</a>
      <p>Proporciona trazas de cuestiones, violaciones de normas y puntos de interés, incluidos los indicadores de causa raíz.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/DefectDojo/django-DefectDojo">DefectoDojo</a>
      <p>Pistas vulnes + metadatos, permite adjuntar notas de causa raíz por tema.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/DependencyTrack/dependency-track">Dependencia-Track</a>
      <p>Seguimiento a largo plazo de los componentes vulnerables para ver problemas recurrentes de dependencia.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/grafeas/grafeas">Grafeas</a>
      <p>Metadata API para el seguimiento de los eventos de seguridad a través de builds/releases.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/fkie-cad/cwe_checker">cwe-checker</a>
      <p>Detecta patrones de debilidad (CWEs) en binarios, útiles para artefactos compilados.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/joernio/joern">Joern</a>
      <p>Plataforma de análisis de código de código de código abierto para patrones de caza de errores a escala.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://owaspsamm.org">OpenSAMM (OWASP Software Assurance Maturity Model)</a>
      <p>Marco para mejorar las prácticas seguras del ciclo de vida de los dev.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/ossf/scorecard">OpenSSF Scorecards</a>
      <p>Automates recuperan cheques de seguridad (protección de ramas, fijación de dependencia, endurecimiento de CI).</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/usnistgov/OSCAL">OSCAL (NIST)</a>
      <p>Estándar para documentar el cumplimiento + mejoras de seguridad de SDLC.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/ossf/allstar">Allstar (por OpenSSF)</a>
      <p>Fortalece las políticas de seguridad en todo GitHub orgs/repos.</p>
    </td>
  </tr>
</table>
