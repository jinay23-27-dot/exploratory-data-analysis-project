NEI <- readRDS("summarySCC_PM25.rds")

baltimore <- subset(NEI, fips == "24510")
total <- aggregate(Emissions ~ year, data = baltimore, sum)

png("plot2.png")
plot(total$year, total$Emissions,
     type = "b",
     xlab = "Year",
     ylab = "PM2.5 Emissions",
     main = "Baltimore PM2.5 Emissions (1999-2008)")
dev.off()
