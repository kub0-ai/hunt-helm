# Hunt chart 0.2.0

The default render contains 37 cluster policies and one policy in the probe namespace.
It requires Tetragon, both policy CRDs and Linux amd64 nodes. The privileged probe
runs with host PID access, tolerates all taints and sends events to https://api.kub0.io.
It reads KUB0_API_KEY from the externally provisioned kub0-api-key Secret in its
namespace. Use a dedicated namespace. To keep control over labels and cleanup for
a pre-provisioned namespace, set namespace.create to false.

Render the kub0.ai bundle profile from this checkout with
`helm template kub0-hunt . -f bundle-values.yaml`. This profile preserves the
downloadable bundle's privileged namespace labels and pod metadata access via the
service account. Review these permissions before installing.

## Migration from 0.1

- Keep the existing release name and namespace. Review the diff before upgrading.
  The previous chart included five extra policies in networking, council, jupyter
  and flux-system. To keep managing them, preserve all four namespaces and set
  hunt.legacyNamespacePolicies to true. Otherwise Helm can remove these objects.
- Replace custom image tags with a verified repository and immutable digest.
  The reference digest comes from the upstream probe deployment. Verify registry
  access and image compatibility in staging before rollout.
- Cluster DNS is the default. Supply vigiles.dnsConfig for custom nameservers.
- Legacy inline credentials remain supported for upgrades. Move credentials to
  the external Secret and review access to old release history.
- Avoid adopting resources from a manual install. Inspect ownership before
  removal. The new chart retains its namespace on uninstall. Keep externally
  managed credentials, Tetragon and customer workloads intact.

See [the setup guide](https://kub0.ai/get-started#kubernetes) for verification.
These source changes do not establish that a packaged release is available.
