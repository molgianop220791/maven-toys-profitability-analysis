// Control: rows and revenue by source sheet
let
    Grouped = Table.Group(src_Sales, {"SourceSheet"}, {{"Rows", each Table.RowCount(_), Int64.Type}, {"Revenue", each List.Sum([Revenue]), type number}})
in
    Grouped
