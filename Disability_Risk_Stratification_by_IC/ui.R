library(shiny)
library(shinydashboard)
library(shinydashboardPlus)
library(shinyWidgets)
library(dplyr)
library(plotly)
library(shinyjs)

#### Header setting ####
header <- dashboardHeader(
  title = "Disability risk evaluation by IC",
  titleWidth = "22%" # width in percentage
)

#### Sidebar setting ####
sidebar <- dashboardSidebar(
  width = "22%",
  collapsed = FALSE,
  conditionalPanel(
    condition = "input.language == 'en'",
    sidebarMenu(
      id = "sidebar",
      # First tab: CHARLS cohort
      menuItem("CHARLS", tabName="charls", icon=icon("file-contract")),
      # Second tab: HRS cohort
      menuItem("HRS", tabName="hrs", icon=icon("file-contract")),
      # Third tab: ELSA cohort
      menuItem("ELSA", tabName="elsa", icon=icon("file-contract")),
      # # Fourth tab: HMAS cohort
      # menuItem("HMAS", tabName="hmas", icon=icon("file-contract")),
      # Fifth tab: About us
      menuItem("About", tabName="about", icon=icon("book-reader"))
    )
  ),
  conditionalPanel(
    condition = "input.language == 'cn'",
    sidebarMenu(
      id = "sidebar",
      # First tab: CHARLS cohort
      menuItem("CHARLS", tabName="charls", icon=icon("file-contract")),
      # Second tab: HRS cohort
      menuItem("HRS", tabName="hrs", icon=icon("file-contract")),
      # Third tab: ELSA cohort
      menuItem("ELSA", tabName="elsa", icon=icon("file-contract")),
      # # Fourth tab: HMAS cohort
      # menuItem("HMAS", tabName="hmas", icon=icon("file-contract")),
      # Fifth tab: About us
      menuItem("网站说明", tabName="about", icon=icon("book-reader"))
    )
  )
)

#### Body setting ####
body <- dashboardBody(
  ##### Load custom CSS file #####
  tags$head(
    tags$link(rel = "stylesheet", type = "text/css", href = "custom.css")
  ),
  
  ##### Load custom JS file #####
  useShinyjs(),
  
  ##### Main dashboard of Table #####
  tabItems(
    ###### Tab:CHARLS ######
    tabItem(
      tabName = "charls",

      ####### Quick Evaluation #######
      shinydashboardPlus::box(
        title = uiOutput("title_quick_charls"),
        status = "primary",
        width = NULL,
        solidHeader = TRUE,
        collapsible = TRUE,
        collapsed = TRUE,
        fluidRow(
          column(
            width = 12,
            htmlOutput("info_quick_charls")
          )
        ),
        fluidRow(
          column(
            width=3,
            numericInput(
              inputId = "loc_quick_charls",
              label = "Input SPPB score (0-12):",
              value = NULL,
              min = 0,
              max = 12
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "psy_quick_charls",
              label = "Input CES-D-10 score (0-30):",
              value = NULL,
              min = 0,
              max = 30
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "cog_quick_charls",
              label = "Input modified TICS score (0-31):",
              value = NULL,
              min = 0,
              max = 31
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "vit_quick_charls",
              label = "Input grip strength (kg):",
              value = NULL,
              min = 0
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "sight_dist_quick_charls",
              label = "How is your eyesight at a distance:",
              choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
              selected = 2
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "sight_close_quick_charls",
              label = "How is your eyesight up close:",
              choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
              selected = 2
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "hear_quick_charls",
              label = "How is your hearing:",
              choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
              selected = 2
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "age_quick_charls",
              label = "Select age category:",
              choices = c("60-69","70-79","80+"),
              selected = "60-69"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "gender_quick_charls",
              label = "Select gender:",
              choices = c("Male", "Female"),
              selected = "Male"
            )
          ),
          column(
            width=3,
            fluidRow(
              column(
                width=12,
                htmlOutput("evalInfo_quick_charls")
              ),
              column(
                width=12,
                style = "margin-top: -1.5%;",
                actionButton(
                  inputId = "run_quick_charls",
                  label = "Evaluate"
                )
              )
            )
          )
        ),
        fluidRow(
          column(
            width = 12,
            plotOutput("plot_quick_charls", height="300px")
          )
        ),
        fluidRow(
          column(
            width = 12,
            htmlOutput("riskText_quick_charls")
          )
        )
      ),
      ####### Precise Evaluation #######
      shinydashboardPlus::box(
        title = uiOutput("title_precise_charls"),
        status = "primary",
        width = NULL,
        solidHeader = TRUE,
        collapsible = TRUE,
        collapsed = TRUE,
        fluidRow(
          column(
            width = 12,
            htmlOutput("info_precise_charls")
          )
        ),
        fluidRow(
          column(
            width=3,
            numericInput(
              inputId = "loc_precise_charls",
              label = "Input SPPB score (0-12):",
              value = NULL,
              min = 0,
              max = 12
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "psy_precise_charls",
              label = "Input CES-D-10 score (0-30):",
              value = NULL,
              min = 0,
              max = 30
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "cog_precise_charls",
              label = "Input modified TICS score (0-31):",
              value = NULL,
              min = 0,
              max = 31
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "vit_precise_charls",
              label = "Input grip strength (kg):",
              value = NULL,
              min = 0,
              max = 31
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "sight_dist_precise_charls",
              label = "How is your eyesight at a distance:",
              choices = c("Poor", "Fair", "Good", "Very Good", "Excellent"),
              selected = "Good"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "sight_close_precise_charls",
              label = "How is your eyesight up close:",
              choices = c("Poor", "Fair", "Good", "Very Good", "Excellent"),
              selected = "Good"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "hear_precise_charls",
              label = "How is your hearing:",
              choices = c("Poor", "Fair", "Good", "Very Good", "Excellent"),
              selected = "Good"
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "age_precise_charls",
              label = "Select age category:",
              choices = c("60-69","70-79","80+"),
              selected = "60-69"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "gender_precise_charls",
              label = "Select gender:",
              choices = c("Male", "Female"),
              selected = "Male"
            )
          ),
          column(
            width=3,
            pickerInput(
              inputId = "disease_precise_charls",
              label = "Diagnosed chronic diseases:",
              choices = c(
                "Arthritis","Cancer","Chronic lung disease","Diabetes",
                "Emotional and mental problems","Heart disease","Hypertension","Stroke"
              ),
              options = pickerOptions(
                "actionsBox" = TRUE,
                "title" = "Leave blank if none is diagnosed"
              ),
              multiple = TRUE
            )
          ),
          column(
            width=3,
            fluidRow(
              column(
                width=12,
                htmlOutput("evalInfo_precise_charls")
              ),
              column(
                width=12,
                style = "margin-top: -1.5%;", 
                actionButton(
                  inputId = "run_precise_charls",
                  label = "Evaluate"
                )
              )
            )
          )
        ),
        fluidRow(
          column(
            width = 3,
            div(
              class="inline-numeric-input",
              numericInput(
                inputId = "predTime_charls", 
                label = "Within", 
                value = 12, 
                min = 1
              )
            )
          ),
          column(
            width = 6,
            div(
              style="display: inline-block;vertical-align:top; width: 600px;position: relative;top: 6px;",
              htmlOutput("predTime_precise_charls")
            )
          )
        ),
        fluidRow(
          column(
            width = 6,
            sliderInput(
              inputId = "selectProb_precise_charls",
              label = "Select disability probability range for plotting",
              min = 0,
              max = 1,
              step = 0.1,
              value = c(0,1)
            )
          )
        ),
        fluidRow(
          column(
            width = 12,
            plotlyOutput("plot_precise_charls", height="400px")
          )
        )
      )
    ), # End of Tab:CHARLS
    
    ###### Tab:HRS ######
    tabItem(
      tabName = "hrs",
      
      ####### Quick Evaluation #######
      shinydashboardPlus::box(
        title = uiOutput("title_quick_hrs"),
        status = "primary",
        width = NULL,
        solidHeader = TRUE,
        collapsible = TRUE,
        collapsed = TRUE,
        fluidRow(
          column(
            width = 12,
            htmlOutput("info_quick_hrs")
          )
        ),
        fluidRow(
          column(
            width=3,
            numericInput(
              inputId = "loc_quick_hrs",
              label = "Input SPPB (walk & balance) score (0-8):",
              value = NULL,
              min = 0,
              max = 8
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "psy_quick_hrs",
              label = "Input psychology score (0-8):",
              value = NULL,
              min = 0,
              max = 8
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "cog_quick_hrs",
              label = "Input TICS score (0-35):",
              value = NULL,
              min = 0,
              max = 35
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "vit_quick_hrs",
              label = "Input grip strength (kg):",
              value = NULL,
              min = 0
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "sight_dist_quick_hrs",
              label = "How is your eyesight at a distance:",
              choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
              selected = 2
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "sight_close_quick_hrs",
              label = "How is your eyesight up close:",
              choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
              selected = 2
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "hear_quick_hrs",
              label = "How is your hearing:",
              choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
              selected = 2
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "age_quick_hrs",
              label = "Select age category:",
              choices = c("65-69","70-79","80+"),
              selected = "65-69"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "gender_quick_hrs",
              label = "Select gender:",
              choices = c("Male", "Female"),
              selected = "Male"
            )
          ),
          column(
            width=3,
            fluidRow(
              column(
                width=12,
                htmlOutput("evalInfo_quick_hrs")
              ),
              column(
                width=12,
                style = "margin-top: -1.5%;", 
                actionButton(
                  inputId = "run_quick_hrs",
                  label = "Evaluate"
                )
              )
            )
          )
        ),
        fluidRow(
          column(
            width = 12,
            plotOutput("plot_quick_hrs", height="300px")
          )
        ),
        fluidRow(
          column(
            width = 12,
            htmlOutput("riskText_quick_hrs")
          )
        )
      ),
      ####### Precise Evaluation #######
      shinydashboardPlus::box(
        title = uiOutput("title_precise_hrs"),
        status = "primary",
        width = NULL,
        solidHeader = TRUE,
        collapsible = TRUE,
        collapsed = TRUE,
        fluidRow(
          column(
            width = 12,
            htmlOutput("info_precise_hrs")
          )
        ),
        fluidRow(
          column(
            width=3,
            numericInput(
              inputId = "loc_precise_hrs",
              label = "Input SPPB (walk & balance) score (0-8):",
              value = NULL,
              min = 0,
              max = 8
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "psy_precise_hrs",
              label = "Input psychology score (0-8):",
              value = NULL,
              min = 0,
              max = 8
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "cog_precise_hrs",
              label = "Input TICS score (0-35):",
              value = NULL,
              min = 0,
              max = 35
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "vit_precise_hrs",
              label = "Input grip strength (kg):",
              value = NULL,
              min = 0
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "sight_dist_precise_hrs",
              label = "How is your eyesight at a distance:",
              choices = c("Poor", "Fair", "Good", "Very Good", "Excellent"),
              selected = "Good"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "sight_close_precise_hrs",
              label = "How is your eyesight up close:",
              choices = c("Poor", "Fair", "Good", "Very Good", "Excellent"),
              selected = "Good"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "hear_precise_hrs",
              label = "How is your hearing:",
              choices = c("Poor", "Fair", "Good", "Very Good", "Excellent"),
              selected = "Good"
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "age_precise_hrs",
              label = "Select age category:",
              choices = c("65-69","70-79","80+"),
              selected = "65-69"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "gender_precise_hrs",
              label = "Select gender:",
              choices = c("Male", "Female"),
              selected = "Male"
            )
          ),
          column(
            width=3,
            pickerInput(
              inputId = "disease_precise_hrs",
              label = "Diagnosed chronic diseases:",
              choices = c(
                "Arthritis","Cancer","Chronic lung disease","Diabetes",
                "Emotional and mental problems","Heart disease","Hypertension","Stroke"
              ),
              options = pickerOptions(
                "actionsBox" = TRUE,
                "title" = "Leave blank if none is diagnosed"
              ),
              multiple = TRUE
            )
          ),
          column(
            width=3,
            fluidRow(
              column(
                width=12,
                htmlOutput("evalInfo_precise_hrs")
              ),
              column(
                width=12,
                style = "margin-top: -1.5%;", 
                actionButton(
                  inputId = "run_precise_hrs",
                  label = "Evaluate"
                )
              )
            )
          )
        ),
        fluidRow(
          column(
            width = 3,
            div(
              class="inline-numeric-input",
              numericInput(
                inputId = "predTime_hrs", 
                label = "Within", 
                value = 12, 
                min = 1
              )
            )
          ),
          column(
            width = 6,
            div(
              style="display: inline-block;vertical-align:top; width: 600px;position: relative;top: 6px;",
              htmlOutput("predTime_precise_hrs")
            )
          )
        ),
        fluidRow(
          column(
            width = 6,
            sliderInput(
              inputId = "selectProb_precise_hrs",
              label = "Select disability probability range for plotting",
              min = 0,
              max = 1,
              step = 0.1,
              value = c(0,1)
            )
          )
        ),
        fluidRow(
          column(
            width = 12,
            plotlyOutput("plot_precise_hrs", height="400px")
          )
        )
      )
    ), # End of Tab:HRS
    
    ###### Tab:ELSA ######
    tabItem(
      tabName = "elsa",
      
      ####### Quick Evaluation #######
      shinydashboardPlus::box(
        title = uiOutput("title_quick_elsa"),
        status = "primary",
        width = NULL,
        solidHeader = TRUE,
        collapsible = TRUE,
        collapsed = TRUE,
        fluidRow(
          column(
            width = 12,
            htmlOutput("info_quick_elsa")
          )
        ),
        fluidRow(
          column(
            width=3,
            numericInput(
              inputId = "loc_quick_elsa",
              label = "Input SPPB score (0-12):",
              value = NULL,
              min = 0,
              max = 12
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "psy_quick_elsa",
              label = "Input psychology score (0-8):",
              value = NULL,
              min = 0,
              max = 8
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "cog_quick_elsa",
              label = "Input cognition score (0-24):",
              value = NULL,
              min = 0,
              max = 24
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "vit_quick_elsa",
              label = "Input grip strength (kg):",
              value = NULL,
              min = 0
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "sight_dist_quick_elsa",
              label = "How is your eyesight at a distance:",
              choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
              selected = 2
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "sight_close_quick_elsa",
              label = "How is your eyesight up close:",
              choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
              selected = 2
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "hear_quick_elsa",
              label = "How is your hearing:",
              choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
              selected = 2
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "age_quick_elsa",
              label = "Select age category:",
              choices = c("60-69","70-79","80+"),
              selected = "60-69"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "gender_quick_elsa",
              label = "Select gender:",
              choices = c("Male", "Female"),
              selected = "Male"
            )
          ),
          column(
            width=3,
            fluidRow(
              column(
                width=12,
                htmlOutput("evalInfo_quick_elsa")
              ),
              column(
                width=12,
                style = "margin-top: -1.5%;", 
                actionButton(
                  inputId = "run_quick_elsa",
                  label = "Evaluate"
                )
              )
            )
          )
        ),
        fluidRow(
          column(
            width = 12,
            plotOutput("plot_quick_elsa", height="300px")
          )
        ),
        fluidRow(
          column(
            width = 12,
            htmlOutput("riskText_quick_elsa")
          )
        )
      ),
      ####### Precise Evaluation #######
      shinydashboardPlus::box(
        title = uiOutput("title_precise_elsa"),
        status = "primary",
        width = NULL,
        solidHeader = TRUE,
        collapsible = TRUE,
        collapsed = TRUE,
        fluidRow(
          column(
            width = 12,
            htmlOutput("info_precise_elsa")
          )
        ),
        fluidRow(
          column(
            width=3,
            numericInput(
              inputId = "loc_precise_elsa",
              label = "Input SPPB score (0-12):",
              value = NULL,
              min = 0,
              max = 12
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "psy_precise_elsa",
              label = "Input psychology score (0-8):",
              value = NULL,
              min = 0,
              max = 8
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "cog_precise_elsa",
              label = "Input cognition score (0-24):",
              value = NULL,
              min = 0,
              max = 24
            )
          ),
          column(
            width=3,
            numericInput(
              inputId = "vit_precise_elsa",
              label = "Input grip strength (kg):",
              value = NULL,
              min = 0,
              max = 31
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "sight_dist_precise_elsa",
              label = "How is your eyesight at a distance:",
              choices = c("Poor", "Fair", "Good", "Very Good", "Excellent"),
              selected = "Good"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "sight_close_precise_elsa",
              label = "How is your eyesight up close:",
              choices = c("Poor", "Fair", "Good", "Very Good", "Excellent"),
              selected = "Good"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "hear_precise_elsa",
              label = "How is your hearing:",
              choices = c("Poor", "Fair", "Good", "Very Good", "Excellent"),
              selected = "Good"
            )
          )
        ),
        fluidRow(
          column(
            width=3,
            selectInput(
              inputId = "age_precise_elsa",
              label = "Select age category:",
              choices = c("60-69","70-79","80+"),
              selected = "60-69"
            )
          ),
          column(
            width=3,
            selectInput(
              inputId = "gender_precise_elsa",
              label = "Select gender:",
              choices = c("Male", "Female"),
              selected = "Male"
            )
          ),
          column(
            width=3,
            pickerInput(
              inputId = "disease_precise_elsa",
              label = "Diagnosed chronic diseases:",
              choices = c(
                "Arthritis","Cancer","Chronic lung disease","Diabetes",
                "Emotional and mental problems","Heart disease","Hypertension","Stroke"
              ),
              options = pickerOptions(
                "actionsBox" = TRUE,
                "title" = "Leave blank if none is diagnosed"
              ),
              multiple = TRUE
            )
          ),
          column(
            width=3,
            fluidRow(
              column(
                width=12,
                htmlOutput("evalInfo_precise_elsa")
              ),
              column(
                width=12,
                style = "margin-top: -1.5%;", 
                actionButton(
                  inputId = "run_precise_elsa",
                  label = "Evaluate"
                )
              )
            )
          )
        ),
        fluidRow(
          column(
            width = 3,
            div(
              class="inline-numeric-input",
              numericInput(
                inputId = "predTime_elsa", 
                label = "Within", 
                value = 12, 
                min = 1
              )
            )
          ),
          column(
            width = 6,
            div(
              style="display: inline-block;vertical-align:top; width: 600px;position: relative;top: 6px;",
              htmlOutput("predTime_precise_elsa")
            )
          )
        ),
        fluidRow(
          column(
            width = 6,
            sliderInput(
              inputId = "selectProb_precise_elsa",
              label = "Select disability probability range for plotting",
              min = 0,
              max = 1,
              step = 0.1,
              value = c(0,1)
            )
          )
        ),
        fluidRow(
          column(
            width = 12,
            plotlyOutput("plot_precise_elsa", height="400px")
          )
        )
      )
    ), # End of Tab:ELSA
    
    ###### Tab:About us ######
    tabItem(
      tabName = "about",
      fluidRow(
        column(
          width = 12,
          HTML(
            "This is an online tool for disability risk evaluation based on intrinsic capacity (IC) among older adults, developed by Dr. Lingxiao HE and Dr. Praval KHANAL.<br><br>
            For any questions or suggestions, please contact Dr. Lingxiao HE at <a href='mailto:'>exerage@hotmail.com</a>."
          )
        )
      )
    ) # End of Tab:About us
    # The tool is based on our published study:<br>
    #   Li K, Xu L, Zhang Z, et al. Intrinsic capacity and risk of disability in older adults: A 5-year follow-up study in China. <i>Journal of Cachexia, Sarcopenia and Muscle</i>, 2024, 15(3): 715-725. <a href='https://doi.org/10.1002/jcsm.13006' target='_blank'>https://doi.org/10.1002/jcsm.13006</a><br><br>
    #   Please cite this paper if you use this tool in your work.<br><br>
  )
)

#### Controlbar setting ####
controlbar = dashboardControlbar(
  id = "controlbar",
  width = 320,
  collapsed = TRUE,
  overlay = FALSE,
  controlbarMenu(
    controlbarItem(
      title = NULL,
      selectInput(
        inputId = "language", label = "Language/语言:",
        choices = c("English"="en", "中文"="cn"),
        selected = "中文"
      )
    )
  )
)

#### UI summary ####
ui <- dashboardPage(
  header,
  sidebar,
  body,
  controlbar,
  title = "Disability risk evaluation by IC" # Title appears in the browser tab
)