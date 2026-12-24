# Hunt chart 0.3.0

The default render contains 37 cluster policies and one policy in the probe namespace.
It requires Tetragon, both policy CRDs and Linux nodes, amd64 or arm64. The privileged
probe runs with host PID access and tolerates all taints. Use a dedicated namespace. To
keep control over labels and cleanup for a pre-provisioned namespace, set
namespace.create to false.

## Where events go

By default, nowhere outside your cluster. The probe writes each event as a JSON line to
its own pod log, and the chart sets no API address and no key. In this mode the probe
only observes: block rules come from an analysis API, so there are none to apply.

    kubectl logs -l app=vigiles-probe -n security --tail=20 --max-log-requests=50

To use an analysis API, provide a kub0-api-key Secret with a KUB0_API_KEY entry in the
probe namespace, then set connect.enabled to true. The probe then sends program
starts and in-memory file creation to connect.apiUrl, which is https://api.kub0.io unless
you change it. Each event has the node name, container ID, process and user IDs, and the program's path and name.
A regular health report adds the probe version, block status and event counts. Program
arguments are never recorded. Set connect.enabled back to false to stop.

Render the kub0.ai bundle profile from this checkout with
`helm template kub0-hunt . -f bundle-values.yaml`. This profile preserves the
downloadable bundle's privileged namespace labels and pod metadata access via the
service account. Review these permissions before installing.

## Migration from 0.2

- Sending events is now opt-in. An upgrade stops sending them unless you set
  connect.enabled to true. The address moved from vigiles.apiUrl to connect.apiUrl.
- The probe also schedules on arm64 nodes. Set vigiles.nodeSelector to limit it.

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
