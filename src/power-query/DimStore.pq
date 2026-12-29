// Dimension: ten stores
let
    States  = [#"New York" = "New York", #"Los Angeles" = "California", Chicago = "Illinois"],
    Unique  = Table.Distinct(Table.SelectColumns(stg_Sales, {"Store", "Region", "StoreType"})),
    State   = Table.AddColumn(Unique, "State", each Record.Field(States, [Region]), type text),
    Sorted  = Table.Sort(State, {{"Region", Order.Ascending}, {"Store", Order.Ascending}}),
    WithId  = Table.AddIndexColumn(Sorted, "StoreID", 1, 1, Int64.Type)
in
    Table.SelectColumns(WithId, {"StoreID", "Store", "Region", "StoreType", "State"})
