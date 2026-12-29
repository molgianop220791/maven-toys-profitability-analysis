// Mapping: products that were renamed in August 2021, kept in Settings
let
    Source = Excel.CurrentWorkbook(){[Name="tblRename"]}[Content],
    Typed  = Table.TransformColumnTypes(Source, {{"Old name", type text}, {"New name", type text}})
in
    Typed
