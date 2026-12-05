# sf-metadata-fixtures

Salesforce metadata as an org returned it, for testing tools that read or write metadata.

Every file under `retrieved/` came from a Metadata API retrieve of one scratch org. Nothing in
it is written or edited by hand.

## Contents

| Path | Holds |
|---|---|
| `retrieved/<version>/` | The unpackaged retrieve of the org at that API version, in Metadata API format, with the `package.xml` the retrieve returned |
| `org/scratch-def.json` | The scratch org definition the org was created from |
| `org/manifest.xml` | The `package.xml` sent as the retrieve request, at 68.0; the other versions sent the same manifest with their own `<version>` |
| `ATTRIBUTION.md` | Where each part of the metadata comes from, and its licence |
| `LICENSES/` | Licence and notice texts of the sources |

| API version | Files | Metadata folders |
|---|---|---|
| 66.0 | 3,590 | 68 |
| 67.0 | 3,604 | 68 |
| 68.0 | 3,637 | 68 |

## How the org was built

1. A scratch org was created from `org/scratch-def.json`: Enterprise edition with 116 features,
   which are the features Salesforce's Metadata Coverage Report names that a scratch org accepted.
2. Eight sample projects of
   [forcedotcom/source-deploy-retrieve](https://github.com/forcedotcom/source-deploy-retrieve)
   were deployed to it. `ATTRIBUTION.md` lists them.
3. `org/manifest.xml` was generated from the org and retrieved at each API version.

## What it does not cover

The set is what one scratch org held. A metadata type appears only if that org had a component
of it, so many types are absent. The set grows by adding metadata to the org and retrieving
again.

## Using it

Check the repository out at a pinned commit and read the files in place. A test that needs the
checkout should fail when it is missing, not skip.
