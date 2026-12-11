# sf-metadata-fixtures

Salesforce metadata as an org returned it, for testing tools that read or write metadata.

Every file under `retrieved/` came from a Metadata API retrieve of one scratch org. Nothing in
it is written or edited by hand. The files under `built/` were written by a program and
deployed to that org.

## Contents

| Path | Holds |
|---|---|
| `retrieved/<version>/` | The unpackaged retrieve of the org at that API version, in Metadata API format, with the `package.xml` the retrieve returned |
| `built/` | Components in Metadata API format that a program wrote from typed values and that are deployed to the org before each retrieve. The org's answer to each is under `retrieved/`, at the same path |
| `org/scratch-def.json` | The scratch org definition the org was created from |
| `org/manifest.xml` | The `package.xml` sent as the retrieve request at 68.0; each version sends the manifest generated from the org at that version |
| `org/npsp-dependencies.yml` | The package versions of NPSP's managed dependencies installed in the org |
| `org/source-deploy-retrieve-samples.txt` | The sample directories of source-deploy-retrieve deployed to the org |
| `ATTRIBUTION.md` | Where each part of the metadata comes from, and its licence |
| `LICENSES/` | Licence texts of the sources |
| `.github/workflows/build.yml` | The workflow that deploys the sources to the org and retrieves it |

| API version | Files | Metadata folders | Metadata types |
|---|---|---|---|
| 66.0 | 7,673 | 73 | 292 |
| 67.0 | 7,683 | 73 | 306 |
| 68.0 | 7,717 | 74 | 337 |

A metadata type is counted by the root element of a file, so each settings type counts once.

## How the org is built

1. A scratch org is created from `org/scratch-def.json`: Developer edition with 113 features,
   and the settings the Nonprofit Success Pack needs.
2. The [Nonprofit Success Pack](https://github.com/SalesforceFoundation/NPSP) is deployed to it
   unmanaged by its own [CumulusCI](https://github.com/SFDO-Tooling/CumulusCI) flow `dev_org`,
   which first installs the five managed packages it depends on.
3. Nine sample directories of
   [forcedotcom/source-deploy-retrieve](https://github.com/forcedotcom/source-deploy-retrieve)
   are deployed to it.
4. The directory `built` is deployed to it. The program `fixture-components` of
   [busbar-sf-types](https://github.com/composable-delivery/busbar-sf-types) wrote it; its
   components are named `Built_…` and exist to put in the retrieve what no other source holds,
   such as a custom metadata value of each type and a joined report. Some refer to components
   of NPSP, so it deploys after step 2.
5. A manifest is generated from the org at each API version and retrieved at that version.

`ATTRIBUTION.md` names each source, its commit and its licence.

## Building

The workflow **Build fixtures** runs when started by hand, against the org whose login is the
secret `SF_AUTH_URL` of the GitHub environment `scratch`. It does steps 4 and 5 and opens a pull
request with the retrieve. With its input `deploy` on, it does steps 2 and 3 first.

A file under `built/` and the file at the same path under `retrieved/<version>/` are one
component as it was sent and as the org returned it. The two differ wherever the org adds a
default, reorders elements or writes a value another way.

Turn `deploy` on once, for a new org. The sample `nestedFolders` shares a report folder with a
user of another org: an org accepts it the first time, substituting the deploying user, and
refuses it afterwards.

NPSP's managed dependencies are installed at the package versions `org/npsp-dependencies.yml`
names.

A scratch org lasts at most 30 days. When it expires, create one from `org/scratch-def.json`,
store its login in the environment, and run the workflow with `deploy` on:

```sh
sf org create scratch --definition-file org/scratch-def.json --duration-days 30 --no-namespace --alias sf-metadata-fixtures
sf org auth show-sfdx-auth-url --target-org sf-metadata-fixtures --json \
  | jq -j '.result.sfdxAuthUrl' \
  | gh secret set SF_AUTH_URL --env scratch
```

## What it does not cover

The set is what one scratch org held. A metadata type appears only if that org had a component
of it, so many types are absent. The set grows by adding metadata to the org and retrieving
again.

The org is Developer edition because Enterprise edition refuses the `availableFields` of a field
set, which the Nonprofit Success Pack deploys. Three scratch features are not available in
Developer edition and are not in the definition: `AgentforceForPartners`,
`AgentforceForPartnersOnWhatsApp` and `SalesAccountManagement`.

Some files hold the scratch org's generated username.

## Using it

Check the repository out at a pinned commit and read the files in place. A test that needs the
checkout should fail when it is missing, not skip.
