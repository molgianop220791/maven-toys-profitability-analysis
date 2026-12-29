// Function: one layout for sheets with and without headers
(raw as table) as table =>
let
    // The main sheet has headers and helper cells to the right. The new monthly sheets have no headers.
    // Position is the only thing they share, so columns are named by position.
    Names   = {"Year", "Month", "Store", "Region", "StoreType", "RawProduct", "Category", "Units", "Revenue", "Profit"},
    First10 = Table.SelectColumns(raw, List.FirstN(Table.ColumnNames(raw), 10)),
    Renamed = Table.RenameColumns(First10, List.Zip({Table.ColumnNames(First10), Names})),
    Body    = Table.SelectRows(Renamed, each [Year] <> null and Text.From([Year]) <> "Year")
in
    Body
