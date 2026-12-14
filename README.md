# checkout-service

Synthetic, built to exercise [Krino](https://krinosec.com). Nothing here is real.

It builds on an old Debian base, pushes to GHCR, scans the pushed image with `trivy-action` and
keeps the Trivy JSON report and a CycloneDX SBOM as the `krino-scan` artefact, the way Krino's
docs ask. On `main` it then deploys to Cloud Run, pulling through an Artifact Registry remote
repository in front of `ghcr.io` by the digest GHCR gave. A tag builds and scans under its own tag
and never deploys.

What it exercises:

- the documented workflow, scanned after pushing, so the report holds the digest
- a deployment through a registry Krino didn't scan, under the same digest
- a team, `payments`, and its child `payments-oncall`
