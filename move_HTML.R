#Move the rendered HTML files from the R-folder to the results-folder

html_files <- list.files("R", pattern = "\\.html$", full.names = TRUE)

file.rename(
  html_files,
  file.path("results", basename(html_files))
)

#When running this script post-render, it causes the following
#"ERROR: No output created by quarto render..."
#However, the file is created, but because it is most right after rendering, the system cannot find it in its original directory and therefore assumes it was not created
#This is a problem known to the developers, which they are working on: https://github.com/quarto-dev/quarto-cli/issues/12987?utm_source=chatgpt.com

print("NOTE: If you receive an error message saying 'No output created by quarto render ...', ignore it - the output was created as intended. This is a problem with Quarto known to the developers.")
