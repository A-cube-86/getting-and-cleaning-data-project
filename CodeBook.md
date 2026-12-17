
---

### 2. `CodeBook.md`

```markdown
# Code Book — Tidy UCI HAR Averages Dataset

## Source Data

The data originate from the **Human Activity Recognition Using Smartphones Dataset** (UCI Machine Learning Repository), collected from 30 volunteers (ages 19–48) wearing a Samsung Galaxy S II smartphone on the waist while performing six activities (`WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING`). Accelerometer and gyroscope 3-axial linear acceleration and angular velocity signals were captured at a constant rate of 50 Hz.

Files used by `run_analysis.R`:
* `features.txt`: List of all 561 feature names.
* `activity_labels.txt`: Mapping between numeric activity codes (`1`–`6`) and descriptive activity names.
* `train/subject_train.txt`, `train/X_train.txt`, `train/y_train.txt`: Training set subjects, 561-feature observations, and activity labels.
* `test/subject_test.txt`, `test/X_test.txt`, `test/y_test.txt`: Test set subjects, 561-feature observations, and activity labels.

## Data Transformations

1. **Merging:** Training and test observations were row-bound after attaching subject and activity columns and assigning raw feature names from `features.txt`.
2. **Subset Selection:** Only variables corresponding to exact mean (`-mean()`) and standard deviation (`-std()`) measurements were retained (66 features), excluding `meanFreq()` and angle summary features.
3. **Activity Labeling:** Numeric activity codes were joined to `activity_labels.txt` to label each observation with its descriptive activity name.
4. **Variable Naming:** Abbreviations and punctuation were standardized into readable names:
   * Leading `t` -> `Time`
   * Leading `f` -> `Frequency`
   * `Acc` -> `Accelerometer`
   * `Gyro` -> `Gyroscope`
   * `Mag` -> `Magnitude`
   * `BodyBody` -> `Body`
   * `-mean()` -> `Mean`, `-std()` -> `StdDev`, hyphens removed, and axis suffixes (`X`, `Y`, `Z`) preserved where applicable.
5. **Aggregation:** Observations were grouped by `subject` and `activity`, and the arithmetic mean (`mean()`) of each of the 66 variables was calculated for each subject-activity combination (30 subjects x 6 activities = 180 rows, 68 columns).

## Variables in `tidy_har_averages.txt`

* `subject`: Integer ID (`1` to `30`) identifying the study volunteer.
* `activity`: Character string identifying the physical activity performed (`WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING`).
* **66 Averaged Measurement Variables:** Mean values (computed per subject and activity) of the selected time-domain (`Time...`) and frequency-domain (`Frequency...`) accelerometer (`Accelerometer`) and gyroscope (`Gyroscope`) mean (`Mean`) and standard deviation (`StdDev`) measurements, including body (`Body`), gravity (`Gravity`), jerk (`Jerk`), magnitude (`Magnitude`), and axis (`X`, `Y`, `Z`) components:
  * `TimeBodyAccelerometerMeanX`, `TimeBodyAccelerometerMeanY`, `TimeBodyAccelerometerMeanZ`
  * `TimeBodyAccelerometerStdDevX`, `TimeBodyAccelerometerStdDevY`, `TimeBodyAccelerometerStdDevZ`
  * `TimeGravityAccelerometerMeanX`, `TimeGravityAccelerometerMeanY`, `TimeGravityAccelerometerMeanZ`
  * `TimeGravityAccelerometerStdDevX`, `TimeGravityAccelerometerStdDevY`, `TimeGravityAccelerometerStdDevZ`
  * `TimeBodyAccelerometerJerkMeanX`, `TimeBodyAccelerometerJerkMeanY`, `TimeBodyAccelerometerJerkMeanZ`
  * `TimeBodyAccelerometerJerkStdDevX`, `TimeBodyAccelerometerJerkStdDevY`, `TimeBodyAccelerometerJerkStdDevZ`
  * `TimeBodyGyroscopeMeanX`, `TimeBodyGyroscopeMeanY`, `TimeBodyGyroscopeMeanZ`
  * `TimeBodyGyroscopeStdDevX`, `TimeBodyGyroscopeStdDevY`, `TimeBodyGyroscopeStdDevZ`
  * `TimeBodyGyroscopeJerkMeanX`, `TimeBodyGyroscopeJerkMeanY`, `TimeBodyGyroscopeJerkMeanZ`
  * `TimeBodyGyroscopeJerkStdDevX`, `TimeBodyGyroscopeJerkStdDevY`, `TimeBodyGyroscopeJerkStdDevZ`
  * `TimeBodyAccelerometerMagnitudeMean`, `TimeBodyAccelerometerMagnitudeStdDev`
  * `TimeGravityAccelerometerMagnitudeMean`, `TimeGravityAccelerometerMagnitudeStdDev`
  * `TimeBodyAccelerometerJerkMagnitudeMean`, `TimeBodyAccelerometerJerkMagnitudeStdDev`
  * `TimeBodyGyroscopeMagnitudeMean`, `TimeBodyGyroscopeMagnitudeStdDev`
  * `TimeBodyGyroscopeJerkMagnitudeMean`, `TimeBodyGyroscopeJerkMagnitudeStdDev`
  * `FrequencyBodyAccelerometerMeanX`, `FrequencyBodyAccelerometerMeanY`, `FrequencyBodyAccelerometerMeanZ`
  * `FrequencyBodyAccelerometerStdDevX`, `FrequencyBodyAccelerometerStdDevY`, `FrequencyBodyAccelerometerStdDevZ`
  * `FrequencyBodyAccelerometerJerkMeanX`, `FrequencyBodyAccelerometerJerkMeanY`, `FrequencyBodyAccelerometerJerkMeanZ`
  * `FrequencyBodyAccelerometerJerkStdDevX`, `FrequencyBodyAccelerometerJerkStdDevY`, `FrequencyBodyAccelerometerJerkStdDevZ`
  * `FrequencyBodyGyroscopeMeanX`, `FrequencyBodyGyroscopeMeanY`, `FrequencyBodyGyroscopeMeanZ`
  * `FrequencyBodyGyroscopeStdDevX`, `FrequencyBodyGyroscopeStdDevY`, `FrequencyBodyGyroscopeStdDevZ`
  * `FrequencyBodyAccelerometerMagnitudeMean`, `FrequencyBodyAccelerometerMagnitudeStdDev`
  * `FrequencyBodyAccelerometerJerkMagnitudeMean`, `FrequencyBodyAccelerometerJerkMagnitudeStdDev`
  * `FrequencyBodyGyroscopeMagnitudeMean`, `FrequencyBodyGyroscopeMagnitudeStdDev`
  * `FrequencyBodyGyroscopeJerkMagnitudeMean`, `FrequencyBodyGyroscopeJerkMagnitudeStdDev`
