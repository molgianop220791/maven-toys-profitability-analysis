// Reference: US seasonal index 2017-2019
let
    // Seasonal index of US hobby, toy and game stores. 2017-2019 only, so nothing from the forecast period leaks in.
    Source  = fnMonthly("fred_MRTSSM45112USN.csv", "Sales"),
    Base    = Table.SelectRows(Source, each [MonthKey] >= 201701 and [MonthKey] <= 201912),
    Overall = List.Average(Base[Sales]),
    Month   = Table.AddColumn(Base, "MonthNo", each Number.Mod([MonthKey], 100), Int64.Type),
    Index   = Table.Group(Month, {"MonthNo"}, {{"SeasonIndex", each List.Average([Sales]) / Overall, type number}})
in
    Index
