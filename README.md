# eu-ecli

Use this package when you take a European Case Law Identifier as text, such as ECLI:NL:HR:2026:123, and need its country, court, year and number, or need to print one you built from those parts.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/eu-ecli", branch: "main")`
- `.product(name: "EU ECLI", package: "eu-ecli")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `EU ECLI` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### EU_ECLI

- `EU.ECLI` (struct)
- `EU.ECLI.Country` (enum)
- `EU.ECLI.Country.Error` (enum)
- `EU.ECLI.Court` (struct)
- `EU.ECLI.Court.Error` (enum)
- `EU.ECLI.Date` (enum)
- `EU.ECLI.Date.Error` (enum)
- `EU.ECLI.Error` (enum)
- `EU.ECLI.Number` (struct)
- `EU.ECLI.Number.Error` (enum)
- `EU.ECLI.Organisation` (struct)
