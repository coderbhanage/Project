library(shiny)
library(ggplot2)
library(shinydashboard)


# User Interface Description
# - defines how inputs and output widgets are displayed on the page

ui <- fluidPage(
  
  tabsetPanel(
    tabPanel("Data", fluid = TRUE,
             
             
             sidebarLayout(
               sidebarPanel(
                 fileInput("file1", "Choose CSV File",
                           multiple = FALSE,
                           accept = c("text/csv",
                                      "text/comma-separated-values,text/plain",
                                      ".csv")),
                 h2("Missing Values"),
                 plotOutput("miss")
               ),
               
               mainPanel(
                 tableOutput("contents")
               )
             )),
    
    tabPanel("Data Vizualization", fluid = TRUE,
             
             
             fluidRow(
               column(6,plotlyOutput('viz1')),
               column(6,plotlyOutput('viz2'))
             ),
             fluidRow(
               column(4,plotOutput('viz3')),
               column(4,plotlyOutput('viz4')),
               column(4,plotlyOutput('viz5'))
             ),
             fluidRow(
               column(3,plotlyOutput('viz6')),
               column(5,plotlyOutput('viz7')),
               column(4,plotlyOutput('viz8'))
               
             )
    ),
    
    
    
    
    
    # Kaplan Meiner  
    tabPanel("Kaplan Meiner", fluid = TRUE,
             box(title = "KM plot", 
                 status = "primary", 
                 solidHeader = TRUE,
                 width = 10,
                 height = 150,
                 selectInput(
                   inputId = "covariates", 
                   label = "Select a covariate", 
                   choices = colnames(df_imputed_age[,-c('PatientID','age','Survival.time','deadstatus.event')]), 
                   selected = "gender",
                   multiple = FALSE
                 )
             )
             ,
             mainPanel(plotOutput("ggplot1"))
             ,
             box(
               title = "Summary", 
               status = "warning", 
               solidHeader = TRUE,
               width = 10,
               height = 130,
               verbatimTextOutput("summaryDset"))
             
    ),
    
    ## CPH
    
    tabPanel("Cox Proportional Hazard Model", fluid = TRUE,
             box(title = "Hazard Plot", 
                 status = "primary", 
                 solidHeader = TRUE,
                 width = 10,
                 height = 150,uiOutput("col")
             )
             ,
             mainPanel(plotOutput("hz1"))
             ,
             box(
               title = "Summary", 
               status = "warning", 
               solidHeader = TRUE,
               width = 10,
               height = 130,
               verbatimTextOutput("summarycph"))
             
    ),
    
    ## parametric model
    tabPanel(
      "Parametric Model - AFT", fluid = TRUE,
      
      mainPanel(width = 12, 
      fluidRow(
        column(4,box(title = "Parametric Model Outputs", 
                     status = "primary", 
                     solidHeader = TRUE,
                     width = 10,
                     height = 100,selectInput(
                       inputId = "variable", 
                       label = "Select a covariate", 
                       choices = colnames(train[,-c('PatientID','Survival.time','deadstatus.event')]), 
                       selected = "gender",
                       multiple = FALSE
                     )),
               column(6,  numericInput("A", "Enter age", value=50),
                      textInput("T", "Enter T stage"),
                      textInput("N", "Enter N stage"),
                      textInput("M", "Enter M stage"),
                      textInput("O", "Enter Overall stage"),
                      textInput("H", "Enter Histology"),
                      textInput("G", "Enter gender"),
                      
                      actionButton("goButton", "Go!"),
                      verbatimTextOutput("text")
               )
               
               
        ),
        column(7,plotOutput("p2")))
      ,
      fluidRow(column(5,box(title = "Survival Predictions for new data", 
                            status = "primary", 
                            solidHeader = TRUE,
                            width = 7,
                            height = 100,uiOutput('table'))),
               
               column(7,box(
                 title = "Summary", 
                 status = "warning", 
                 solidHeader = TRUE,
                 width = 10,
                 height = 130,
                 verbatimTextOutput("summarypara"))
                 
               )
               
      )  
               
      )
    )
  )
  
)


server <- function(input, output, session) {
  
  
  output$contents <- renderTable({
    req(input$file1)
    df <- read.csv(input$file1$datapath)
    df<- as.data.table(df)
    return (head(df,20))
    
    
  })
  
  
  output$miss <- renderPlot({
    library(naniar)
    req(input$file1)
    df <- read.csv(input$file1$datapath)
    df<- as.data.table(df)
    vis_miss(df)     
  })
  
  
  output$summaryDset <- renderPrint({
    formula_text <- paste0("Surv(Survival.time, as.numeric(deadstatus.event)) ~ ", as.factor(input$covariates))
    survdiff(as.formula(formula_text),data = df_imputed_age)
  })
  
  output$ggplot1 <- renderPlot({ 
    formula_text <- paste0("Surv(Survival.time, as.numeric(deadstatus.event)) ~ ", as.factor(input$covariates))
    fit <- surv_fit(as.formula(formula_text), data=df_imputed_age)
    ggsurvplot(fit, data = df_imputed_age,
               pval = TRUE,
               risk.table = TRUE, # Add risk table
               risk.table.col = "strata", # Change risk table color by groups
               linetype = "strata", # Change line type by groups
               surv.median.line = "hv", # Specify median survival
               ggtheme = theme_bw(),surv.plot.height = 1.5,
               font.x = c(12, face = "bold"), 
               font.y = c(12, face = "bold"), font.tickslab = c(12), 
               font.legend = c(12), risk.table.fontsize = 4, size = 1, tables.height = 0.3# Change 
    )
    
  })
  
  output$viz1 <-renderPlotly({
    
    df <- read.csv(input$file1$datapath)
    df<- as.data.table(df)
    viz1(df,a,b,c,d)
    
  })
  
  output$viz2 <-renderPlotly({
    
    df <- read.csv(input$file1$datapath)
    df<- as.data.table(df)  
    viz2(df,a1,b2,c3,d4,e5,f6)
    
  })
  
  output$viz3 <-renderPlot({
    df <- read.csv(input$file1$datapath)
    df<- as.data.table(df)
    ggplot(df,aes(x=Survival.time,fill=gender))+geom_density(alpha=0.4)})
  
  
  output$viz4 <-renderPlotly({
    
    df <- read.csv(input$file1$datapath)
    df<- as.data.table(df)
    viz4(df)
  })
  
  
  output$viz5 <-renderPlotly({
    
    df <- read.csv(input$file1$datapath)
    df<- as.data.table(df)
    p <- ggplot(df, aes(Overall.Stage, Survival.time,fill =Overall.Stage)) + geom_boxplot() +facet_grid(.~deadstatus.event)
    fig <- plotly_build(p)
    fig %>% hide_legend()
    
  })
  
  output$viz6 <-renderPlotly({
    
    df <- read.csv(input$file1$datapath)
    df<- as.data.table(df)
    
    p <- ggplot(df, aes(as.factor(gender), Survival.time,fill = as.factor(gender))) + geom_boxplot() +facet_grid(.~deadstatus.event)+labs(x="gender")
    fig <- plotly_build(p)
    fig %>% hide_legend()
    
  })
  
  output$viz7 <-renderPlotly({
    
    df <- read.csv(input$file1$datapath)
    df<- as.data.table(df)
    
    p <- ggplot(df[!is.na(Histology)], aes(Histology, Survival.time,fill = Histology)) + geom_boxplot() +facet_grid(.~deadstatus.event) + theme(axis.text.x=element_text(angle=-90, vjust=0.4,hjust=1))
    
    fig <- plotly_build(p)
    fig %>% hide_legend()
  })
  
  output$viz8 <-renderPlotly({
    
    df <- read.csv(input$file1$datapath)
    df<- as.data.table(df)
    
    p <- ggplot(df, aes(as.factor(Clinical.N.Stage), Survival.time,fill = as.factor(Clinical.N.Stage))) + geom_boxplot() +facet_grid(.~deadstatus.event)+labs(x="N Stage")
    fig <- plotly_build(p)
    fig %>% hide_legend()
    
  })
  
  cols <- reactive({
    unlist(lapply(as.list(input$cov), function(x){data <- get(x);names(data)}))
    
  })
  
  output$col<-renderUI({
    selectInput(
      inputId = "cov", 
      label = "Select covariate", 
      choices = colnames(df_imputed_age[,-c('PatientID','Survival.time','deadstatus.event')]), 
      selected = "gender",
      multiple = TRUE
    )  })
  
  output$summarycph <- renderPrint({
    formula_text <- paste0("Surv(Survival.time, as.numeric(deadstatus.event))~", reformulate(paste(input$cov,sep='+')))
    
    data_df = df_imputed_age
    cph_3 <- coxph(as.formula(formula_text[2]) , data = data_df,x=TRUE)
    cph_3
  }
  )
  
  output$hz1 <- renderPlot({ 
    formula_text <- paste0("Surv(Survival.time, as.numeric(deadstatus.event))~", reformulate(paste(input$cov,sep='+')))
    
    data_df = df_imputed_age
    cph_3 <- coxph(as.formula(formula_text[2]) , data = data_df,x=TRUE)
    
    ggforest(cph_3,fontsize = 0.9)})
  
  output$p2 <- renderPlot({ 
    
    
    train_df <- train[,-c('PatientID')]
    #model <- flexsurvreg(Surv(Survival.time, as.numeric(deadstatus.event) ) ~gender, dist='lognormal',data = train_df)
    
    formula_text <- paste0("Surv(Survival.time, as.numeric(deadstatus.event))~", as.factor(input$variable))
    
    para <- flexsurvreg(as.formula(formula_text) , data = train_df, dist ='lognormal')
    ggflexsurvplot(para)
    
    
  }
  )
  
  Data = reactive({
    if (input$goButton > 0) {
      df_test <- data.frame("age"=input$A,"clinical.T.Stage"=input$T,"Clinical.N.Stage"=input$N,"Clinical.M.Stage"=input$M,"Overall.Stage"=input$O, "Histology" =input$H,"gender"=input$G)
      return(list(df_test=df_test))
    }
  })
  
  output$summarypara <- renderPrint({
    survreg1 <-survreg(Surv(Survival.time, as.numeric(deadstatus.event) ) ~. ,data= train[,-c('PatientID','age_bucket')], dist = "lognormal",x=TRUE,y=TRUE)
    #pred1 <- predict(survreg1, newdata=test[,-c('PatientID')],type='quantile',p = c(0.25,0.50,0.75))
    
    summary(survreg1)
    
  })
  
  output$table<-renderTable({
    survreg1 <-survreg(Surv(Survival.time, as.numeric(deadstatus.event) ) ~. ,data= train[,-c('PatientID','age_bucket')], dist = "lognormal",x=TRUE,y=TRUE)
    pred1 <- predict(survreg1, newdata=as.data.frame(Data()$df),type='quantile',p = c(0.25,0.50,0.75))
    data_op <- data.table("25th percentile"=pred1[1] , "50th percentile"=pred1[2],"75th percentile"=pred1[3]  )
    #colnames(data_op) <- c("25th percentile", "50th percentile", "75th percentile")
    
    #print(as.data.frame(Data()$df_test))
  })
  #summary(survreg1)
  # pred1 <- predict(survreg1, newdata=test[,-c('PatientID')],type='quantile',p = c(0.25,0.50,0.75))
  # data.frame('ID'= test$PatientID,
  #        'Status'=test$deadstatus.event,
  #        'age' = test$age_bucket,
  #        'gender' = test$gender,
  #        'Survival' = test$Survival.time,
  #        'Predictions_lognormal_25' = pred1[,1],
  #         'Predictions_lognormal_50' = pred1[,2],
  #         'Predictions_lognormal_75' = pred1[,3])
  
  
  
}
# Start shiny web-server
shinyApp(ui, server)