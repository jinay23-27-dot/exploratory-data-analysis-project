NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

coal_scc <- SCC[grepl("coal", SCC$Short.Name, ignore.case = TRUE), ]

coal_data <- merge(NEI, coal_scc, by = "SCC")
total <- aggregate(Emissions ~ year, data = coal_data, sum)

png("plot4.png")
plot(total$year, total$Emissions,
     type = "b",
     xlab = "Year",
     ylab = "Emissions",
     main = "Coal Combustion Emissions (US)")
dev.off()