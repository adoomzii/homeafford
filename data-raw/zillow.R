# Code to prepare Zillow data-set

# Read raw Zillow Home Value Index file
raw <- read.csv("data-raw/Metro_zhvi_uc_sfrcondo_tier_0.33_0.67_sm_sa_month.csv",
                check.names = FALSE)

dim(raw)
names(raw)[1:8]

# Keep only the metros we want to investigate
metros <- c("Tampa, FL", "Orlando, FL", "Miami, FL",
            "Jacksonville, FL", "Atlanta, GA", "Charlotte, NC")

sub <- raw[raw$RegionName %in% metros, ]

nrow(sub)
sub$RegionName

# Reshape from wide structure to long structure, where one row conveys one metro per month
months <- names(sub)[-(1:5)]

zillow <- data.frame(
  metro      = rep(sub$RegionName, times = length(months)),
  state      = rep(sub$StateName,  times = length(months)),
  date       = rep(months, each = nrow(sub)),
  home_value = unlist(sub[, months], use.names = FALSE)
)

# Turn the date text into real dates, then keep 2015 onward
zillow$date <- as.Date(zillow$date)
zillow <- zillow[zillow$date >= as.Date("2015-01-01"), ]

# Reset row numbers after filtering
rownames(zillow) <- NULL

# Check for missing values
sum(is.na(zillow$home_value))

dim(zillow)
head(zillow)

usethis::use_data(zillow, overwrite = TRUE)
