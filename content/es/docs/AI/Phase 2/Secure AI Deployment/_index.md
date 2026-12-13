
---
título: "Despliegue seguro de inteligencia artificial"
enlaceTítulo: "Despliegue seguro de inteligencia artificial"
descripción: "Implementación de aplicaciones y agentes de IA con acceso al menor privilegio, configuraciones seguras, protección de secretos, aislamiento de carga de trabajo y autorización de liberación."
peso: 400
tipo: docs
---


## Despliegue seguro de la IA - Fase 2: Construir y Despliegar

Las aplicaciones habilitadas para IA dependen a menudo de modelos, API externas, bases de datos vectoriales, servicios de recuperación y agentes autónomos que interactúan con otras aplicaciones e infraestructura.

Estas integraciones introducen riesgos de seguridad cuando las aplicaciones o agentes desplegados reciben permisos excesivos, acceso sin restricciones a la red, credenciales sensibles o capacidades de herramientas no autorizadas.

Durante Build and Deploy, las organizaciones deben garantizar que las aplicaciones de IA y los agentes autónomos se desplieguen en entornos controlados que hagan cumplir políticas de acceso, aislamiento de la carga de trabajo, configuración segura y autorización de liberación.

Esta actividad amplía las prácticas de seguridad establecidas para el despliegue del CI/CD a fin de atender las capacidades operacionales y las necesidades de seguridad de las aplicaciones habilitadas para la IA.

### Despliegue seguro de inteligencia artificial

**Objetivo:** Ensure AI applications, models, and autonomous agents are deployed using verified artifacts, controlled identities, least-privilege permissions, protected letters, and independently enforced security policies.

El [NIST Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final) establecer prácticas para proteger los entornos de desarrollo de programas informáticos y garantizar la integridad de los programas informáticos.

El [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/) identifica el exceso de agencia, la inyección rápida y la manipulación inadecuada de la producción como riesgos que pueden afectar las aplicaciones de IA implementadas.

Para los equipos de DevOps, el despliegue seguro debe garantizar que los servicios y agentes de inteligencia artificial funcionen únicamente dentro de los límites de acceso y ejecución aprobados.

Las instrucciones generadas por AI no deben conceder permisos o autorizar operaciones privilegiadas de forma independiente. Las decisiones de acceso deben cumplirse mediante controles de aplicación, identidad e infraestructura de confianza.

#### Requisitos de seguridad AI y Herramienta Open-Source

| Referencia Marco | Actividad de seguridad | CI/CD Implementation | Herramientas sugeridas de código abierto |
|---|---|---|---|
| NIST SSDF PO.5; OWASP LLM06 | Identidad de carga de trabajo y autenticación | Asignar identidades de carga de trabajo controladas a aplicaciones y agentes de la AI y autenticar el acceso a servicios protegidos. | [SPIRE](https://spiffe.io/), [Keycloak](https://www.keycloak.org/) |
| NIST SSDF PO.5; OWASP LLM06 | Autorización de los medios de subsistencia | Restrict access to repositories, databases, APIs, tools, and infrastructure based on approved policies. | [Agente de política abierta](https://www.openpolicyagent.org/), [Casbin](https://casbin.org/) |
| NIST SSDF PO.5 | Gestión de secretos | Protege las credenciales y las claves de API mediante la configuración segura y la distribución de secretos controlados. | [SOPS](https://github.com/getsops/sops), [Operador de Secretos Externos](https://external-secrets.io/) |
| NIST SSDF PO.5 | El aislamiento de carga de trabajo | Implementar las cargas de trabajo de IA en entornos controlados con privilegios de ejecución restringidos y límites de recursos. | [Kubernetes](https://kubernetes.io/), [gVisor](https://gvisor.dev/) |
| OWASP LLM06 | Autorización de la herramienta del agente | Ejecute las restricciones de las herramientas, comandos y operaciones externas que pueden invocar los agentes. | [Agente de política abierta](https://www.openpolicyagent.org/), [Kyverno](https://kyverno.io/) |
| NIST SSDF PS.2 | Deployment artifact verification | Verificar las imágenes de contenedores aprobadas y las firmas de artefactos aplicables antes del despliegue. | [Sigstore Cosign](https://github.com/sigstore/cosign), [Kyverno](https://kyverno.io/) |
| NIST SSDF PO.5 | Restricciones de acceso a la red | Restringir las conexiones entre la carga de trabajo de la AI, los recursos internos y los servicios externos. | [Cilium](https://cilium.io/), [Kubernetes NetworkPolicy](https://kubernetes.io/docs/concepts/services-networking/network-policies/) |
| NIST SSDF PO.1, PS.2 | Autorización de despliegue | Aplicar políticas de aprobación de lanzamiento e impedir el despliegue de componentes de IA no autorizados o no verificados. | [Agente de política abierta](https://www.openpolicyagent.org/), [Argo CD](https://argo-cd.readthedocs.io/) |
| NIST SSDF PO.3, PS.1 | Trazabilidad del despliegue | Grabar versiones desplegadas, cambios de configuración, aprobaciones y historial de liberación. | [Argo CD](https://argo-cd.readthedocs.io/), [Flux](https://fluxcd.io/) |

*Estos controles aplican prácticas establecidas en materia de seguridad del software y de infraestructura a las aplicaciones habilitadas para la IA. La autorización de despliegue y los controles de seguridad de la infraestructura deben funcionar independientemente de las decisiones generadas por modelos.*

#### Pruebas de seguridad esperadas

- Configuraciones de despliegue de IA aprobadas.
- Cargar registros de identidad y autenticación.
- Políticas de permiso y autorización del agente.
- Gestión de secretos y configuraciones de acceso credencial.
- Políticas de aislamiento de carga de trabajo y seguridad de red.
- Firmas verificadas de contenedores y artefactos.
- Registros de las políticas de despliegue.
- Liberar la aprobación y cambiar las pruebas de autorización.
- Configuración de despliegue e historial de versiones.
- Registros de intentos de despliegue rechazados o no autorizados.

These artifacts provide evidence that AI applications and agents are deployed within controlled environments and operate under defined security restrictions.

Se deben mantener pruebas de despliegue para la vigilancia continua de la seguridad, la gestión de la vulnerabilidad y la respuesta a los incidentes durante la fase 3: Despliegue de puestos.

## Recursos adicionales

- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [NIST AI SSDF Profile](https://csrc.nist.gov/pubs/sp/800/218/a/final)
- [OWASP Top 10 para aplicaciones de LLM](https://genai.owasp.org/llm-top-10/)
- [Agente de política abierta](https://www.openpolicyagent.org/)
- [SPIFFE y SPIRE](https://spiffe.io/)
- [Kubernetes Security](https://kubernetes.io/docs/concepts/security/)
