#' Create a new ERS Quarto or R Markdown file from a template
#'
#' @param file_name The name of the new file to create (e.g., "my_report"). You do not need to include the .qmd or .Rmd extension.
#' @param include_walkthrough If TRUE or "yes", use the walkthrough template; otherwise, use the standard template
#' @param type The type of file to create: "qmd" (Quarto, the default) or "rmd" (R Markdown)
#' @return Invisibly returns the path of the new file created in your working directory
#' @examples
#' \dontrun{
#' # Quarto (the default) - creates my_report.qmd
#' ers_template("my_report")
#'
#' # Quarto walkthrough, with inline guidance
#' ers_template("my_report", include_walkthrough = TRUE)
#'
#' # R Markdown - creates my_report.Rmd
#' ers_template("my_report", type = "rmd")
#' }
#' @export
ers_template <- function(file_name,
                         include_walkthrough = FALSE,
                         type = c("qmd", "rmd")) {
  type <- match.arg(type)

  # Decide whether to use the walkthrough template
  use_walkthrough <- isTRUE(include_walkthrough) ||
    identical(include_walkthrough, "yes")

  # Drop a .Rmd/.qmd extension if the user supplied one, so we can add the
  # extension that matches the requested type
  file_name <- sub("\\.(rmd|qmd)$", "", file_name, ignore.case = TRUE)

  if (type == "rmd") {
    # Choose the template name based on the user's choice
    if (use_walkthrough) {
      template_to_use <- "erstools_walkthrough"
    } else {
      template_to_use <- "ERS_RMarkdown_Template"
    }

    # Create the new R Markdown file using the chosen template
    new_file <- rmarkdown::draft(
      file = file_name,
      template = template_to_use,
      package = "erstools"
    )

    message(
      "Created ", basename(new_file), " (R Markdown)."
    )

    return(invisible(new_file))
  }

  # Quarto: Positron has no template picker and Quarto has no equivalent of
  # rmarkdown::draft(), so copy the skeleton ourselves
  if (use_walkthrough) {
    template_to_use <- "erstools_walkthrough"
  } else {
    template_to_use <- "ERS_Quarto_Template"
  }

  skeleton <- system.file(
    "quarto/templates",
    template_to_use,
    "skeleton.qmd",
    package = "erstools"
  )

  if (identical(skeleton, "")) {
    stop(
      "Could not find the Quarto template \"", template_to_use, "\". ",
      "Try reinstalling erstools with erstools::ers_update_erstools().",
      call. = FALSE
    )
  }

  new_file <- paste0(file_name, ".qmd")

  if (file.exists(new_file)) {
    stop(
      "\"", new_file, "\" already exists in ", getwd(), ". ",
      "Choose a different file_name or delete the existing file.",
      call. = FALSE
    )
  }

  copied <- file.copy(from = skeleton, to = new_file)

  if (!copied) {
    stop("Could not create \"", new_file, "\" in ", getwd(), ".", call. = FALSE)
  }

  message(
    "Created ", new_file, " (Quarto). ",
    "Use type = \"rmd\" if you need an R Markdown file."
  )

  invisible(new_file)
}
