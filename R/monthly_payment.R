#' Calculating the monthly mortgage payment
#'
#' For this function, we want to figure out how much the monthly commitments are based on the parameters given. However, this will only convey the principal and interest only.
#'
#' @param price This is the base price of the home, in US Dollars.
#' @param rate This is the interest rate in decimal form, eg. 0.065.
#' @param down This is the initial down payment which is a fraction of the price. If left blank, the default will be 0.20 (20 percent)
#' @param years This is the length of the loan in years to pay the off the mortgage (typically starts at 30)
#' @return This outputs the amount of money in US dollars the house is going to cost for one month.
#' @examples
#' monthly_payment(400000, rate = 0.065)
#' @export
monthly_payment <- function(price, rate, down = 0.20, years = 30) {
  # stop if price or rate is not a number.
  if (!is.numeric(price)) stop("Price must be a number")
  if (!is.numeric(rate)) stop("Rate must be a number")

  P <- price - (price*down) # Loan amount
  r <- rate/12 # Monthly rate
  n <- years*12 # Amount of payments needed to complete mortgage

  P * r * (1 + r)^n / ((1 + r)^n - 1) # Standard loan formula used by banks to calculate monthly payment.
}
