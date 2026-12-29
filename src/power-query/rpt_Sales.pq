// Flat copy of the fact for worksheet formulas
let
    Kept   = Table.SelectColumns(stg_Sales, {"MonthKey", "Year", "Month", "Store", "Region", "StoreType", "Product", "Category", "Units", "Revenue", "Profit", "RawProduct", "SourceSheet"}),
    Sorted = Table.Sort(Kept, {{"MonthKey", Order.Ascending}, {"Store", Order.Ascending}, {"Product", Order.Ascending}})
in
    Sorted
