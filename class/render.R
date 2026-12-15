# Run this from inside the deck folder -- everything below keys off `lesson`.
lesson <- basename(getwd())

# Note: each deck's _extensions is a symlink to class/_extensions

# Build the slides
renderthis::to_html("index.qmd", "index.html")
renderthis::to_pdf("index.html", paste0(lesson, ".pdf"))

# Compress the PDF to reduce size
tools::compactPDF(paste0(lesson, ".pdf"), gs_quality = 'ebook')

# Zip up the class practice files students download from the class page.

practice_base <- c(
  'practice.R',
  'practice-solutions.R'
)

# Data files the practice code reads, keyed by folder name (not week number)
practice_extras <- list(
  '8-data-frames' = 'data/data.csv',
  '9-data-wrangling' = 'data/wildlife_impacts.csv',
  '10-data-visualization' = c(
    'data/bear_killings.csv',
    'data/wildlife_impacts.csv'
  ),
  '11-programming-with-data' = 'data/us_covid.csv'
)

extras <- if (lesson %in% names(practice_extras)) {
  practice_extras[[lesson]]
} else {
  character(0)
}

practice_files <- c(practice_base, extras)
practice_files <- practice_files[file.exists(practice_files)]

zipfile <- paste0(lesson, ".zip")
unlink(zipfile)

# Lecture-only weeks have nothing to hand out
if (length(practice_files)) {
  zip::zip(zipfile = zipfile, files = practice_files)
}
