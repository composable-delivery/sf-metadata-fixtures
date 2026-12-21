# Attribution

The metadata under `retrieved/` has four sources. All reached this repository the same way: a
Metadata API retrieve of one scratch org.

## Salesforce org metadata

Most of the files are the metadata a new Salesforce scratch org holds for its edition and
features: standard objects, profiles, layouts, settings, the generated site and community
controllers, and the sample content Salesforce ships with those features.

- **Source**: a Salesforce scratch org created from `org/scratch-def.json`
- **Copyright**: © Salesforce, Inc.
- **Licence**: none is stated for it here

## Nonprofit Success Pack (NPSP)

NPSP was deployed to the org unmanaged, with no namespace, by its own CumulusCI flow `dev_org`.
Its components are in the retrieve as the org returned them: Apex classes and triggers,
Lightning web components, Aura components, custom objects, custom metadata records, layouts,
reports, static resources and more.

- **Repository**: [SalesforceFoundation/NPSP](https://github.com/SalesforceFoundation/NPSP)
- **Commit**: `f5072b44781e7f31cb396c6919cfa7d0ead0ec6a`
- **Directories deployed**: `force-app`, and under `unpackaged`: `pre`, `post`,
  `config/core_instrumentation_mock_classes`, `config/delete` and `config/dev`
- **Copyright**: © 2015 Salesforce.org
- **Licence**: BSD-3-Clause, in `LICENSES/NPSP-LICENSE.txt`

The flow first installs the managed packages NPSP depends on. They are in the retrieve as
`installedPackages/*.installedPackage`, and the objects and fields they add carry their namespace
prefixes. Each is published by Salesforce.org from a repository of
[SalesforceFoundation](https://github.com/SalesforceFoundation) under BSD-3-Clause.

| Package | Namespace | Version installed | Repository |
|---|---|---|---|
| Contacts & Organizations | `npe01` | 3.24 (Beta 1) | `Contacts_and_Organizations` |
| Households | `npo02` | 3.19 | `Households` |
| Recurring Donations | `npe03` | 3.26 | `Recurring_Donations` |
| Relationships | `npe4` | 3.16 | `Relationships` |
| Affiliations | `npe5` | 3.14 | `Affiliations` |

The static resource `CumulusStaticResources` is one archive that holds third-party libraries as
NPSP's repository carries them, unchanged: jQuery, jQuery UI, the jQuery tablesorter plugin,
Bootstrap, Moment.js, typeahead.js, arbor.js, CollapsibleLists, Transparency and the Salesforce
Lightning Design System. Each belongs to its own authors under its own licence.

## Sample projects of source-deploy-retrieve

Eight sample projects were deployed to the org before the retrieve, so their components are in
the retrieve as the org returned them. `org/source-deploy-retrieve-samples.txt` lists the
directories deployed.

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

## Built components

The directory `built/` was written by the program `fixture-components` and deployed to the org
before the retrieve, so its components are in the retrieve as the org returned them. Each is
named `Built_…`.

- **Repository**: [composable-delivery/busbar-sf-types](https://github.com/composable-delivery/busbar-sf-types)
- **Commit**: `45d7a1dc384911ffe97e49b6162de78398346f4f`
- **Directory**: `fixture-components`
- **Copyright**: © 2026 Muselab LLC
- **Licence**: BSD-3-Clause, in `LICENSES/busbar-sf-types-LICENSE.txt`

## Adding a source

Metadata deployed to the org from another repository is listed here before its retrieve is
committed: the repository, the commit, the directory, the copyright holder and the licence, with
the licence text added under `LICENSES/`.
