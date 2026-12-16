## ----ui.R----------------------------------------------------------------
# ui.R
require(shiny)

# Define UI for application that plots random distributions
shinyUI(pageWithSidebar(

  # Application title
  headerPanel("Sampling distribution"),

  sidebarPanel(

  radioButtons("dist", "Distribution type:",
                 list("Normal" = "norm",
                      "Uniform" = "unif",
                      "Log-normal" = "lnorm",
                      "Exponential" = "exp")),
  radioButtons("parameter", "Estimator:",
                 list("Mean" = "mean",
                      "Median" = "median",
                      "Variance" = "var",
                      "Maximum" = "max")),

    sliderInput("n",
                "Number of observations:",
                min = 1,
                max = 200,
                value = 9),


    sliderInput("N",
                "Number of samples:",
                min = 1,
                max = 500,
                value = 100)
    ),


  # Show a plot of the generated distribution
  mainPanel(
    plotOutput("plotdist")
  )
))

