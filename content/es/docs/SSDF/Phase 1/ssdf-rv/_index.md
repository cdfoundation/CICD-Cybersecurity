---
title: "Responder a las vulnerabilidades"
linkTitle: "Responder a las vulnerabilidades (RV)"
weight: 8
layout: docs
description: >
 Responder a las vulnerabilidades (RV) Tareas de fase 1

---


<span id="14-responder-a-vulnerabilidades-rv-para-tareas-de-código-y-prebuild"></span>

### Responder a las vulnerabilidades (RV) para tareas de código y preparación

Responder a las vulnerabilidades (RV): Las organizaciones deben identificar vulnerabilidades residuales en sus lanzamientos de software y responder adecuadamente para abordar esas vulnerabilidades y evitar que ocurran otras similares en el futuro.


<br>

**RV.1**

<strong>Identifique y confirme las vulnerabilidades en una base continua: </strong> Ayuda a asegurar que las vulnerabilidades se identifiquen más rápidamente para que puedan ser remediadas más rápidamente de acuerdo con el riesgo, reduciendo la ventana de oportunidad para los atacantes.

<br>

Para satisfacer SSDF RV.1 en un código y el contexto precompilado utilizando herramientas de código abierto, el enfoque cambia para detectar y remediar vulnerabilidades antes de que se construya cualquier artefacto, por lo que las correcciones suceden en código/recursos principales, no después del embalaje.

<br>

<table style="width:100%">
  <tr>
    <th style="width: 30%">Tareas</th>
    <th style="width: 70%">Herramientas</th>
  </tr>
  <tr>
    <td rowspan="50">
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.1.1:</strong><p>Reunir información de los compradores de software, usuarios y fuentes públicas sobre vulnerabilidades potenciales en el software y componentes de terceros que el software utiliza, e investigar todos los informes creíbles.</p>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
      <p>RV.1.2: Revisar, analizar y/o probar el código del software para identificar o confirmar la presencia de vulnerabilidades previamente no detectadas.</p><br>
      </div>
      <div style="padding-top: 8px; padding-bottom: 8px">
        <strong>RV.1.3:</strong>
        <p>a policy that addresses vulnerability disclosure and remediation, and implement the roles, responsibilities, and processes needed to support that policy.</p>
      </div>
</td>
  </tr>
   <tr>
      <td>
      <a href="https://github.com/google/osv-scanner">OSV-Scanner</a>
      <p>Escaneos árboles fuente y archivos manifiesto/bloqueo contra OSV para vulnerabilidades conocidas para el descubrimiento temprano en el desarrollo.</p>
    </td>
  </tr>
   <tr>
      <td>
      <a href="https://ortelius.io">Ortelius Evidence Store</a>
      <p>Sincroniza continuamente versiones de Software Bill of Material de artefactos construidos a OSV.dev informando sobre vulnerabilidades descubiertas post-build.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://semgrep.dev">Semgrep</a>
      <p>SAST basado en normas en PRs/CI para vulnerabilidades previamente no detectadas. Herramienta de análisis estadístico utilizada para buscar código, encontrar fallos y aplicar normas de código en varias etapas del ciclo de desarrollo (editor, compromiso e integración continua - CI). </p>
    </td>
  </tr>
  <tr>
      <td>
      <a href=" https://owasp.org/www-project-dependency-check/">OWASP Dependency Check</a>
      <p>SCA para muchos ecosistemas; se ejecuta en CI, produce SARIF/HTML. La dependencia basada en CVE coincide con la retroalimentación en tiempo de código.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/aquasecurity/trivy">Trivy</a>
      <p>Puede fuente / bloques y IaC antes de construir. Todo en uno SCA + IaC cheques de error Prebuild.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href=" https://github.com/anchore/syft">Syft</a>
      <p>Generar SBOM (CycloneDX/SPDX) directamente de la fuente. Datos de composición/probación para potenciar el descubrimiento RV.1.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Directorios de fuentes de exploración o proyecto de ley de materiales (de Syft) para vulnerabilidades. Acoplamiento preciso a través de SBOM + integración de CI flexible.</p>
    </td>
  </tr>
 <tr>
      <td>
      <a href="https://www.sonarsource.com/">SonarQube Community</a>
      <p>Los desarrolladores pueden inspeccionar continuamente la calidad del código para detectar fallos, olores de código y vulnerabilidades de seguridad sin ejecutar el código.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://codeql.github.com/">CodeQL</a>
      <p>Desarrollado por GitHub, desarrolladores e investigadores de seguridad pueden analizar bases de código para vulnerabilidades de seguridad, fallos y otros problemas de calidad de código.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://bandit.readthedocs.io/">Bandido (Python)</a>
      <p>Una herramienta de análisis estática diseñada para identificar vulnerabilidades de seguridad comunes en el código Python.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://brakemanscanner.org/">Brakeman (Rails)</a>
      <p>Escáner de vulnerabilidad diseñado específicamente para aplicaciones Ruby en Rails.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://find-sec-bugs.github.io/">FindSecBugs (Java)</a>
      <p>Herramienta de análisis de códigos estática diseñada para aplicaciones Java, utilizada para identificar vulnerabilidades de seguridad potenciales dentro del código.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://gitleaks.io/">Gitleaks</a>
      <p>Evitar secretos codificados en código y configs.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://www.conftest.dev/">Confeso</a>
      <p>Conftest es una utilidad para ayudarle a escribir pruebas contra datos de configuración estructurados.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://hoppr.dev/">Hoppr</a>
      <p>Hoppr es un kit de utilidad SBOM / cadena de suministro: el procesamiento SBOM y el movimiento de los “materiales” de cadena de suministro se alinean con la colección de procedencias/mantenimiento/participación.</p>
     </td>
</table>


**RV.2**

<strong>Evaluar, priorizar y corregir vulnerabilidades:</strong> Ayudar a asegurar que
las vulnerabilidades se remedian de acuerdo con el riesgo de reducir la ventana de oportunidad para los atacantes.

<br>

Para satisfacer SSDF RV.2 en un código y el contexto precompilado utilizando herramientas de código abierto, el enfoque cambia a:

- Grabación de cada vulnerabilidad

- Análisis del riesgo (explotación &quot; impacto &quot;)

- Elige respuestas, publica asesorías y entrega remediaciones a través de mecanismos de confianza; incluye mitigación temporal cuando sea necesario.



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
      <a href="https://www.defectdojo.org/">OWASP DefectoDojo</a>
      <p>Resultados del escáner ingest (Semgrep/Grype/Trivy/etc.) para de-dupe, severidad, propiedad y flujo de trabajo. Trigo de vulnerabilidad central y seguimiento de riesgo ligado a repos.</p>
    </td>
  </tr>
  <tr>
      <td>
      <a href="https://ortelius.io">Ortelius Evidence Store</a>
      <p>Muestra el radio de explosión de cada vulnerabilidad en entornos vivos.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://vuls.io/">Vulns</a>
      <p>Escáner de vulnerabilidad sin agentes que analiza los paquetes instalados y los mapas a los datos CVE con la puntuación CVSS. Proporciona recomendaciones de severidad, explotación y remediación; puede integrarse con los flujos de trabajo de parche.</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://dependencytrack.org/">Dependencia-Track</a>
      <p>Plataforma continua de análisis de componentes basada en SBOM. Enriquece vulnerabilidades con metadatos (severidad, explotabilidad, impacto en las políticas).</p>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://cyclonedx.org/capabilities/vex/">VEX</a>
      <p>VEX puentea la brecha entre identificar vulnerabilidades potenciales (SBOM) y determinar su riesgo real en un entorno específico. Permite a las organizaciones priorizar los esfuerzos de rehabilitación centrándose en las vulnerabilidades que son verdaderamente explotables y requieren atención inmediata.</p>
    </td>
  </tr>
</table>

<br>

**RV.3**

<p><strong>Analizar las vulnerabilidades para identificar sus causas raíz: </strong> Ayuda a reducir la frecuencia de vulnerabilidades en el futuro.</p><br>

<br>

Para satisfacer SSDF RV.3 en un código y el contexto precompilado utilizando herramientas de código abierto, el enfoque cambia a:

- Identificar vulnerabilidades en código fuente y manifiestos de dependencia antes de construir, utilizando generación SBOM, SCA y SAST

- Confirmando hallazgos eliminando falsos positivos y documentando pruebas mínimas para la rehabilitación

- Forzar velos tempranos tales como la fijación de la versión, las listas de denegación y el escaneo secreto para bloquear los riesgos conocidos

- Normalizar, deduplicar y priorizar los hallazgos basados en la severidad, la explotabilidad y el contexto de uso

- Aplicar puertas impulsadas por políticas en PRs para bloquear vulnerabilidades de alto riesgo y automatizar actualizaciones de dependencia segura

- Asignar propiedad, exigir disposición para cada hallazgo, y gobernar excepciones con exenciones con plazo fijo o registros VEX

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
    <a href=" https://spotbugs.github.io ">SpotBugs</a> + <a href=" https://spotbugs.github.io ">FindSecBugs</a>
    <p>Mantiene un reglamento de “guardrail” para cuestiones históricas. Proporciona la erradicación de la clase de patrones a través de los módulos.</p>
  </td>
  </tr>
  <tr>
      <td>
      <a href="https://semgrep.dev">Semgrep</a>
      <p>Encode RCAs as rules (por ejemplo, prohibir las API inseguras, hacer cumplir los desinfectantes) y correr en PRs. Atrapa la clase de bicho que causó el incidente.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/ossf/scorecard">OpenSSF Scorecard</a>
      <p>Monitor de las señales de higiene de reposo (Protección de sucursales, dependencia-pinning, fuzzing, etc.) controles preventivos alineados a los temas de la raíz.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://codeql.github.com/">Codeql</a>
      <p>Query codebases to trace vulnerability origins (por ejemplo, encontrar todos los puntos de inyección).</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://www.sonarsource.com/">SonarQube Community</a>
      <p>Identifica las violaciones de normas de calidad/seguridad que pueden indicar problemas de codificación sistémicos.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://www.defectdojo.org/">DefectoDojo</a>
      <p>Los resultados del escáner Aggregates por lo que los patrones en los tipos de vulnerabilidad son más fáciles de detectar.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://dependencytrack.org/">Dependencia-Track</a>
      <p>Rastrea los componentes vulnerables y muestra problemas recurrentes relacionados con la dependencia.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/anchore/grype">Grype</a>
      <p>Un escáner de vulnerabilidad para las imágenes de contenedores y los sistemas de archivos.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://github.com/anchore/syft">Syft</a>
      <p>Correlaciona las SBOMs entre versiones para identificar problemas de dependencia repetidos.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://bandit.readthedocs.io/">Bandido (Python)</a>
      <p>Escáner de seguridad específico de lenguaje para identificar el mismo defecto en varios archivos.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://brakemanscanner.org/">Brakeman (Rails)</a>
      <p>Encuentra repetidas prácticas de codificación inseguras en aplicaciones Rails.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://pre-commit.com/">pre-commit</a>
      <p>Ejecute los ganchos de calidad/seguridad antes de comprometerse.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://typicode.github.io/husky/">Husky</a>
      <p>Automatización de ganchos Git para proyectos JavaScript/TypeScript para ejecutar cheques.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://www.checkov.io/">Checkov</a>
      <p>Evita que se desplieguen las configuraciones erróneas incorporando a los flujos de trabajo de los desarrolladores existentes.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://aquasecurity.github.io/tfsec/">tfsec</a>
      <p>Agrega los custodios IaC para evitar configuraciones inseguras en tiempo de compromiso.</p>
    </td>
  </tr>
<tr>
      <td>
      <a href="https://kics.io/">kics</a>
      <p>Encuentra vulnerabilidades de seguridad, problemas de cumplimiento y malconfiguraciones de infraestructura.</p>
    </td>
  </tr>
</table>
