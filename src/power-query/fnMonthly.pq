// Function: monthly FRED file with a month key
(fileName as text, valueName as text) as table =>
let
    Source   = Csv.Document(File.Contents(param_DataFolder & fileName), [Delimiter=",", Encoding=65001]),
    Promoted = Table.PromoteHeaders(Source),
    Renamed  = Table.RenameColumns(Promoted, List.Zip({Table.ColumnNames(Promoted), {"Date", valueName}})),
    Typed    = Table.TransformColumnTypes(Renamed, {{"Date", type date}, {valueName, type number}}, "en-US"),
    WithKey  = Table.AddColumn(Typed, "MonthKey", each Date.Year([Date]) * 100 + Date.Month([Date]), Int64.Type)
in
    Table.SelectColumns(WithKey, {"MonthKey", valueName})
