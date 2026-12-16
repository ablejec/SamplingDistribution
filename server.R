## ----sDist---------------------------------------------------------------
# sDist
sDist <- function(N=100,n=9,DIST=rnorm,FUN=mean,...){
X <- DIST(N*n,...) # generate random numbers
X <- matrix(X,N,n) # reshape them into a N x n matrix
M <- apply(X,1,FUN) # calculate the vector of means
head(M) # display first few
range(M) # display the range of estimates
#
par(mfrow=c(2,1)) # organize space for plots in 2 rows, 1 column
(xlimits=range(X)) # get the range of sampled values
hist(X,prob=TRUE,xlim=xlimits,col="lightgreen",
main="Distribution of X")
hist(M,prob=TRUE,xlim=xlimits,col="lightblue",
main="Distribution of estimates",xlab="estimates")
}

## ----server.R------------------------------------------------------------
# server.R
require(shiny)

# Define server logic required to generate and plot a random distribution
shinyServer(function(input, output) {

  # Expression that generates a plot of the distribution. The expression
  # is wrapped in a call to renderPlot to indicate that:
  #
  #  1) It is "reactive" and therefore should be automatically
  #     re-executed when inputs change
  #  2) Its output type is a plot
  #

  output$plotdist <- renderPlot({

    # sampling distribution plot
    distfun <- eval(as.name(paste0("r",input$dist)))
    parameter <- input$parameter
    sDist(input$N,input$n,DIST=distfun,FUN=parameter)
  },height=500)
})


