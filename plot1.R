NEI <- readRDS("summarySCC_PM25.rds")

total_emissions <- aggregate(Emissions ~ year, data = NEI, sum)

png("plot1.png")
plot(total_emissions$year, total_emissions$Emissions,
     type = "b",
     xlab = "Year",
     ylab = "Total PM2.5 Emissions",
     main = "Total PM2.5 Emissions in US (1999-2008)")
dev.off()