#' How have the prices changed since 2015?
#'
#' With this function, it will portray the changes in home costs since 2015 for one metro.
#'
#' @param metro The name of the metro, written in "city, state" format
#' @param data The data is the data-set sourced from Zillow
#' @return The output will be a data-frame with three columns: date, home_value, and pct_change
#' @examples
#' tail(price_trend("Tampa, FL"))
#' @export
price_trend <- function(metro, data = homeafford::zillow) {
  if (!(metro %in% data$metro)) stop("Metro is not a part of the selected list")

  # 1. Keep only the rows for this metro
  trend <- data[data$metro == metro, ]

  # 2. Put the rows in date order
  trend <- trend[order(trend$date), ]

  # 3. Percent change since the first month
  first_value <- trend$home_value[1]
  trend$pct_change <- ((trend$home_value-first_value)/first_value)*100

  rownames(trend) <- NULL
  trend[, c("date", "home_value", "pct_change")]
}
