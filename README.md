# homeafford

This package estimates the monthly mortgage payments from Zillow's data-set of home values, and compares housing costs across six Southeastern metros. I sought to answer two questions: Which of the six metros have the most affordable mortgages at the current moment, and how much have prices changed since 2015?

## Installation

```r
# install.packages("devtools")
devtools::install_github("adoomzii/homeafford")
library(homeafford)
```

## Functions

- `monthly_payment()`: This function calculates the monthly payment (principal and interest) by taking the home price, interest rate, and optionally the loan length and down payment into account.
- `compare_metros()`: This function uses the most recent month of the Zillow data-set and calculates the typical monthly payment for each of the six metros. Then, it ranks the metros from cheapest to most expensive and returns the affordability object which prints out the clean summary. It mainly utilizes the interest rate, but it could also take the down payment and loan length into account.
- `price_trend()`: This function organizes the metro's monthly home values from 2015 and onward in date order. What is produced is a data-frame with the date, home value, and percent change. The only parameter needed is the metro name. For example, "Tampa, FL".

## Example

```r
compare_metros(rate = 0.065)
```

```
Monthly mortgage cost by metro
Home values as of: 2026-10-31 
Rate: 6.5 %  Down: 20 %  Term: 30 years

            metro home_value payment
 Jacksonville, FL     349151    1765
        Tampa, FL     356170    1801
      Atlanta, GA     372927    1886
    Charlotte, NC     378467    1914
      Orlando, FL     381458    1929
        Miami, FL     478673    2420

```

## Data

The data was sourced from Zillow's research website, where they provide .csv files such as the one used in this package which is the monthly typical home values from the Zillow Home Value Index. Ultimately, I decided to focus on Southeastern metros as I've lived in Tampa and worked in the home-building industry for a couple of years by now. They include: Tampa, Orlando, Miami, Jacksonville, Atlanta, and Charlotte. Furthermore, I set the range to be from January 2015 to October 2026 which is exactly 852 rows in the data-set. The cleaned data-set is set to `zillow`, where running `?zillow` will allow users to see each column.

## Design choices

For this package, I decided to implement three main design choices:

- In my opinion, the most important one was the affordability S3 object that is returned by `compare_metros()`. The reason being that the object keeps the results and the parameters used which in this case were: rate, down payment, and term. Therefore, the output of this printout always shows what the numbers are based on.
- Secondly, due to the limitations of the data-set, I knew I had to only focus on the principal and interest costs of the home prices. The reason why this was crucial is because property taxes and insurance premiums vary wildly by county and home, especially in Florida, therefore an estimate of those costs would most certainly mislead readers.
- Lastly, I wanted to make sure the package can stay up to date and be used if new data is published. Therefore, in `compare_metros()` and `price_trend()`, the data used comes in as an argument with a default, rather than being fixed inside of the function. Meaning, the package works without extra steps needed. If a user doesn't put in new data, the package will just reuse the data that was previously bundled. However, there is a caveat. If a user passes in new data and it doesn't have the four columns: `metro`, `state`, `date`, and `home_value`. Then, the package may not run as intended.

## License

MIT

## AI use statement

For this project, I used Anthropic's Claude Opus 5.5 Medium tool to assist me. I had used the tool multiple times as it genuinely allowed me to refine my ideas and narrow my focus. For example, as I was looking for ways to translate my professional experience, it gave me some informative suggestions on how to find useful data-sets for home values, which I then settled for Zillow's Reserach website. Furthermore, on multiple occasions, I had used Anthropic's Claude model to guide me on which formulas are helpful to set up some functions like `compare_metros()` (which I struggled setting up in all honesty). To add, Anthropic's Claude gave me a clearer picture about how Git commands work, such as the "usethis" commands needed in the console. Regarding the logic and code in this project, I did come up with the majority of it, with AI on the sidelines if I truly needed assistance, like cleaning the raw data-set.
