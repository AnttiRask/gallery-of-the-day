# Fills in any of the last few days (catch_up_days in R/daily.R) that is missing
# its caption or its image. Runs in the daily workflow after today's image, so a
# day that a late or skipped GitHub run never made is filled in by the next run.
# Days that are complete are left alone.

OPENAI_API_KEY <- Sys.getenv("OPENAI_API_KEY")
if (OPENAI_API_KEY == "") {
    stop("OPENAI_API_KEY is not set (add it to the environment or .Renviron)")
}

R2_ACCOUNT_ID        <- Sys.getenv("R2_ACCOUNT_ID")
R2_ACCESS_KEY_ID     <- Sys.getenv("R2_ACCESS_KEY_ID")
R2_SECRET_ACCESS_KEY <- Sys.getenv("R2_SECRET_ACCESS_KEY")
R2_BUCKET_NAME       <- Sys.getenv("R2_BUCKET_NAME")

source("R/turso.R")
source("R/config.R")
source("R/wikipedia.R")
source("R/openai.R")
source("R/r2.R")
source("R/daily.R")

library(conflicted)
    conflicts_prefer(dplyr::filter)
library(aws.s3)
library(curl)
library(dplyr)
library(httr2)
library(jsonlite)
library(lubridate)
library(purrr)
library(stringr)

r2 <- r2_client(R2_ACCOUNT_ID, R2_ACCESS_KEY_ID, R2_SECRET_ACCESS_KEY, R2_BUCKET_NAME)

# The flow is in R/daily.R
catch_up(today(), r2)
