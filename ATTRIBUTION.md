# Attribution

The metadata under `retrieved/` has two sources. Both reached this repository the same way: a
Metadata API retrieve of one scratch org.

## Salesforce org metadata

Most of the files are the metadata a new Salesforce scratch org holds for its edition and
features: standard objects, profiles, layouts, settings, the generated site and community
controllers, and the sample content Salesforce ships with those features.

- **Source**: a Salesforce scratch org created from `org/scratch-def.json`
- **Copyright**: © Salesforce, Inc.
- **Licence**: none is stated for it here

## Sample projects of source-deploy-retrieve

Eight sample projects were deployed to the org before the retrieve, so their components are in
the retrieve as the org returned them.

- **Repository**: [forcedotcom/source-deploy-retrieve](https://github.com/forcedotcom/source-deploy-retrieve)
- **Commit**: `cd42d0ec964fa898c093f153e02c436e2deb6efa`
- **Directory**: `test/snapshot/sampleProjects`
- **Copyright**: © Salesforce, Inc.
- **Licence**: Apache-2.0, in `LICENSES/source-deploy-retrieve-LICENSE.txt`

| Sample project | Directory deployed |
|---|---|
| `customLabels-simple` | `originalMdapi` |
| `customObjects-and-children` | `originalMdapi`, `originalMdapi2` |
| `forceignore` | `originalMdapi` |
| `nestedFolders` | `originalMdapi` |
| `preset-decomposeLabels` | `originalMdapi` |
| `preset-decomposedESR` | `originalMdapi` |
| `staticResource` | `originalMdapi` |
| `xmlComments` | `originalMdapi` |

Components that come from these projects include the custom objects `Broker__c` and
`Property__c`, the Apex class `OneClass`, the custom labels, the external service registrations
`OpenAPIChallenge` and `OpenAPIChallengeJson`, the email templates under `Top_Level_Folder` and
`unfiled$public`, and the static resources `leafletjs`, `sample_data_brokers`,
`sample_data_contacts` and `sample_data_properties`.

The static resource `leafletjs` is the [Leaflet](https://leafletjs.com) library as that sample
project carries it. Leaflet is © Volodymyr Agafonkin and CloudMade, BSD-2-Clause.

## Adding a source

Metadata deployed to the org from another repository is listed here before its retrieve is
committed: the repository, the commit, the directory, the copyright holder and the licence, with
the licence text added under `LICENSES/`.
