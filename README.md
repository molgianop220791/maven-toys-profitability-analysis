# Maven Toys: Profitability Analysis

An Excel workbook that explains why a toy retailer grew revenue by 31.8% but gross profit by only 17.9%, and what to do before the holiday quarter.

**Tools:** Excel 365, Power Query (M), Power Pivot, DAX, dynamic arrays, LAMBDA, Git

![Dashboard page](docs/images/02-dashboard.png)

## Business problem

Ten stores in New York, Los Angeles and Chicago sell more than last year, but the margin fell from 29.5% to 26.4%. Management needs to know whether price, cost or product mix is the cause, and which products and stores to act on.

## Key findings (January to September 2021 against 2020)

| Finding | Evidence | Why it matters |
|---|---|---|
| Product mix is the cause | A weaker mix cost $104,223 of gross profit. No product changed price or unit cost in 21 months | Set profit targets per category, not only sales targets |
| One product explains most of the loss | Colorbuds earned $63,824 less, with units down 52.3% while it still sold in almost every store | Demand fell, so more stock will not fix it |
| Growth came from a wider range | Listings rose 35.2%, revenue per listing fell 2.5% | This source runs out when every store carries everything |
| The market grew at least as fast | US hobby and toy stores grew 34.3% | The growth is not a win over competitors |
| Thin-margin products are safest to reprice | At a 5% price rise, Magic Sand could lose 29% of its volume before profit falls, Colorbuds only 9% | Test price rises there first |

A listing is one product sold in one store in one month.

## Workbook pages

| Page | Purpose |
|---|---|
| Summary | Eight findings with live formulas, actions and limits |
| Dashboard | KPIs, trends and map that follow five dropdowns |
| Profit bridge | Volume, mix and new products; range and speed |
| Products | ABC classes and a role for each product |
| Stores | Store scorecard and products missing from the range |
| Price lab | Break-even price analysis and exchange rate risk |
| Forecast | Four methods tested, then a projection for October to December |
| Explorer | PivotTables, PivotChart and slicers on the data model |
| Checks | 21 data quality and reconciliation controls |

<details>
<summary>More screenshots</summary>

**Summary**
![Summary page](docs/images/01-summary.png)

**Profit bridge**
![Profit bridge page](docs/images/03-profit-bridge.png)

**Products**
![Products page](docs/images/04-products.png)

**Stores**
![Stores page](docs/images/05-stores.png)

**Price lab**
![Price lab page](docs/images/06-price-lab.png)

**Forecast**
![Forecast page](docs/images/07-forecast.png)

**Explorer**
![Explorer page](docs/images/08-explorer.png)

</details>

## Data model

```mermaid
flowchart LR
    XLS[Monthly sales<br/>three sheets] --> SRC[src_Sales<br/>append only]
    MAP[Rename mapping<br/>in Settings] --> STG
    SRC --> STG[stg_Sales<br/>type and clean]
    STG --> FACT[FactSales]
    CSV[Public CSV files] --> DATE[DimDate]
    STG --> DIM[DimProduct<br/>DimStore]
    DATE --> FACT
    DIM --> FACT
    FACT --> DAX[18 DAX measures] --> PAGES[Pages]
    FACT --> CHK[21 checks]
```

One row in `FactSales` is one month, one store and one product. The queries are in [src/power-query](src/power-query) and the measures in [src/dax/measures.dax](src/dax/measures.dax), so changes can be read without opening Excel.

Design choices:

- **Sheets without headers.** Two monthly sheets have no header row. A custom function names columns by position, so the first sale is not lost.
- **Renamed products are mapped.** Six products changed name in August 2021. Price and cost are identical and the months never overlap, so they are treated as one product.
- **Equal months only.** Growth in DAX stops at the last month with sales, so nine months are never compared with twelve.
- **Two calculation paths.** Worksheet formulas and DAX have to give the same totals.

## Data sources

| Source | Used for |
|---|---|
| Maven Toys monthly sales, from a training course | Sales, January 2020 to September 2021 |
| US Census Bureau, retail sales of hobby, toy and game stores, through FRED | Market growth and season |
| US Bureau of Labor Statistics, CPI-U all items and toys, through FRED | Price trends |
| Federal Reserve exchange rates (AUD and CNY), through FRED | AUD values and cost risk |

## Open the workbook

1. Download the repository and keep `Data/` next to the workbook.
2. Open `Maven_Toys_Profitability.xlsx` in Excel 365 for Windows and select **Enable Content**.
3. Change the yellow cells. Everything else is calculated.

**Refresh All** also needs the course file `MavenToys_Monthly_Sales.xlsx`, which is not included here. The workbook opens and works without it.

## Limitations

- Gross profit only. Rent, wages and marketing are not in the data.
- A missing row means no sale. The data cannot show whether a product was out of stock.
- Price elasticity and the share of costs in yuan are assumptions, marked as such on the page.
- The forecast method was tested on two months only.

## About

Portfolio project by [Muhammad Olgiano Paellorisky](https://github.com/molgianop220791), based on a training case study. The workbook was developed with AI assistance, and the headline figures were recalculated from the raw files outside Excel. Course files are not included.
