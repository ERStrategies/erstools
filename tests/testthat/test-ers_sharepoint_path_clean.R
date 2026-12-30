
library(testthat)
library(dplyr)
folder_internal_clean <- "Core Services/Strategy & Innovation/Data Strategy & Innovation/DO NOT MOVE OR EDIT - Test data for R Scripts/erstools"
folder_internal <- "https://erstrategies1.sharepoint.com/sites/orgfiles/Shared%20Documents/Core%20Services/Strategy%20&%20Innovation/Data%20Strategy%20&%20Innovation/DO%20NOT%20MOVE%20OR%20EDIT%20-%20Test%20data%20for%20R%20Scripts/erstools"
folder_client_work <- "https://erstrategies1.sharepoint.com/sites/orgfiles/Client%20Work/District%20Partners/DSI_TESTING_ONLY"
folder_external <- "https://erstrategies1.sharepoint.com/sites/external/Shared%20Documents/School%20System%20Partners/DSI_TESTING_ONLY"
folder_data_hub <- "https://erstrategies1.sharepoint.com/sites/ers-data/Shared%20Documents/District%20Data/Final%20Comp%20Data%20Tables/DSI_TESTING_ONLY"


test_that("ampersands and other encoded characters are decoded", {
  url <- "https://erstrategies1.sharepoint.com/sites/orgfiles/Client%20Work/District%20Partners/East%20Ramapo/26-27%20Budget%20Process%20%26%20HS%20Design/Data%20%26%20Analysis%20-%20Secure"
  out <- ers_sharepoint_path_clean(url)
  expect_equal(out$drive_name, "client_work_drive")
  expect_equal(out$path_clean,
               "District Partners/East Ramapo/26-27 Budget Process & HS Design/Data & Analysis - Secure")
})


test_that("drive is detected correctly for each SharePoint site", {
  expect_equal(ers_sharepoint_path_clean(folder_internal)$drive_name,    "internal_drive")
  expect_equal(ers_sharepoint_path_clean(folder_client_work)$drive_name, "client_work_drive")
  expect_equal(ers_sharepoint_path_clean(folder_external)$drive_name,    "external_drive")
  expect_equal(ers_sharepoint_path_clean(folder_data_hub)$drive_name,    "data_hub_drive")
  expect_equal(ers_sharepoint_path_clean(folder_internal)$path_clean,    folder_internal_clean)
})
