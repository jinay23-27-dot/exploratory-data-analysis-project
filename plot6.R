library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")

data <- subset(NEI, type == "ON-ROAD" & (fips == "24510" | fips == "06037"))

data$city <- ifelse(data$fips == "24510", "Baltimore", "Los Angeles")

total <- aggregate(Emissions ~ year + city, data = data, sum)

png("plot6.png")
ggplot(total, aes(x = factor(year), y = Emissions, color = city, group = city)) +
  geom_line() +
  geom_point() +
  labs(title = "Motor Vehicle Emissions: Baltimore vs LA",
       x = "Year",
       y = "Emissions")
dev.off()