// Fact: one row per month, store and product
let
    // Lean fact for the data model: keys and numbers only
    P       = Table.NestedJoin(stg_Sales, {"Product"}, DimProduct, {"Product"}, "P", JoinKind.LeftOuter),
    PId     = Table.ExpandTableColumn(P, "P", {"ProductID"}),
    S       = Table.NestedJoin(PId, {"Store"}, DimStore, {"Store"}, "S", JoinKind.LeftOuter),
    SId     = Table.ExpandTableColumn(S, "S", {"StoreID"})
in
    Table.SelectColumns(SId, {"MonthKey", "StoreID", "ProductID", "Units", "Revenue", "Profit"})
