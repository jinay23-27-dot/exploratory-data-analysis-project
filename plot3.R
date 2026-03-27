library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")

baltimore <- subset(NEI, fips == "24510")
total <- aggregate(Emissions ~ year + type, data = baltimore, sum)

png("plot3.png")
ggplot(total, aes(x = factor(year), y = Emissions, fill = type)) +
  geom_bar(stat = "identity") +
  facet_wrap(~type) +
  labs(title = "Baltimore Emissions by Source Type",
       x = "Year",
       y = "Emissions")
dev.off()