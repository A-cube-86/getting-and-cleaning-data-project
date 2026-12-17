library(dplyr)

# 0. Download and extract dataset if not already in working directory
zip_url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_file <- "UCI_HAR_Dataset.zip"
data_dir <- "UCI HAR Dataset"

if (!dir.exists(data_dir)) {
  if (!file.exists(zip_file)) {
    download.file(zip_url, destfile = zip_file, mode = "wb")
  }
  unzip(zip_file)
}

# Read metadata tables
features <- read.table(file.path(data_dir, "features.txt"), stringsAsFactors = FALSE)
activity_labels <- read.table(file.path(data_dir, "activity_labels.txt"),
                              col.names = c("activity_id", "activity"),
                              stringsAsFactors = FALSE)

# 1. Merge the training and the test sets to create one data set
x_train <- read.table(file.path(data_dir, "train", "X_train.txt"))
y_train <- read.table(file.path(data_dir, "train", "y_train.txt"), col.names = "activity_id")
subj_train <- read.table(file.path(data_dir, "train", "subject_train.txt"), col.names = "subject")

x_test <- read.table(file.path(data_dir, "test", "X_test.txt"))
y_test <- read.table(file.path(data_dir, "test", "y_test.txt"), col.names = "activity_id")
subj_test <- read.table(file.path(data_dir, "test", "subject_test.txt"), col.names = "subject")

# Assign raw feature names before filtering so column selection is exact
colnames(x_train) <- features$V2
colnames(x_test)  <- features$V2

train_data <- cbind(subj_train, y_train, x_train)
test_data  <- cbind(subj_test, y_test, x_test)
merged_data <- rbind(train_data, test_data)

# 2. Extract only measurements on the mean and standard deviation for each measurement
# Matches exact mean() and std() functions (avoids meanFreq() or angle(..., Mean))
mean_std_cols <- grep("-(mean|std)\\(\\)", features$V2, value = TRUE)
extracted_data <- merged_data[, c("subject", "activity_id", mean_std_cols)]

# 3. Use descriptive activity names to name the activities in the data set
extracted_data <- extracted_data %>%
  left_join(activity_labels, by = "activity_id") %>%
  select(subject, activity, all_of(mean_std_cols))

# 4. Appropriately label the data set with descriptive variable names
clean_names <- names(extracted_data)
clean_names <- gsub("^t", "Time", clean_names)
clean_names <- gsub("^f", "Frequency", clean_names)
clean_names <- gsub("Acc", "Accelerometer", clean_names)
clean_names <- gsub("Gyro", "Gyroscope", clean_names)
clean_names <- gsub("Mag", "Magnitude", clean_names)
clean_names <- gsub("BodyBody", "Body", clean_names)
clean_names <- gsub("-mean\\(\\)-?", "Mean", clean_names)
clean_names <- gsub("-std\\(\\)-?", "StdDev", clean_names)
clean_names <- gsub("-", "", clean_names)

names(extracted_data) <- clean_names

# 5. Create a second, independent tidy data set with the average of each
#    variable for each activity and each subject
tidy_avg_data <- extracted_data %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

# Save tidy dataset for Coursera upload (row.names = FALSE per course convention)
write.table(tidy_avg_data, file = "tidy_har_averages.txt", row.names = FALSE)
