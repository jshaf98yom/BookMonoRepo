# Script to Create Chapter Subdirectories
# Set the root directory of your project
project_root <- here::here() # Best Practice!
library(here)
here()

# project_root <- "." # Alternative: Current working directory (less robust)
# Number of chapters
num_chapters <- 28
# Loop through chapter numbers and create directories
for (i in 1:num_chapters) 
  {
  # Format the chapter number with leading zeros if needed (e.g., "chapter_01")
  chapter_num_str <- sprintf("%02d", i) # Two-digit format
  chapter_dir_name <- paste0("chapter_", chapter_num_str)
  # Construct the full path to the chapter directory
  chapter_dir_path <- file.path(project_root, chapter_dir_name)
  # Check if the directory already exists
  if (!dir.exists(chapter_dir_path)) 
    {
    # Create the directory
    dir.create(chapter_dir_path)
    cat("Created directory:", chapter_dir_path, "\n") #Inform user
    # Optionally, create an R script inside the chapter directory
    #script_file_name <- paste0(chapter_dir_name, ".R")
    #script_file_path <- file.path(chapter_dir_path, script_file_name)
    # Check if the R script already exists
   #if (!file.exists(script_file_path)) 
    #{
    #  file.create(script_file_path)
    #  cat('Created R script:', script_file_path, "\n")
    }
  else
  {
    cat('Directory already exists:', chapter_dir_path, "\n")
  } 
    }
#}
cat('Finished creating chapter directories.\n') # Inform user upon completion
