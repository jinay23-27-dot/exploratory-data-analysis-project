NEI <- readRDS("summarySCC_PM25.rds")

baltimore <- subset(NEI, fips == "24510" & type == "ON-ROAD")
total <- aggregate(Emissions ~ year, data = baltimore, sum)

png("plot5.png")
plot(total$year, total$Emissions,
     type = "b",
     xlab = "Year",
     ylab = "Emissions",
     main = "Motor Vehicle Emissions in Baltimore")
dev.off()