@[Rosetta::DefaultLocale(:en)]
@[Rosetta::AvailableLocales(:en, :it)]
module Rosetta
end

Rosetta::Backend.load("locales")
Rosetta::Lucky.integrate
