// Dimension: months 2020-2021 with prices, exchange rates and market sales
let
    Months   = List.Generate(() => #date(2020, 1, 1), each _ <= #date(2021, 12, 1), each Date.AddMonths(_, 1)),
    Source   = Table.FromList(Months, Splitter.SplitByNothing(), type table [Date = date]),
    Keys     = Table.AddColumn(Source, "MonthKey", each Date.Year([Date]) * 100 + Date.Month([Date]), Int64.Type),
    Year     = Table.AddColumn(Keys, "Year", each Date.Year([Date]), Int64.Type),
    MonthNo  = Table.AddColumn(Year, "MonthNo", each Date.Month([Date]), Int64.Type),
    Name     = Table.AddColumn(MonthNo, "MonthName", each Date.ToText([Date], "MMM", "en-US"), type text),
    Index    = Table.AddIndexColumn(Name, "MonthIndex", 1, 1, Int64.Type),
    Join     = (left as table, right as table, col as text) => Table.ExpandTableColumn(Table.NestedJoin(left, {"MonthKey"}, right, {"MonthKey"}, "J", JoinKind.LeftOuter), "J", {col}),
    Cpi      = Join(Index, fnMonthly("fred_CPIAUCNS.csv", "CPI"), "CPI"),
    Toys     = Join(Cpi, fnMonthly("fred_CUUR0000SERE01.csv", "ToyCPI"), "ToyCPI"),
    Aud      = Join(Toys, fnMonthly("fred_EXUSAL.csv", "USDperAUD"), "USDperAUD"),
    AudInv   = Table.RemoveColumns(Table.AddColumn(Aud, "AUDperUSD", each 1 / [USDperAUD], type number), {"USDperAUD"}),
    Cny      = Join(AudInv, fnMonthly("fred_EXCHUS.csv", "CNYperUSD"), "CNYperUSD"),
    Market   = Join(Cny, fnMonthly("fred_MRTSSM45112USN.csv", "USHobbySales"), "USHobbySales"),
    Season   = Table.ExpandTableColumn(Table.NestedJoin(Market, {"MonthNo"}, ref_Season, {"MonthNo"}, "S", JoinKind.LeftOuter), "S", {"SeasonIndex"}),
    Sorted   = Table.Sort(Season, {{"MonthKey", Order.Ascending}})
in
    Table.TransformColumnTypes(Sorted, {{"CPI", type number}, {"ToyCPI", type number}, {"CNYperUSD", type number}, {"USHobbySales", type number}, {"SeasonIndex", type number}})
