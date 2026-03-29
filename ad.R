library(dplyr)
library(ggplot2)


data=("db")
print(summary(data))
print(dim(data))
print(str(data))
print(head(data))
print(tail(data))
print(names(data))

print(unique(data$Channel))

data$Gender[data$Gender == "Men"] <- "M"
data$Gender[data$Gender == "Women"] <- "W"

print(unique(data$Gender))

# Parse Date
data$Date <- as.Date(data$Date, format = "%d-%m-%Y")

# stimulate incerase in sales on Amazon by 10%


#

# visualize amount per gender as bar graph
gender_sums <- tapply(data$Amount, data$Gender, sum)

# 2. Create the barplot using the result
barplot(gender_sums,
        col = "blue",
        main = "Amount per Gender",
        xlab = "Gender",
        ylab = "Amount"
)

# visualize amount per top 10 states as piechart
state_sums <- tapply(data$Amount, data$ship.state, sum, na.rm = TRUE)
top_10_states <- head(sort(state_sums, decreasing = TRUE), 10)

# Create the piechart using the result
pie(top_10_states,
    col = rainbow(length(top_10_states)),
    main = "Amount per State (Top 10)"
)

# stimulate incerase in sales on Amazon by 10%
data_scenario <- data %>%
  mutate(
    Scenario_Amount = if_else(Channel == "Amazon", Amount * 1.10, Amount)
  )

# Calculate the difference
baseline <- sum(data$Amount)
new_total <- sum(data_scenario$Scenario_Amount)
impact <- new_total - baseline

cat("Total Revenue Growth: ", impact)

# stimulate increase in Sales in Maharashtra by 15%
data_scenario <- data %>%
  mutate(
    Scenario_Amount = if_else(ship.state == "Maharashtra", Amount * 1.15, Amount)
  )

# Calculate the difference
baseline <- sum(data$Amount)
new_total <- sum(data_scenario$Scenario_Amount)
impact <- new_total - baseline

cat("Total Revenue Growth: ", impact)



# Simulate 15% discount on Kurtas + 10% increase in sales volume for Kurtas

data_scenario <- data %>%
  mutate(
    Scenario_Amount = if_else(
      Category == "Kurta",
      Amount * 0.9 * 1.5, # 15% discount + 10% sales increase
      Amount
    )
  )

# Calculate totals and impact
baseline <- sum(data$Amount)
new_total <- sum(data_scenario$Scenario_Amount)
impact <- new_total - baseline
impact_pct <- (impact / baseline) * 100

# Print results
cat("Baseline Revenue          :", baseline, "\n")
cat("New Scenario Revenue      :", new_total, "\n")
cat("Revenue Impact            :", impact, "\n")
cat("Revenue Impact (%)        :", round(impact_pct, 2), "%\n")
