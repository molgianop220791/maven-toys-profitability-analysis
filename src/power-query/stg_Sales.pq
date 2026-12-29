// Silver: typed, trimmed, renamed products mapped
let
    Typed    = Table.TransformColumnTypes(src_Sales, {{"Year", Int64.Type}, {"Month", Int64.Type}, {"Units", Int64.Type}, {"Revenue", type number}, {"Profit", type number}, {"Store", type text}, {"Region", type text}, {"StoreType", type text}, {"RawProduct", type text}, {"Category", type text}, {"SourceSheet", type text}}, "en-US"),
    Trimmed  = Table.TransformColumns(Typed, {{"Store", Text.Trim, type text}, {"Region", Text.Trim, type text}, {"StoreType", Text.Trim, type text}, {"RawProduct", Text.Trim, type text}, {"Category", Text.Trim, type text}, {"Revenue", each Number.Round(_, 2), type number}, {"Profit", each Number.Round(_, 2), type number}}),
    // Left join on purpose: a product without a rename keeps its own name
    Joined   = Table.NestedJoin(Trimmed, {"RawProduct"}, map_Rename, {"Old name"}, "Map", JoinKind.LeftOuter),
    Expanded = Table.ExpandTableColumn(Joined, "Map", {"New name"}),
    Product  = Table.AddColumn(Expanded, "Product", each [New name] ?? [RawProduct], type text),
    MonthKey = Table.AddColumn(Product, "MonthKey", each [Year] * 100 + [Month], Int64.Type)
in
    Table.RemoveColumns(MonthKey, {"New name"})
