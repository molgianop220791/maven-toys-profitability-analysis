// Dimension: 35 products after renames
let
    // Price and unit cost come from the sales rows. They never change, see chk_Price.
    Grouped = Table.Group(stg_Sales, {"Product", "Category"}, {{"Units", each List.Sum([Units]), type number}, {"Revenue", each List.Sum([Revenue]), type number}, {"Profit", each List.Sum([Profit]), type number}, {"FirstMonth", each List.Min([MonthKey]), Int64.Type}}),
    Price   = Table.AddColumn(Grouped, "Price", each Number.Round([Revenue] / [Units], 2), type number),
    Cost    = Table.AddColumn(Price, "UnitCost", each Number.Round(([Revenue] - [Profit]) / [Units], 2), type number),
    Margin  = Table.AddColumn(Cost, "UnitMargin", each Number.Round([Price] - [UnitCost], 2), type number),
    Pct     = Table.AddColumn(Margin, "MarginPct", each [UnitMargin] / [Price], type number),
    Sorted  = Table.Sort(Pct, {{"Category", Order.Ascending}, {"Product", Order.Ascending}}),
    WithId  = Table.AddIndexColumn(Sorted, "ProductID", 1, 1, Int64.Type)
in
    Table.SelectColumns(WithId, {"ProductID", "Product", "Category", "Price", "UnitCost", "UnitMargin", "MarginPct", "FirstMonth"})
