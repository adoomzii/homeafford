#' Comparing the cities on their affordability
#'
#' This function will use the typical mortgage costs from the most recent month in the six metros and rank them from cheapest to most expensive.Then, we will create an S3 class so we can print out a clean summary of our findings.
#'
#' @param rate The interest rate of the mortgage as a decimal
#' @param down The down payment which is a fraction of the price
#' @param years The length of the loan in years. The default is 30
#' @param data The cleaned dataset that was sourced from Zillow
#' @return The object of class affordability, where the list of the results table will be stored.
#' @examples
#' compare_metros(rate = 0.065)
#' @export
compare_metros <- function(rate, down = 0.20, years = 30,
                           data = homeafford::zillow) {
  if (!is.numeric(rate)) stop("Rate must be a number")

  # 1. Find the most recent month in the data
  latest <- max(data$date)

  # 2. Keep only the rows from that month
  recent <- data[data$date == latest, ]

  # 3. Monthly payment for each metro
  recent$payment <- monthly_payment(recent$home_value, rate, down, years)

  # 4. Sort from cheapest to most expensive payment
  recent <- recent[order(recent$payment), ]

  # 5. Bundle the results into a list and give it a class
  result <- list(table = recent[, c("metro", "home_value", "payment")],
                 date  = latest,
                 rate  = rate,
                 down  = down,
                 years = years)
  class(result) <- "affordability"
  result
}
