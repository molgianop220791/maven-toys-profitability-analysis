// Bronze: all monthly sheets appended
let
    // Reads the main sheet and every sheet called "New Data ...". Add a new month as a sheet and refresh.
    Source   = Excel.Workbook(File.Contents(param_DataFolder & "MavenToys_Monthly_Sales.xlsx"), null, true),
    Sheets   = Table.SelectRows(Source, each [Kind] = "Sheet" and ([Name] = "Data" or Text.StartsWith([Name], "New Data"))),
    Shaped   = Table.AddColumn(Sheets, "Rows", each fnShapeSheet([Data])),
    Kept     = Table.RenameColumns(Table.SelectColumns(Shaped, {"Name", "Rows"}), {{"Name", "SourceSheet"}}),
    Expanded = Table.ExpandTableColumn(Kept, "Rows", {"Year", "Month", "Store", "Region", "StoreType", "RawProduct", "Category", "Units", "Revenue", "Profit"})
in
    Expanded
