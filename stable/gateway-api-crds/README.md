# Gateway API CRDs

This chart provides the [Kubernetes Gateway API](https://gateway-api.sigs.k8s.io/) standard channel CRDs.

## Introduction

The chart is used by the `gateway-api-crds` Kommander application. It ships only the standard channel `CustomResourceDefinition`s, in the `crds/` directory, so that:

- Helm and Flux (`crds: CreateReplace`) install and upgrade them.
- Helm does not delete them when the release is uninstalled. Deleting a Gateway API CRD would delete every object of that type in the cluster, which would break other applications that use Gateway API, such as Traefik, Istio, cert-manager, and AIRM.
- The Helm release stays well under the 1 MiB Helm release Secret limit. The CRDs in `crds/` are not part of the rendered manifest.

Compared with the upstream `standard-install.yaml`, the upstream `safe-upgrades.gateway.networking.k8s.io` `ValidatingAdmissionPolicy` and its binding are removed. That policy rejects Gateway API CRDs older than v1.5.0, which would block rolling the `gateway-api-crds` application back to an earlier version.

## Version compatibility

| Consumer | Gateway API version needed |
|---|---|
| Traefik 3.7 (chart 42.x) | v1.6.3 |
| Istio 1.30 | v1.5.x or newer |

## Upgrading the chart

Run the `update` target with the new Gateway API version. It downloads the upstream standard channel bundle, keeps only the CRDs, and sets `version` and `appVersion` in `Chart.yaml`:

```bash
make update GATEWAY_API_VERSION=v1.6.3
```

Commit the result to the `mesosphere/charts` repository.
