# Project | Ecological Burden vs Industrial and Financial Power

## Introduction

This exploratory data analysis (EDA) study, using univariate and bivariate statistical tools, investigates the relationship between ecological burden (plastic pollution and waste) and industrial & financial power (plastic producers, banks, and investors). 
It seeks to answer: 
*"Ecological Burden vs. Industrial and Financial Power – who is suffering and who is profiting from single used plastics?"*. 


## Datsets

To datasets are combined for this analysis, both sourced from the platform kaggle:
- Plastic Waster Makers Index (https://www.kaggle.com/datasets/pranav941/the-plastic-makers-index?select=Who+invests+in+them.csv)
- Global Plastic Pollution (https://www.kaggle.com/datasets/sohamgade/plastic-datasets/data?select=per-capita-mismanaged-plastic-waste-vs-gdp-per-capita.csv)

## Libraries

- `seaborn` was used for advanced data visualization
- `matplotlib` was used for basic plotting functionalities
- `pandas` was used for data manipulation and analysis
- `numpy` was used for numerical operations

## Data Preparation
- dropping unneeded tables
- dropping unneede columns
- changing index
- converting string-based numeric fields to float
- normalizing and standardizing column names
- filling NaN's with 0s, when needed
- exporting cleaned datasets as CSVs for reproducibility

## Analysis Sructure

**Global Plastic Production (1950–2020)**
Finding: Plastic production increased nearly 200x since 1950 and displays an exponential growth and growth projection

**Geography of Mismanaged Waste (2010)**
Finding: The top 5 countries are responsible for over 50% of global mismanaged plastic waste. 

**Corporate Power – Producers (2019)**
Finding: The top 10 producers account for ~70% of total single-use plastic output, giving a strong evidence of market concentration and corporate dominance.

**Financial Power – Banks & Investors (2011–2021)**
Banks: Highly skewed investment distribution: few banks hold most profit shares.
Investors: State-owned investors dominate financing (>60%), with large outliers indicating concentrated control.

**Profit vs. Pollution (country-level correlation)**
Finding: There is little overlap between countries that profit from plastics and those suffering most from pollution, which is underscoring global asymmetry in ecological responsibility.

## Summary Insights
- Production Growth: Global plastic production has increased exponentially since 1950, with no sign of change.
- Financial Concentration: A handful of banks and investors (mostly state owners) hold the largest stakes in the single-use plastic production.
- Pollution Geography: A handful of countries are responsible for >50% of mismanaged plastic waste.
- Profit-Pollution Divide: Capital flow concentrate in a few countries, which are not the same as where the pollution burden falls, indicating a global responsibility gap.

## Deliverables 

- `main.ipynb` for data preparation and the EDA study
- `solutions.sql` for the SQL queries 
- `Plastic_Analysis.pdf`as the project presentation