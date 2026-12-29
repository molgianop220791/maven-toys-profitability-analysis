// Control: price and cost per product never change, old and new names never overlap
let
    Unit    = Table.AddColumn(Table.AddColumn(stg_Sales, "P", each Number.Round([Revenue] / [Units], 2)), "C", each Number.Round(([Revenue] - [Profit]) / [Units], 2)),
    Grouped = Table.Group(Unit, {"Product"}, {{"PriceRange", each List.Max([P]) - List.Min([P]), type number}, {"CostRange", each List.Max([C]) - List.Min([C]), type number}, {"Names", each List.Count(List.Distinct([RawProduct])), Int64.Type},
                {"OverlapMonths", each List.Count(List.Select(List.Distinct([MonthKey]), (m) => List.Count(List.Distinct(Table.SelectRows(_, each [MonthKey] = m)[RawProduct])) > 1)), Int64.Type}})
in
    Grouped
