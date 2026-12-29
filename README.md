# Mathematical Optimization of Retail Pricing

**Mathematics Senior Capstone Emmanuel University 2026**

An end-to-end retail pricing analysis using SQL, Python, regression, and multivariable calculus to identify profit-maximizing prices for two competing products.

## Research Poster

![Mathematical Optimization of Retail Pricing](Capstone_Poster_Final.png)

## Capstone Presentation

[View the full capstone presentation (PDF)](Presentation_Capstone_Jan_Michalak.pdf)

## Project Overview

**Research question:** When two competing products affect each other's sales, how should a retailer price them?

**Objective:** Determine the combination of Ajax and Sunlite prices that maximizes the retailer's predicted combined weekly gross profit.

## Data & Scope

- Approximately 3.84 million historical retail records processed
- 30,658 matched store-week observations
- 93 stores represented
- Two competing dishwashing detergents: Ajax and Sunlite
- 14 variables in the final analytical dataset

The project uses historical supermarket scanner data provided by the Kilts Center for Marketing at the University of Chicago Booth School of Business.

## Methodology & Tools

1. **Data Processing | SQL, SQLite**  
   Cleaned historical records and matched product observations by store and week.

2. **Demand Estimation | Python, Pandas, Statsmodels**  
   Used multiple linear regression to estimate relationships between selling prices, competitor prices, promotions, and demand.

3. **Mathematical Optimization | Multivariable Calculus**  
   Formulated a two-product gross-profit function and solved for optimal prices using partial derivatives and Hessian analysis.

4. **Numerical Validation | SciPy, NumPy**  
   Verified the mathematical solution using numerical optimization with price bounds and nonnegative-demand constraints.

5. **Visualization & Sensitivity Analysis | Matplotlib**  
   Created profit visualizations and tested five acquisition-cost scenarios.

## Key Results

| Metric | Modeled Result |
|---|---|
| Optimal Ajax price | $1.15 |
| Optimal Sunlite price | $1.31 |
| Combined gross profit | $19.49 per store-week |

### Additional Findings

- Ajax contributed approximately 68.8% of combined modeled gross profit.
- A 10% increase in acquisition costs reduced maximum modeled gross profit by 31.1%, even after reoptimizing prices.
- Analytical and numerical methods produced consistent optimal prices.

## Limitations

Results are based on historical observational data, estimated linear demand relationships, and representative acquisition costs. They are model predictions, not realized financial improvements.

## Data Availability

The original scanner dataset is available from the University of Chicago Booth School of Business's Kilts Center for Marketing:

https://www.chicagobooth.edu/research/kilts/research-data/dominicks

Original and derived historical records are not redistributed in this repository. 

## Acknowledgment

Data provided by the Kilts Center for Marketing at the University of Chicago Booth School of Business.

## Author

Jan Michalak  
Mathematics Senior Capstone  
Emmanuel University 2026