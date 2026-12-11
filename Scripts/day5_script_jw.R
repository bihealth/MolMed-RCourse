iris

library(tidyverse)

#iris$Sepal.Area <- iris$Sepal.Length * iris$Sepal.Width # base R

iris <- iris |> mutate(Sepal.Area = Sepal.Length * Sepal.Width) # tidyverse
iris

iris |> filter(Sepal.Area > 15)
iris |> filter(!Sepal.Area > 15) # same as filter(Sepal.Area <= 15)


library(ggplot2)

p1 <- ggplot(iris,
       aes(x = Sepal.Length,
           y = Sepal.Width,
           color = Species)) +
  geom_point(size=3) +
  geom_abline(intercept = -2.8,
              slope = 1.1,
              color = "red") +
  scale_color_manual(values = colors_map) +
  labs(x = "Sepal length", y = "Sepal width", 
       title = "The iris data set") +
  theme_minimal()
p2 <- ggplot(iris,
             aes(x = Sepal.Length,
                 y = Sepal.Width,
                 color = Species)) +
  geom_point(size=3) +
  geom_abline(intercept = -2.8,
              slope = 1.1,
              color = "red") +
  scale_color_viridis_d() +
  labs(x = "Sepal length", y = "Sepal width", 
       title = "The iris data set") +
  theme_minimal()
plot_grid(p1, p2, ncol=2, labels = c("A", "B"))

library(ggbeeswarm)
ggplot(iris,
             aes(x = Species,
                 y = Sepal.Width)) +
  geom_beeswarm(alpha = 0.2)  

iris

df <- iris |>
  # add a row identifier column
  mutate(ID = paste0("ID", 1:n())) |>
  # reshape to long format
  pivot_longer(cols = 1:4,
               names_to = "measurement",
               values_to = "value")

ggplot(df, aes(x=measurement, y=value, color=Species)) +
  geom_boxplot()

ggplot(df, aes(x=Species, y=value)) +
  geom_violin() +
  geom_boxplot(width = .1) +
  geom_jitter(width = .2, alpha = .2, size = .2) +
  facet_wrap(~ measurement, ncol=2) +
  theme_minimal()


airquality
plot(airquality$Wind, airquality$Ozone, log="x")
m <- lm(Ozone ~ log(Wind), data = airquality)
summary(m)

am <- lm(Sepal.Width ~ Species, data = iris)
summary(am)
anova(am)

mtcars
plot(mtcars$disp, mtcars$mpg)
plot(mtcars$hp, mtcars$mpg)

m1 <- lm(mpg ~ hp, data=mtcars)
m2 <- lm(mpg ~ hp + disp, data = mtcars)

anova(m1, m2)
m3 <- lm(mpg ~ hp * disp, data = mtcars)
anova(m3, m2)


