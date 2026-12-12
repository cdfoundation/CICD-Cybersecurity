---
title: "Integridad del artefacto y distribución segura - Construir y Despliegar"
linkTitle: "Integridad del artefacto y distribución segura"
weight: 10
layout: docs
description: >
 Integridad artesanal y distribución segura para actividades de construcción y despliegue.

---

### Integridad del artefacto y distribución segura - Fase 2: Construir y Despliegar

**Objetivo:** Proteger los artefactos de software contra la modificación no autorizada y establecer mecanismos seguros para distribuir productos y actualizaciones de seguridad.

El CRA requiere que los fabricantes protejan la integridad de los productos con elementos digitales y proporcionen mecanismos para distribuir de forma segura las actualizaciones de seguridad. Estos requisitos ayudan a asegurar que el software recibido por los usuarios no haya sido manipulado y que las actualizaciones de los productos puedan ser entregadas de forma segura.

Durante Build and Deploy, los equipos de DevOps deben establecer controles que verifiquen la autenticidad e integridad de los artefactos de software a medida que se mueven a través de tuberías de construcción, depósitos de artefactos, canales de distribución y entornos de despliegue.

La firma de artefactos, la verificación criptográfica, las certificaciones de la cadena de suministro de software y la aplicación de políticas de despliegue pueden apoyar estos objetivos. Las organizaciones también deben validar que las actualizaciones de seguridad pueden ser entregadas de forma fiable y que los mecanismos de actualización protegen contra las modificaciones no autorizadas.

Aunque el CRA no encomienda tecnologías específicas de firma o prueba de artefactos, estas prácticas pueden aportar pruebas justificativas de la integridad del software y controles de distribución seguros.

#### Requisitos de CRA y Herramienta de Open-Source

| Referencia CRA | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| Anexo I, Parte I(2)(f) | Protección de la integridad del software | Protege artefactos de software, configuraciones y libera paquetes contra modificaciones no autorizadas. | [Sigstore Cosign](https://github.com/sigstore/cosign), [Puerto](https://goharbor.io/) |
| Anexo I, Parte I(2)(c) | Capacidad de actualización segura | Validar que los productos apoyen mecanismos apropiados para recibir y aplicar actualizaciones de seguridad. | [TUF](https://theupdateframework.io/), [Sigstore Cosign](https://github.com/sigstore/cosign) |
| Anexo I, Parte II(7) | Distribución de actualización segura | Establecer mecanismos para distribuir de forma segura las actualizaciones de seguridad y proteger la integridad de la actualización. | [TUF](https://theupdateframework.io/), [Sigstore Cosign](https://github.com/sigstore/cosign), [Puerto](https://goharbor.io/) |
| Anexo I, Parte II(8) | Entrega de actualizaciones de seguridad e información del usuario | Validar la disponibilidad de actualizaciones y los flujos de trabajo de entrega, incluyendo las notificaciones apropiadas del usuario y las instrucciones de actualización. | [Puerto](https://goharbor.io/), [Flux](https://fluxcd.io/), [Argo CD](https://argo-cd.readthedocs.io/) |
| Artículo 13(4), anexo VII(2)(c) | Construir y soltar trazabilidad | Grabar la procedencia, los metadatos de artefactos y liberar pruebas de validación para apoyar los procesos de seguridad documentados. | [en](https://in-toto.io/), [SLSA](https://slsa.dev/), [Tekton Chains](https://tekton.dev/docs/chains/) |
| Anexo I, Parte I(2)(f) | Verificación de la integridad del despliegue | Validar los artefactos de software aprobados y hacer cumplir las políticas de implementación antes de la promoción. | [Kyverno](https://kyverno.io/), [OPA Gatekeeper](https://open-policy-agent.github.io/gatekeeper/), [Sigstore Cosign](https://github.com/sigstore/cosign) |

#### Pruebas de cumplimiento esperadas

- Se firmaron artefactos de software y registros de verificación.
- Construir certificados de procedencia y cadena de suministro de software.
- Acceso al repositorio de artefactos y registros de integridad.
- Se asegura la validación de actualización y los resultados de la prueba de distribución.
- Registros de aplicación de las políticas de despliegue.
- Versión de lanzamiento e información de trazabilidad de artefactos.
- Actualización de software documentada y procedimientos de devolución de rollos.
