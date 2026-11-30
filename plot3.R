
#Script 3

# Download data
zip_url <- "https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip"
zip_file <- "household_power_consumption.zip"
data_file <- "household_power_consumption.txt"

if (!file.exists(data_file)) {
  if (!file.exists(zip_file)) {
    download.file(zip_url, zip_file, mode = "wb")
  }
  unzip(zip_file)
}

# Read data
data <- read.table(
  data_file, header = TRUE, sep = ";",
  na.strings = "?", stringsAsFactors = FALSE
)

# Keep only the two dates required by the assignment.
data <- data[data$Date %in% c("1/2/2007", "2/2/2007"), ]

# Convert "Date","Time" columns and combine them into one timestamp.
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")
datetime <- strptime(
  paste(data$Date, data$Time),
  format = "%Y-%m-%d %H:%M:%S"
)

png("plot3.png", width = 480, height = 480)
plot(
  datetime, data$Sub_metering_1,
  type = "l",
  xlab = "",
  ylab = "Energy sub metering"
)
lines(datetime, data$Sub_metering_2, col = "red")
lines(datetime, data$Sub_metering_3, col = "blue")
legend(
  "topright",
  legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
  col = c("black", "red", "blue"),
  lty = 1,
  bty = "n"
)
dev.off()

