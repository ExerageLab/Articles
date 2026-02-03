library(flexsurv)
library(plotly)
library(shinyjs)
library(dplyr)

#### Load models ####
##### Load charls model #####
model_charls <- readRDS("models/model_CHARLS.rds")
##### Load hrs model #####
model_hrs <- readRDS("models/model_HRS.rds")
##### Load elsa model #####
model_elsa <- readRDS("models/model_ELSA.rds")

#### Create disability-IC dataframe for charls ####
df_cutoff_charls_1 <- data.frame(
  start = c(71.01, 46.88, 22.75, 0),
  end = c(100, 71.01, 46.88, 22.75),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "60-69",
  gender = "Male"
)
df_cutoff_charls_2 <- data.frame(
  start = c(77.51, 53.38, 29.25, 0),
  end = c(100, 77.51, 53.38, 29.25),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "60-69",
  gender = "Female"
)
df_cutoff_charls_3 <- data.frame(
  start = c(58.83, 32.89, 6.96, 0),
  end = c(100, 58.83, 32.89, 6.96),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "70-79",
  gender = "Male"
)
df_cutoff_charls_4 <- data.frame(
  start = c(64.49, 38.56, 12.63, 0),
  end = c(100, 64.49, 38.56, 12.63),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "70-79",
  gender = "Female"
)
df_cutoff_charls_5 <- data.frame(
  start = c(37.68, 19.94, 2.21, 0),
  end = c(100, 37.68, 19.94, 2.21),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "80+",
  gender = "Male"
)
df_cutoff_charls_6 <- data.frame(
  start = c(42.14, 24.41, 6.67, 0),
  end = c(100, 42.14, 24.41, 6.67),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "80+",
  gender = "Female"
)
# Concatenate 1-6 df cutoffs
df_cutoff_charls <- rbind(
  df_cutoff_charls_1,df_cutoff_charls_2,
  df_cutoff_charls_3,df_cutoff_charls_4,
  df_cutoff_charls_5,df_cutoff_charls_6
)

#### Create disability-IC dataframe for hrs ####
df_cutoff_hrs_1 <- data.frame(
  start = c(91.29, 66.88, 42.46, 0),
  end = c(100, 91.29, 66.88, 42.46),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "65-69",
  gender = "Male"
)
df_cutoff_hrs_2 <- data.frame(
  start = c(97.75, 73.33, 48.91, 0),
  end = c(100, 97.75, 73.33, 48.91),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "65-69",
  gender = "Female"
)
df_cutoff_hrs_3 <- data.frame(
  start = c(78.64, 62.46, 46.29, 0),
  end = c(100, 78.64, 62.46, 46.29),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "70-79",
  gender = "Male"
)
df_cutoff_hrs_4 <- data.frame(
  start = c(71.56, 55.39, 39.22, 0),
  end = c(100, 71.56, 55.39, 39.22),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "70-79",
  gender = "Female"
)
df_cutoff_hrs_5 <- data.frame(
  start = c(68.73, 56.57, 44.41, 0),
  end = c(100, 68.73, 56.57, 44.41),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "80+",
  gender = "Male"
)
df_cutoff_hrs_6 <- data.frame(
  start = c(64.56, 52.39, 40.23, 0),
  end = c(100, 64.56, 52.39, 40.23),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "80+",
  gender = "Female"
)
# Concatenate 1-6 df cutoffs
df_cutoff_hrs <- rbind(
  df_cutoff_hrs_1,df_cutoff_hrs_2,
  df_cutoff_hrs_3,df_cutoff_hrs_4,
  df_cutoff_hrs_5,df_cutoff_hrs_6
)

#### Create disability-IC dataframe for elsa ####
df_cutoff_elsa_1 <- data.frame(
  start = c(56.20, 13.13, 0, 0),
  end = c(100, 56.20, 13.13, 0),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "60-69",
  gender = "Male"
)
df_cutoff_elsa_2 <- data.frame(
  start = c(40.52, 0, 0, 0),
  end = c(100, 40.52, 0, 0),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "60-69",
  gender = "Female"
)
df_cutoff_elsa_3 <- data.frame(
  start = c(53.53, 28.89, 4.25, 0),
  end = c(100, 53.53, 28.89, 4.25),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "70-79",
  gender = "Male"
)
df_cutoff_elsa_4 <- data.frame(
  start = c(44.14, 19.50, 0, 0),
  end = c(100, 44.14, 19.50, 0),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "70-79",
  gender = "Female"
)
df_cutoff_elsa_5 <- data.frame(
  start = c(39.08, 21.76, 4.44, 0),
  end = c(100, 39.08, 21.76, 4.44),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "80+",
  gender = "Male"
)
df_cutoff_elsa_6 <- data.frame(
  start = c(33.57, 16.25, 0, 0),
  end = c(100, 33.57, 16.25, 0),
  color = c("#4CAF50", "#FFEB3B", "#FF9800", "#F44336"),
  age = "80+",
  gender = "Female"
)
# Concatenate 1-6 df cutoffs
df_cutoff_elsa <- rbind(
  df_cutoff_elsa_1,df_cutoff_elsa_2,
  df_cutoff_elsa_3,df_cutoff_elsa_4,
  df_cutoff_elsa_5,df_cutoff_elsa_6
)

#### Functions ####
##### IC calculation function based on CHARLS cohort #####
# Create a value map for numeric casting as SelectInput always returns character type
calculate_ic_charls <- function(loc, psy, cog, vit, sight_dist, sight_close, hear, gender){
  loc_score <- (loc-0)/12*100
  psy_score <- (30-psy)/30*100
  cog_score <- (cog-0)/31*100
  if(gender=="Male"){
    vit_score <- (vit-5)/68*100
  } else {vit_score <- (vit-0)/63*100}
  # SelectInput returns character type, need to convert to numeric using as.numeric()
  sen_score <- (as.numeric(sight_dist)+as.numeric(sight_close)+as.numeric(hear)-0)/12*100
  ic_score <- (loc_score+psy_score+cog_score+vit_score+sen_score)/5
  return(ic_score)
}
##### IC calculation function based on HRS cohort #####
# Create a value map for numeric casting as SelectInput always returns character type
calculate_ic_hrs <- function(loc, psy, cog, vit, sight_dist, sight_close, hear, gender){
  loc_score <- (loc-0)/8*100
  psy_score <- (8-psy)/8*100
  cog_score <- (cog-0)/35*100
  if(gender=="Male"){
    vit_score <- (vit-0.5)/98.5*100
  } else {vit_score <- (vit-0)/100*100}
  # SelectInput returns character type, need to convert to numeric using as.numeric()
  sen_score <- (as.numeric(sight_dist)+as.numeric(sight_close)+as.numeric(hear)-0)/12*100
  ic_score <- (loc_score+psy_score+cog_score+vit_score+sen_score)/5
  return(ic_score)
}
##### IC calculation function based on ELSA cohort #####
# Create a value map for numeric casting as SelectInput always returns character type
calculate_ic_elsa <- function(loc, psy, cog, vit, sight_dist, sight_close, hear, gender){
  loc_score <- (loc-0)/12*100
  psy_score <- (8-psy)/8*100
  cog_score <- (cog-0)/24*100
  if(gender=="Male"){
    vit_score <- (vit-0)/69*100
  } else {vit_score <- (vit-0)/50*100}
  # SelectInput returns character type, need to convert to numeric using as.numeric()
  sen_score <- (as.numeric(sight_dist)+as.numeric(sight_close)+as.numeric(hear)-0)/12*100
  ic_score <- (loc_score+psy_score+cog_score+vit_score+sen_score)/5
  return(ic_score)
}

##### Current IC risk #####
plot_risk <- function(language, df_cutoff, age_info, gender_info, current_ic, dis_prob){
  # Define language info
  lang_info <- if (language == "en") {
    list(
      plot_title = "IC-based Disability Risk Stratification",
      x_label = "IC Value",
      legend_title = "Disability Risk Level",
      current_label = sprintf("Your IC value is: %.1f; Disability probability is: %.1f%%", current_ic, dis_prob*100),
      levels = c("Low", "Medium", "High", "Very High")
    )
  } else if (language == "cn") {
    list(
      plot_title = "基于IC的残疾风险分级",
      x_label = "IC值",
      legend_title = "残疾风险等级",
      current_label = sprintf("您的IC值为: %.1f; 残疾概率为: %.1f%%", current_ic, dis_prob*100),
      levels = c("低", "中", "高", "极高")
    )
  }
  # Add levels to df
  df <- df_cutoff %>% 
    filter(age==age_info, gender==gender_info) %>% 
    mutate(level = factor(lang_info$levels, levels = lang_info$levels))
  # Create the plot
  p <- ggplot() +
    # Add risk range
    geom_rect(
      data = df,
      aes(xmin = start, xmax = end, ymin = 0, ymax = 0.3, fill = level),
      color = "white", linewidth = 0.5
    ) +
    # Add current IC marker
    geom_point(
      aes(x = current_ic, y = 0.3),
      shape = 25, size = 5, fill = "#045a8d", color = "white"
    ) +
    # Add current IC label
    annotate(
      "text", x = current_ic, y = 0.35,
      label = lang_info$current_label, 
      color = "#045a8d", size = 4.5, fontface = "bold"
    ) +
    # Fill risk range
    scale_fill_manual(
      name = lang_info$legend_title,
      values = setNames(df$color, df$level),
      drop = FALSE
    ) +
    scale_x_continuous(
      limits = c(0, 102),
      expand = c(0, 0),
      breaks = seq(0, 100, 10)
    ) +
    scale_y_continuous(limits = c(0, 0.35)) +
    labs(x = lang_info$x_label, y = NULL, title = lang_info$plot_title) +
    theme_minimal(base_size = 14) +
    theme(
      axis.text.y = element_blank(),
      axis.ticks.y = element_blank(),
      axis.ticks.x = element_line(color = "black"),
      axis.text.x = element_text(size = 12, color = "black"),
      axis.title.x = element_text(size = 14, margin = margin(t = 10)),
      # Remove all grids
      panel.grid.major = element_blank(),
      panel.grid.minor = element_blank(),
      # Change title format
      plot.title = element_text(
        hjust = 0.5, 
        size = 16, 
        face = "bold",
        margin = margin(b = 15)
      ),
      # Change legend location
      legend.position = "top",
      legend.title = element_text(face = "bold", size = 13),
      legend.text = element_text(size = 12),
      # Change background color
      panel.background = element_rect(fill = "white", colour = NA),
      plot.background = element_rect(fill = "white", colour = NA)
    )
  return(p)
}

##### Risk text #####
text_risk <- function(language, df, age, gender){
  # The input df contains columns of "start","end", "color", "age" and "gender"
  df <- df %>% filter(age==age, gender==gender)
  if (language=="en"){
    text <- paste0(
      "<p><font color='grey'>Under age category: ", age, ", gender: ", gender, ", IC ranges for disability risk stratifications are:<br>",
      "Low (", df$start[1], "-", df$end[1], "), Median (", df$start[2], "-", df$end[2], 
      "), High (", df$start[3], "-", df$end[3], "), Very High (", df$start[4], "-", df$end[4], ").</font></p>"
    )
  } else if (language=="cn"){
    text <- paste0(
      "<p><font color='grey'>当年龄段为：", age, "，性别为：", switch(gender, Male="男性", Female="女性"), "时, 残疾风险分级对应IC范围为：<br>",
      "低（", df$start[1], "-", df$end[1], "），中（", df$start[2], "-", df$end[2], 
      "），高（", df$start[3], "-", df$end[3], "），极高（", df$start[4], "-", df$end[4], "）。</font></p>"
    )
  }
  return(text)
}

##### Disability Probability by Time #####
pred_time <- function(language, df, time, model_fit){
  req(time)
  pred_surv_prob <- predict(model_fit, newdata=df, type="survival", time=time)
  if (language == "en") {
    pred_text <- sprintf("months, the probability of being disabled is: %.1f%%.", (1-pred_surv_prob$.pred_survival)*100)
  } else if (language == "cn") {
    pred_text <- sprintf("个月内, 出现残疾的概率为：%.1f%%。", (1-pred_surv_prob$.pred_survival)*100)
  }
  return(paste0("<b>",pred_text,"</b>")) # Bold font format
}

##### Disability Probability Plot #####
plot_disability <- function(language, prob_range, df, model_fit){
  # Calculate time by probability range
  prob_df <- predict(
    model_fit, 
    newdata = df, 
    type = "quantile", 
    p = prob_range
  )
  # Create dataframe by results
  prob_df <- as.data.frame(prob_df[[1]])
  # Rename columns in prob_df
  prob_df <- prob_df %>% rename(
    time = .pred_quantile, # Predicted time
    cum_prob = .quantile # Probability of being disabled
  )
  # Plot for probability by time
  if (language=="en"){
    p <- plot_ly() %>%
      add_trace(
        data = prob_df,
        x = ~time,
        y = ~cum_prob,
        type = "scatter",
        mode = "lines",
        line = list(color = "orange", width = 2),
        text = ~sprintf("Probability: %.1f%%\nTime: %.1f Months", cum_prob*100, time),
        hoverinfo = "text"
      ) %>% 
      layout(
        title = "Probability of Disability Over Time",
        xaxis = list(title = "Time (months)"),
        yaxis = list(title = "Probability of Disability"),
        showlegend = FALSE
      )
  } else if (language=="cn"){
    p <- plot_ly() %>%
      add_trace(
        data = prob_df,
        x = ~time,
        y = ~cum_prob,
        type = "scatter",
        mode = "lines",
        line = list(color = "orange", width = 2),
        text = ~sprintf("残疾概率: %.1f%%\n时间: %.1f个月", cum_prob*100, time),
        hoverinfo = "text"
      ) %>% 
      layout(
        title = "残疾概率趋势图",
        xaxis = list(title = "时间（月）"),
        yaxis = list(title = "残疾概率"),
        showlegend = FALSE,
        margin = list(t = 50) # Add space between title and edge of plot
      )
  }
  return(p)
}

function(input, output, session) {
  
  # Determine current language
  language <- reactive({input$language})
  
  #### Tab:CHARLS ####
  ##### Quick Evaluation #####
  ###### Layout ######
  # Update box title
  output$title_quick_charls <- renderUI({
    if(language()=="en"){"Quick Evaluation"}
    else if(language()=="cn"){"快速评估"}
  })
  
  # Update introduction
  output$info_quick_charls <- renderText({
    if(language()=="en"){
      "<p>
       This is a quick evaluation tool based on older adults aged 60 and above from the <a href='https://charls.pku.edu.cn/en/' target='_blank'>CHARLS cohort</a>.<br>
       Please input information about the IC-related tests, age and gender.<br>
       The output will be the estimated disability risk under following conditions:<br>
       &ensp;&ensp;&ensp;&ensp;A median number of chronic diseases of 1 and a median number of follow-up months of 84 for age 60-69;<br>
       &ensp;&ensp;&ensp;&ensp;A median number of chronic diseases of 1 and a median number of follow-up months of 49 for age 70-79;<br>
       &ensp;&ensp;&ensp;&ensp;A median number of chronic diseases of 1 and a median number of follow-up months of 27 for age 80+.
      </p>"
    } else if(language()=="cn"){
      "<p>
       这是基于<a href='https://charls.pku.edu.cn/' target='_blank'>CHARLS队列</a>60岁及以上人群数据分析结果开发的快速评估工具。<br>
       请输入IC相关项目评分、年龄和性别相关信息。<br>
       输出结果为下列信息下的残疾风险评估：<br>
       &ensp;&ensp;&ensp;&ensp;对于60-69岁老年人，设定慢性疾病中位数为1，随访月数中位数为84；<br>
       &ensp;&ensp;&ensp;&ensp;对于70-79岁老年人，设定慢性疾病中位数为1，随访月数中位数为49；<br>
       &ensp;&ensp;&ensp;&ensp;对于80+岁老年人，设定慢性疾病中位数为1，随访月数中位数为27。
      </p>"
    }
  })
  
  # Update inputs
  observeEvent(
    input$language,
    {
      if(input$language=="en"){
        updateNumericInput(session, "loc_quick_charls", label="Input SPPB score (0-12):")
        updateNumericInput(session, "psy_quick_charls", label="Input CES-D-10 score (0-30):")
        updateNumericInput(session, "cog_quick_charls", label="Input modified TICS score (0-31):")
        updateNumericInput(session, "vit_quick_charls", label="Input grip strength (kg):")
        updateNumericInput(session, "age_quick_charls", label="Select age category:")
        updateSelectInput(
          session, 
          "sight_dist_quick_charls",
          label = "How is your eyesight at a distance:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_quick_charls",
          label = "How is your eyesight up close:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_quick_charls",
          label = "How is your hearing:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_quick_charls",
          label = "Select gender:",
          choices = c("Male", "Female"),
          selected = "Male"
        )
        updateActionButton(session, "run_quick_charls", label="Evaluate")
      } else if(input$language=="cn"){
        updateNumericInput(session, "loc_quick_charls", label="输入SPPB得分(0-12)：")
        updateNumericInput(session, "psy_quick_charls", label="输入CES-D-10得分(0-30)：")
        updateNumericInput(session, "cog_quick_charls", label="输入改良版TICS得分(0-31)：")
        updateNumericInput(session, "vit_quick_charls", label="输入握力(kg)：")
        updateNumericInput(session, "age_quick_charls", label="选择年龄段：")
        updateSelectInput(
          session, 
          "sight_dist_quick_charls",
          label = "您看远处的视力如何：",
          choices = list("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_quick_charls",
          label = "您看近处的视力如何：",
          choices = list("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_quick_charls",
          label = "您的听力如何：",
          choices = list("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_quick_charls",
          label = "选择性别：",
          choices = c("男"="Male", "女"="Female"),
          selected = "Male"
        )
        updateActionButton(session, "run_quick_charls", label="开始评估")
      }
    }
  )
  
  # Update evaluation info
  output$evalInfo_quick_charls <- renderText({
    if(language()=="en"){"<p><b>Click to evaluate:</b></p>"} 
    else if(language()=="cn"){"<p><b>点击开始评估：</b></p>"}
  })

  ###### Process ######
  # Click button and create dataframe for quick evaluation in CHARLS
  surv_data_quick_charls <- eventReactive(
    input$run_quick_charls,
    {
      req(
        input$loc_quick_charls, input$psy_quick_charls, input$cog_quick_charls,
        input$vit_quick_charls, input$sight_dist_quick_charls, input$sight_close_quick_charls,
        input$hear_quick_charls, input$gender_quick_charls
      )
      
      # check input loc_quick_charls should be within 0-12, otherwise raise an error
      validate(
        need(
          input$loc_quick_charls >= 0 & input$loc_quick_charls <= 12,
          if (language() == "en") {
            "SPPB Score should be between 0 and 12."
          } else {
            "SPPB得分应在0到12之间。"
          }
        )
      )
      
      # check input psy_quick_charls should be within 0-30, otherwise raise an error
      validate(
        need(
          input$psy_quick_charls >= 0 & input$psy_quick_charls <= 30,
          if (language() == "en") {
            "CES-D-10 Score should be between 0 and 30."
          } else {
            "CES-D-10得分应在0到30之间。"
          }
        )
      )
      
      # check input cog_quick_charls should be within 0-31, otherwise raise an error
      validate(
        need(
          input$cog_quick_charls >= 0 & input$cog_quick_charls <= 31,
          if (language() == "en") {
            "Cognition Score should be between 0 and 31."
          } else {
            "认知得分应在0到31之间。"
          }
        )
      )
      
      ic_score_charls <- calculate_ic_charls(
        input$loc_quick_charls, input$psy_quick_charls, input$cog_quick_charls,
        input$vit_quick_charls, input$sight_dist_quick_charls, input$sight_close_quick_charls,
        input$hear_quick_charls, input$gender_quick_charls
      )
      # Create dataframe
      df_init <- data.frame(
        IC = ic_score_charls,
        age_cat = input$age_quick_charls,
        sex_cat = input$gender_quick_charls
      )
      df_init <- df_init %>% 
        mutate(
          NCD = 1,
          time = case_when(
            age_cat=="60-69" ~ 84,
            age_cat=="70-79" ~ 49,
            age_cat=="80+" ~ 27
          )
        )
      return(df_init)
    }
  )
  
  # Set current IC
  ic_quick_charls <- eventReactive(
    input$run_quick_charls,
    {
      req(
        input$loc_quick_charls, input$psy_quick_charls, input$cog_quick_charls,
        input$vit_quick_charls, input$sight_dist_quick_charls, input$sight_close_quick_charls,
        input$hear_quick_charls, input$gender_quick_charls
      )
      ic_score_charls <- calculate_ic_charls(
        input$loc_quick_charls, input$psy_quick_charls, input$cog_quick_charls,
        input$vit_quick_charls, input$sight_dist_quick_charls, input$sight_close_quick_charls,
        input$hear_quick_charls, input$gender_quick_charls
      )
      return(ic_score_charls)
    }
  )
  
  # Set the model for quick evaluation
  model_use_quick_charls <- eventReactive(
    input$run_quick_charls,
    {
      req(input$age_quick_charls)
      model_charls[[input$age_quick_charls]]$LogNormal
    }
  )
  
  # Calculate disability probability
  dis_prob_quick_charls <- eventReactive(
    input$run_quick_charls,
    {
      req(surv_data_quick_charls(), model_use_quick_charls())
      pred_surv_prob <- predict(
        model_use_quick_charls(), 
        newdata = surv_data_quick_charls(), 
        type = "survival", 
        time = surv_data_quick_charls()$time
      )
      return((1 - pred_surv_prob$.pred_survival))
    }
  )
  
  # Run plot for quick evaluation
  run_plot_quick_charls <- eventReactive(
    input$run_quick_charls,
    {
      plot_risk(
        language = language(),
        df_cutoff = df_cutoff_charls,
        age_info = input$age_quick_charls,
        gender_info = input$gender_quick_charls,
        current_ic = ic_quick_charls(),
        dis_prob = dis_prob_quick_charls()
      )
    }
  )
  output$plot_quick_charls <- renderPlot({run_plot_quick_charls()})
  
  # Run text for quick evaluation
  run_riskText_quick_charls <- eventReactive(
    input$run_quick_charls,
    {
      text_risk(
        language = language(),
        df = df_cutoff_charls %>% filter(age==input$age_quick_charls, gender==input$gender_quick_charls),
        age = input$age_quick_charls,
        gender = input$gender_quick_charls
      )
    }
  )
  output$riskText_quick_charls <- renderText({run_riskText_quick_charls()})

  ##### Precise Evaluation #####
  ###### Layout ######
  # Update box title
  output$title_precise_charls <- renderUI({
    if(language()=="en"){"Precise Evaluation"}
    else if(language()=="cn"){"详细评估"}
  })
  
  # Update introduction
  output$info_precise_charls <- renderText({
    if(language()=="en"){
      "<p>
       This is a precise evaluation tool based on older adults aged 60 and above from the <a href='https://charls.pku.edu.cn/en/' onclick='event.preventDefault(); window.open(this.href, \"_blank\");'>CHARLS cohort</a>.<br>
       Please input information about the IC-related tests, age, gender and diagnosed chronic diseases.<br>
       The output will be the estimated disability risk under current information.
      </p>"
    } else if(language()=="cn"){
      "<p>
       这是基于<a href='https://charls.pku.edu.cn/' onclick='event.preventDefault(); window.open(this.href, \"_blank\");'>CHARLS队列</a>60岁及以上人群数据分析结果开发的详细评估工具。<br>
       请输入IC相关项目评分、年龄、性别和已诊断的慢性疾病相关信息。<br>
       输出结果为当前信息下的残疾风险评估。
      </p>"
    }
  })
  
  # Update inputs
  observeEvent(
    input$language,
    {
      if(input$language=="en"){
        updateNumericInput(session, "loc_precise_charls", label="Input SPPB score (0-12):")
        updateNumericInput(session, "psy_precise_charls", label="Input CES-D-10 score (0-30):")
        updateNumericInput(session, "cog_precise_charls", label="Input modified TICS score (0-31):")
        updateNumericInput(session, "vit_precise_charls", label="Input grip strength (kg):")
        updateNumericInput(session, "age_precise_charls", label="Select age category:")
        updateSelectInput(
          session, 
          "sight_dist_precise_charls",
          label = "How is your eyesight at a distance:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_precise_charls",
          label = "How is your eyesight up close:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_precise_charls",
          label = "How is your hearing:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_precise_charls",
          label = "Select gender:",
          choices = c("Male", "Female"),
          selected = "Male"
        )
        updatePickerInput(
          session,
          "disease_precise_charls",
          label = "Diagnosed chronic diseases:",
          choices = c(
            "Arthritis","Cancer","Chronic lung disease","Diabetes",
            "Emotional and mental problems","Heart disease","Hypertension","Stroke"
          ),
          options = pickerOptions(
            "actionsBox" = TRUE,
            "title" = "Leave blank if none is diagnosed"
          )
        )
        updateActionButton(session, "run_precise_charls", label="Evaluate")
        updateNumericInput(session, "predTime_charls", label="Within")
        updateSliderInput(session, "selectProb_precise_charls", label="Select disability probability range for plotting")
      } else if(input$language=="cn"){
        updateNumericInput(session, "loc_precise_charls", label="输入SPPB得分(0-12)：")
        updateNumericInput(session, "psy_precise_charls", label="输入CES-D-10得分(0-30)：")
        updateNumericInput(session, "cog_precise_charls", label="输入改良版TICS得分(0-31)：")
        updateNumericInput(session, "vit_precise_charls", label="输入握力(kg)：")
        updateNumericInput(session, "age_precise_charls", label="选择年龄段：")
        updateSelectInput(
          session, 
          "sight_dist_precise_charls",
          label = "您看远处的视力如何：",
          choices = c("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_precise_charls",
          label = "您看近处的视力如何：",
          choices = c("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_precise_charls",
          label = "您的听力如何：",
          choices = c("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_precise_charls",
          label = "选择性别：",
          choices = c("男"="Male", "女"="Female"),
          selected = "Male"
        )
        updatePickerInput(
          session,
          "disease_precise_charls",
          label = "已确诊的慢性疾病：",
          choices = c(
            "关节炎","癌症","慢性肺部疾病","糖尿病",
            "情感及精神相关疾患","心脏病","高血压","中风"
          ),
          options = pickerOptions(
            "actionsBox" = TRUE, 
            "title" = "若无，则不用选择",
            "selectAllText" = "全部选择",
            "deselectAllText" = "全部清除"
          )
        )
        updateActionButton(session, "run_precise_charls", label="开始评估")
        updateNumericInput(session, "predTime_charls", label="在")
        updateSliderInput(session, "selectProb_precise_charls", label="设置所显示的残疾概率范围")
      }
    }
  )
  
  # Update evaluation info
  output$evalInfo_precise_charls <- renderText({
    if(language()=="en"){"<p><b>Click to evaluate:</b></p>"} 
    else if(language()=="cn"){"<p><b>点击开始评估：</b></p>"}
  })
  
  ###### Process ######
  # Show/hide predTime and selectRisk inputs
  shinyjs::hide(id="predTime_charls")
  shinyjs::hide(id="selectProb_precise_charls")
  observeEvent(input$run_precise_charls, {shinyjs::show(id="predTime_charls")})
  observeEvent(input$run_precise_charls, {shinyjs::show(id="selectProb_precise_charls")})

  # Click button and create dataframe for precise evaluation in CHARLS
  surv_data_precise_charls <- eventReactive(
    input$run_precise_charls,
    {
      req(
        input$loc_precise_charls, input$psy_precise_charls, input$cog_precise_charls,
        input$vit_precise_charls, input$sight_dist_precise_charls, input$sight_close_precise_charls,
        input$hear_precise_charls, input$gender_precise_charls
      )
      # check input loc_precise_charls should be within 0-12, otherwise raise an error
      validate(
        need(
          input$loc_precise_charls >= 0 & input$loc_precise_charls <= 12,
          if (language() == "en") {
            "SPPB Score should be between 0 and 12."
          } else {
            "SPPB得分应在0到12之间。"
          }
        )
      )
      
      # check input psy_precise_charls should be within 0-30, otherwise raise an error
      validate(
        need(
          input$psy_precise_charls >= 0 & input$psy_precise_charls <= 30,
          if (language() == "en") {
            "CES-D-10 Score should be between 0 and 30."
          } else {
            "CES-D-10得分应在0到30之间。"
          }
        )
      )
      
      # check input cog_precise_charls should be within 0-31, otherwise raise an error
      validate(
        need(
          input$cog_precise_charls >= 0 & input$cog_precise_charls <= 31,
          if (language() == "en") {
            "Cognition Score should be between 0 and 31."
          } else {
            "认知得分应在0到31之间。"
          }
        )
      )
      
      ic_score_charls <- calculate_ic_charls(
        input$loc_precise_charls, input$psy_precise_charls, input$cog_precise_charls,
        input$vit_precise_charls, input$sight_dist_precise_charls, input$sight_close_precise_charls,
        input$hear_precise_charls, input$gender_precise_charls
      )
      # Create dataframe
      data.frame(
        IC = ic_score_charls,
        age_cat = input$age_precise_charls,
        sex_cat = input$gender_precise_charls,
        NCD = length(input$disease_precise_charls)
      )
    }
  )
  
  # Set the model for precise evaluation
  model_use_precise_charls <- eventReactive(
    input$run_precise_charls,
    {
      req(input$age_precise_charls)
      model_charls[[input$age_precise_charls]]$LogNormal
    }
  )

  # Predition by time
  predTime_charls <- reactive({input$predTime_charls})
  output$predTime_precise_charls <- renderText({
    pred_time(
      language = language(),
      df = surv_data_precise_charls(),
      time = predTime_charls(),
      model_fit = model_use_precise_charls()
    )
  })

  # Prediction by probability
  prob_charls <- reactive({seq(input$selectProb_precise_charls[1], input$selectProb_precise_charls[2], by=0.01)})
  output$plot_precise_charls <- renderPlotly({
    plot_disability(
      language = language(),
      prob_range = prob_charls(),
      df = surv_data_precise_charls(),
      model_fit = model_use_precise_charls()
    )
  })
  
  #### Tab:HRS ####
  ##### Quick Evaluation #####
  ###### Layout ######
  # Update box title
  output$title_quick_hrs <- renderUI({
    if(language()=="en"){"Quick Evaluation"}
    else if(language()=="cn"){"快速评估"}
  })
  
  # Update introduction
  output$info_quick_hrs <- renderText({
    if(language()=="en"){
      "<p>
       This is a quick evaluation tool based on older adults aged 65 and above from the <a href='https://aspe.hhs.gov/health-retirement-study-hrs' target='_blank'>HRS cohort</a>.<br>
       Please input information about the IC-related tests, age and gender.<br>
       The output will be the estimated disability risk under following conditions:<br>
       &ensp;&ensp;&ensp;&ensp;A median number of chronic diseases of 2 and a median number of follow-up months of 120.5 for age 65-69;<br>
       &ensp;&ensp;&ensp;&ensp;A median number of chronic diseases of 2 and a median number of follow-up months of 94 for age 70-79;<br>
       &ensp;&ensp;&ensp;&ensp;A median number of chronic diseases of 2 and a median number of follow-up months of 55 for age 80+.
      </p>"
    } else if(language()=="cn"){
      "<p>
       这是基于<a href='https://aspe.hhs.gov/health-retirement-study-hrs' target='_blank'>HRS队列</a>65岁及以上人群数据分析结果开发的快速评估工具。<br>
       请输入IC相关项目评分、年龄和性别相关信息。<br>
       输出结果为下列信息下的残疾风险评估：<br>
       &ensp;&ensp;&ensp;&ensp;对于65-69岁老年人，设定慢性疾病中位数为2，随访月数中位数为120.5；<br>
       &ensp;&ensp;&ensp;&ensp;对于70-79岁老年人，设定慢性疾病中位数为2，随访月数中位数为94；<br>
       &ensp;&ensp;&ensp;&ensp;对于80+岁老年人，设定慢性疾病中位数为2，随访月数中位数为55。
      </p>"
    }
  })
  
  # Update inputs
  observeEvent(
    input$language,
    {
      if(input$language=="en"){
        updateNumericInput(session, "loc_quick_hrs", label="Input SPPB (walk & balance) score (0-8):")
        updateNumericInput(session, "psy_quick_hrs", label="Input psychology score (0-8):")
        updateNumericInput(session, "cog_quick_hrs", label="Input TICS score (0-35):")
        updateNumericInput(session, "vit_quick_hrs", label="Input grip strength (kg):")
        updateNumericInput(session, "age_quick_hrs", label="Select age category:")
        updateSelectInput(
          session, 
          "sight_dist_quick_hrs",
          label = "How is your eyesight at a distance:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_quick_hrs",
          label = "How is your eyesight up close:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_quick_hrs",
          label = "How is your hearing:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_quick_hrs",
          label = "Select gender:",
          choices = c("Male", "Female"),
          selected = "Male"
        )
        updateActionButton(session, "run_quick_hrs", label="Evaluate")
      } else if(input$language=="cn"){
        updateNumericInput(session, "loc_quick_hrs", label="输入SPPB（步行与平衡）得分(0-8)：")
        updateNumericInput(session, "psy_quick_hrs", label="输入心理得分(0-8)：")
        updateNumericInput(session, "cog_quick_hrs", label="输入TICS得分(0-35)：")
        updateNumericInput(session, "vit_quick_hrs", label="输入握力(kg)：")
        updateNumericInput(session, "age_quick_hrs", label="选择年龄段：")
        updateSelectInput(
          session, 
          "sight_dist_quick_hrs",
          label = "您看远处的视力如何：",
          choices = list("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_quick_hrs",
          label = "您看近处的视力如何：",
          choices = list("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_quick_hrs",
          label = "您的听力如何：",
          choices = list("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_quick_hrs",
          label = "选择性别：",
          choices = c("男"="Male", "女"="Female"),
          selected = "Male"
        )
        updateActionButton(session, "run_quick_hrs", label="开始评估")
      }
    }
  )
  
  # Update evaluation info
  output$evalInfo_quick_hrs <- renderText({
    if(language()=="en"){"<p><b>Click to evaluate:</b></p>"} 
    else if(language()=="cn"){"<p><b>点击开始评估：</b></p>"}
  })
  
  ###### Process ######
  # Click button and create dataframe for quick evaluation in HRS
  surv_data_quick_hrs <- eventReactive(
    input$run_quick_hrs,
    {
      req(
        input$loc_quick_hrs, input$psy_quick_hrs, input$cog_quick_hrs,
        input$vit_quick_hrs, input$sight_dist_quick_hrs, input$sight_close_quick_hrs,
        input$hear_quick_hrs, input$gender_quick_hrs
      )
      
      # check input loc_quick_hrs should be within 0-8, otherwise raise an error
      validate(
        need(
          input$loc_quick_hrs >= 0 & input$loc_quick_hrs <= 8,
          if (language() == "en") {
            "SPPB (walk & balance) Score should be between 0 and 8."
          } else {
            "SPPB（步行与平衡）得分应在0到8之间。"
          }
        )
      )
      
      # check input psy_quick_hrs should be within 0-8, otherwise raise an error
      validate(
        need(
          input$psy_quick_hrs >= 0 & input$psy_quick_hrs <= 8,
          if (language() == "en") {
            "Psychology Score should be between 0 and 8."
          } else {
            "心理得分应在0到8之间。"
          }
        )
      )
      
      # check input cog_quick_hrs should be within 0-35, otherwise raise an error
      validate(
        need(
          input$cog_quick_hrs >= 0 & input$cog_quick_hrs <= 35,
          if (language() == "en") {
            "Cognition Score should be between 0 and 35."
          } else {
            "认知得分应在0到35之间。"
          }
        )
      )
      
      ic_score_hrs <- calculate_ic_hrs(
        input$loc_quick_hrs, input$psy_quick_hrs, input$cog_quick_hrs,
        input$vit_quick_hrs, input$sight_dist_quick_hrs, input$sight_close_quick_hrs,
        input$hear_quick_hrs, input$gender_quick_hrs
      )
      # Create dataframe
      df_init <- data.frame(
        IC = ic_score_hrs,
        age_cat = input$age_quick_hrs,
        sex_cat = input$gender_quick_hrs
      )
      df_init <- df_init %>% 
        mutate(
          NCD = 2,
          time = case_when(
            age_cat=="65-69" ~ 120.5,
            age_cat=="70-79" ~ 94,
            age_cat=="80+" ~ 55
          )
        )
      return(df_init)
    }
  )
  
  # Set current IC
  ic_quick_hrs <- eventReactive(
    input$run_quick_hrs,
    {
      req(
        input$loc_quick_hrs, input$psy_quick_hrs, input$cog_quick_hrs,
        input$vit_quick_hrs, input$sight_dist_quick_hrs, input$sight_close_quick_hrs,
        input$hear_quick_hrs, input$gender_quick_hrs
      )
      ic_score_hrs <- calculate_ic_hrs(
        input$loc_quick_hrs, input$psy_quick_hrs, input$cog_quick_hrs,
        input$vit_quick_hrs, input$sight_dist_quick_hrs, input$sight_close_quick_hrs,
        input$hear_quick_hrs, input$gender_quick_hrs
      )
      return(ic_score_hrs)
    }
  )
  
  # Set the model for quick evaluation
  model_use_quick_hrs <- eventReactive(
    input$run_quick_hrs,
    {
      req(input$age_quick_hrs)
      model_hrs[[input$age_quick_hrs]]$LogNormal
    }
  )
  
  # Calculate disability probability
  dis_prob_quick_hrs <- eventReactive(
    input$run_quick_hrs,
    {
      req(surv_data_quick_hrs(), model_use_quick_hrs())
      pred_surv_prob <- predict(
        model_use_quick_hrs(), 
        newdata = surv_data_quick_hrs(), 
        type = "survival", 
        time = surv_data_quick_hrs()$time
      )
      return((1 - pred_surv_prob$.pred_survival))
    }
  )
  
  # Run plot for quick evaluation
  run_plot_quick_hrs <- eventReactive(
    input$run_quick_hrs,
    {
      plot_risk(
        language = language(),
        df_cutoff = df_cutoff_hrs,
        age_info = input$age_quick_hrs,
        gender_info = input$gender_quick_hrs,
        current_ic = ic_quick_hrs(),
        dis_prob = dis_prob_quick_hrs()
      )
    }
  )
  output$plot_quick_hrs <- renderPlot({run_plot_quick_hrs()})
  
  # Run text for quick evaluation
  run_riskText_quick_hrs <- eventReactive(
    input$run_quick_hrs,
    {
      text_risk(
        language = language(),
        df = df_cutoff_hrs %>% filter(age==input$age_quick_hrs, gender==input$gender_quick_hrs),
        age = input$age_quick_hrs,
        gender = input$gender_quick_hrs
      )
    }
  )
  output$riskText_quick_hrs <- renderText({run_riskText_quick_hrs()})
  
  ##### Precise Evaluation #####
  ###### Layout ######
  # Update box title
  output$title_precise_hrs <- renderUI({
    if(language()=="en"){"Precise Evaluation"}
    else if(language()=="cn"){"详细评估"}
  })
  
  # Update introduction
  output$info_precise_hrs <- renderText({
    if(language()=="en"){
      "<p>
       This is a precise evaluation tool based on older adults aged 65 and above from the <a href='https://aspe.hhs.gov/health-retirement-study-hrs' onclick='event.preventDefault(); window.open(this.href, \"_blank\");'>HRS cohort</a>.<br>
       Please input information about the IC-related tests, age, gender and diagnosed chronic diseases.<br>
       The output will be the estimated disability risk under current information.
      </p>"
    } else if(language()=="cn"){
      "<p>
       这是基于<a href='https://aspe.hhs.gov/health-retirement-study-hrs' onclick='event.preventDefault(); window.open(this.href, \"_blank\");'>HRS队列</a>65岁及以上人群数据分析结果开发的详细评估工具。<br>
       请输入IC相关项目评分、年龄、性别和已诊断的慢性疾病相关信息。<br>
       输出结果为当前信息下的残疾风险评估。
      </p>"
    }
  })
  
  # Update inputs
  observeEvent(
    input$language,
    {
      if(input$language=="en"){
        updateNumericInput(session, "loc_precise_hrs", label="Input SPPB (walk & balance) score (0-8):")
        updateNumericInput(session, "psy_precise_hrs", label="Input psychology score (0-8):")
        updateNumericInput(session, "cog_precise_hrs", label="Input TICS score (0-35):")
        updateNumericInput(session, "vit_precise_hrs", label="Input grip strength (kg):")
        updateNumericInput(session, "age_precise_hrs", label="Select age category:")
        updateSelectInput(
          session, 
          "sight_dist_precise_hrs",
          label = "How is your eyesight at a distance:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_precise_hrs",
          label = "How is your eyesight up close:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_precise_hrs",
          label = "How is your hearing:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_precise_hrs",
          label = "Select gender:",
          choices = c("Male", "Female"),
          selected = "Male"
        )
        updatePickerInput(
          session,
          "disease_precise_hrs",
          label = "Diagnosed chronic diseases:",
          choices = c(
            "Arthritis","Cancer","Chronic lung disease","Diabetes",
            "Emotional and mental problems","Heart disease","Hypertension","Stroke"
          ),
          options = pickerOptions(
            "actionsBox" = TRUE,
            "title" = "Leave blank if none is diagnosed"
          )
        )
        updateActionButton(session, "run_precise_hrs", label="Evaluate")
        updateNumericInput(session, "predTime_hrs", label="Within")
        updateSliderInput(session, "selectProb_precise_hrs", label="Select disability probability range for plotting")
      } else if(input$language=="cn"){
        updateNumericInput(session, "loc_precise_hrs", label="输入SPPB（步行与平衡）得分(0-8)：")
        updateNumericInput(session, "psy_precise_hrs", label="输入心理得分(0-8)：")
        updateNumericInput(session, "cog_precise_hrs", label="输入TICS得分(0-35)：")
        updateNumericInput(session, "vit_precise_hrs", label="输入握力(kg)：")
        updateNumericInput(session, "age_precise_hrs", label="选择年龄段：")
        updateSelectInput(
          session, 
          "sight_dist_precise_hrs",
          label = "您看远处的视力如何：",
          choices = c("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_precise_hrs",
          label = "您看近处的视力如何：",
          choices = c("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_precise_hrs",
          label = "您的听力如何：",
          choices = c("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_precise_hrs",
          label = "选择性别：",
          choices = c("男"="Male", "女"="Female"),
          selected = "Male"
        )
        updatePickerInput(
          session,
          "disease_precise_hrs",
          label = "已确诊的慢性疾病：",
          choices = c(
            "关节炎","癌症","慢性肺部疾病","糖尿病",
            "情感及精神相关疾患","心脏病","高血压","中风"
          ),
          options = pickerOptions(
            "actionsBox" = TRUE, 
            "title" = "若无，则不用选择",
            "selectAllText" = "全部选择",
            "deselectAllText" = "全部清除"
          )
        )
        updateActionButton(session, "run_precise_hrs", label="开始评估")
        updateNumericInput(session, "predTime_hrs", label="在")
        updateSliderInput(session, "selectProb_precise_hrs", label="设置所显示的残疾概率范围")
      }
    }
  )
  
  # Update evaluation info
  output$evalInfo_precise_hrs <- renderText({
    if(language()=="en"){"<p><b>Click to evaluate:</b></p>"} 
    else if(language()=="cn"){"<p><b>点击开始评估：</b></p>"}
  })
  
  ###### Process ######
  # Show/hide predTime and selectRisk inputs
  shinyjs::hide(id="predTime_hrs")
  shinyjs::hide(id="selectProb_precise_hrs")
  observeEvent(input$run_precise_hrs, {shinyjs::show(id="predTime_hrs")})
  observeEvent(input$run_precise_hrs, {shinyjs::show(id="selectProb_precise_hrs")})
  
  # Click button and create dataframe for precise evaluation in CHARLS
  surv_data_precise_hrs <- eventReactive(
    input$run_precise_hrs,
    {
      req(
        input$loc_precise_hrs, input$psy_precise_hrs, input$cog_precise_hrs,
        input$vit_precise_hrs, input$sight_dist_precise_hrs, input$sight_close_precise_hrs,
        input$hear_precise_hrs, input$gender_precise_hrs
      )
      # check input loc_precise_hrs should be within 0-8, otherwise raise an error
      validate(
        need(
          input$loc_precise_hrs >= 0 & input$loc_precise_hrs <= 8,
          if (language() == "en") {
            "SPPB (walk & balance) Score should be between 0 and 8."
          } else {
            "SPPB（步行与平衡）得分应在0到8之间。"
          }
        )
      )
      
      # check input psy_precise_hrs should be within 0-8, otherwise raise an error
      validate(
        need(
          input$psy_precise_hrs >= 0 & input$psy_precise_hrs <= 8,
          if (language() == "en") {
            "Psychology Score should be between 0 and 8."
          } else {
            "心理得分应在0到8之间。"
          }
        )
      )
      
      # check input cog_precise_hrs should be within 0-35, otherwise raise an error
      validate(
        need(
          input$cog_precise_hrs >= 0 & input$cog_precise_hrs <= 35,
          if (language() == "en") {
            "Cognition Score should be between 0 and 35."
          } else {
            "认知得分应在0到35之间。"
          }
        )
      )
      
      ic_score_hrs <- calculate_ic_hrs(
        input$loc_precise_hrs, input$psy_precise_hrs, input$cog_precise_hrs,
        input$vit_precise_hrs, input$sight_dist_precise_hrs, input$sight_close_precise_hrs,
        input$hear_precise_hrs, input$gender_precise_hrs
      )
      # Create dataframe
      data.frame(
        IC = ic_score_hrs,
        age_cat = input$age_precise_hrs,
        sex_cat = input$gender_precise_hrs,
        NCD = length(input$disease_precise_hrs)
      )
    }
  )
  
  # Set the model for precise evaluation
  model_use_precise_hrs <- eventReactive(
    input$run_precise_hrs,
    {
      req(input$age_precise_hrs)
      model_hrs[[input$age_precise_hrs]]$LogNormal
    }
  )
  
  # Predition by time
  predTime_hrs <- reactive({input$predTime_hrs})
  output$predTime_precise_hrs <- renderText({
    pred_time(
      language = language(),
      df = surv_data_precise_hrs(),
      time = predTime_hrs(),
      model_fit = model_use_precise_hrs()
    )
  })
  
  # Prediction by probability
  prob_hrs <- reactive({seq(input$selectProb_precise_hrs[1], input$selectProb_precise_hrs[2], by=0.01)})
  output$plot_precise_hrs <- renderPlotly({
    plot_disability(
      language = language(),
      prob_range = prob_hrs(),
      df = surv_data_precise_hrs(),
      model_fit = model_use_precise_hrs()
    )
  })
  
  #### Tab:ELSA ####
  ##### Quick Evaluation #####
  ###### Layout ######
  # Update box title
  output$title_quick_elsa <- renderUI({
    if(language()=="en"){"Quick Evaluation"}
    else if(language()=="cn"){"快速评估"}
  })
  
  # Update introduction
  output$info_quick_elsa <- renderText({
    if(language()=="en"){
      "<p>
       This is a quick evaluation tool based on older adults aged 60 and above from the <a href='https://www.elsa-project.ac.uk/' target='_blank'>ELSA cohort</a>.<br>
       Please input information about the IC-related tests, age and gender.<br>
       The output will be the estimated disability risk under following conditions:<br>
       &ensp;&ensp;&ensp;&ensp;A median number of chronic diseases of 1 and a median number of follow-up months of 141 for age 60-69;<br>
       &ensp;&ensp;&ensp;&ensp;A median number of chronic diseases of 1 and a median number of follow-up months of 93 for age 70-79;<br>
       &ensp;&ensp;&ensp;&ensp;A median number of chronic diseases of 1 and a median number of follow-up months of 53.5 for age 80+.<br>
       Since participants in the ELSA were comparatively more robust than the other two cohorts, the IC range for very high disability risk level cannot be obtained from the developed model in most age groups.
      </p>"
    } else if(language()=="cn"){
      "<p>
       这是基于<a href='https://www.elsa-project.ac.uk/' target='_blank'>ELSA队列</a>60岁及以上人群数据分析结果开发的快速评估工具。<br>
       请输入IC相关项目评分、年龄和性别相关信息。<br>
       输出结果为下列信息下的残疾风险评估：<br>
       &ensp;&ensp;&ensp;&ensp;对于60-69岁老年人，设定慢性疾病中位数为1，随访月数中位数为141；<br>
       &ensp;&ensp;&ensp;&ensp;对于70-79岁老年人，设定慢性疾病中位数为1，随访月数中位数为93；<br>
       &ensp;&ensp;&ensp;&ensp;对于80+岁老年人，设定慢性疾病中位数为1，随访月数中位数为53.5。<br>
       由于ELSA队列中的参与者相较于其他两个队列更为健康，故在大部分年龄组中，无法从所建立的模型中获得极高残疾风险水平的IC范围。
      </p>"
    }
  })
  
  # Update inputs
  observeEvent(
    input$language,
    {
      if(input$language=="en"){
        updateNumericInput(session, "loc_quick_elsa", label="Input SPPB score (0-12):")
        updateNumericInput(session, "psy_quick_elsa", label="Input psychology score (0-8):")
        updateNumericInput(session, "cog_quick_elsa", label="Input cognition score (0-24):")
        updateNumericInput(session, "vit_quick_elsa", label="Input grip strength (kg):")
        updateNumericInput(session, "age_quick_elsa", label="Select age category:")
        updateSelectInput(
          session, 
          "sight_dist_quick_elsa",
          label = "How is your eyesight at a distance:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_quick_elsa",
          label = "How is your eyesight up close:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_quick_elsa",
          label = "How is your hearing:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_quick_elsa",
          label = "Select gender:",
          choices = c("Male", "Female"),
          selected = "Male"
        )
        updateActionButton(session, "run_quick_elsa", label="Evaluate")
      } else if(input$language=="cn"){
        updateNumericInput(session, "loc_quick_elsa", label="输入SPPB得分(0-12)：")
        updateNumericInput(session, "psy_quick_elsa", label="输入心理得分(0-8)：")
        updateNumericInput(session, "cog_quick_elsa", label="输入认知得分(0-24)：")
        updateNumericInput(session, "vit_quick_elsa", label="输入握力(kg)：")
        updateNumericInput(session, "age_quick_elsa", label="选择年龄段：")
        updateSelectInput(
          session, 
          "sight_dist_quick_elsa",
          label = "您看远处的视力如何：",
          choices = list("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_quick_elsa",
          label = "您看近处的视力如何：",
          choices = list("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_quick_elsa",
          label = "您的听力如何：",
          choices = list("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_quick_elsa",
          label = "选择性别：",
          choices = c("男"="Male", "女"="Female"),
          selected = "Male"
        )
        updateActionButton(session, "run_quick_elsa", label="开始评估")
      }
    }
  )
  
  # Update evaluation info
  output$evalInfo_quick_elsa <- renderText({
    if(language()=="en"){"<p><b>Click to evaluate:</b></p>"} 
    else if(language()=="cn"){"<p><b>点击开始评估：</b></p>"}
  })
  
  ###### Process ######
  # Click button and create dataframe for quick evaluation in CHARLS
  surv_data_quick_elsa <- eventReactive(
    input$run_quick_elsa,
    {
      req(
        input$loc_quick_elsa, input$psy_quick_elsa, input$cog_quick_elsa,
        input$vit_quick_elsa, input$sight_dist_quick_elsa, input$sight_close_quick_elsa,
        input$hear_quick_elsa, input$gender_quick_elsa
      )
      
      # check input loc_quick_elsa should be within 0-12, otherwise raise an error
      validate(
        need(
          input$loc_quick_elsa >= 0 & input$loc_quick_elsa <= 12,
          if (language() == "en") {
            "SPPB Score should be between 0 and 12."
          } else {
            "SPPB得分应在0到12之间。"
          }
        )
      )
      
      # check input psy_quick_elsa should be within 0-8, otherwise raise an error
      validate(
        need(
          input$psy_quick_elsa >= 0 & input$psy_quick_elsa <= 8,
          if (language() == "en") {
            "Psychology Score should be between 0 and 8."
          } else {
            "心理得分应在0到8之间。"
          }
        )
      )
      
      # check input cog_quick_elsa should be within 0-24, otherwise raise an error
      validate(
        need(
          input$cog_quick_elsa >= 0 & input$cog_quick_elsa <= 24,
          if (language() == "en") {
            "Cognition Score should be between 0 and 24."
          } else {
            "认知得分应在0到24之间。"
          }
        )
      )
      
      ic_score_elsa <- calculate_ic_elsa(
        input$loc_quick_elsa, input$psy_quick_elsa, input$cog_quick_elsa,
        input$vit_quick_elsa, input$sight_dist_quick_elsa, input$sight_close_quick_elsa,
        input$hear_quick_elsa, input$gender_quick_elsa
      )
      # Create dataframe
      df_init <- data.frame(
        IC = ic_score_elsa,
        age_cat = input$age_quick_elsa,
        sex_cat = input$gender_quick_elsa
      )
      df_init <- df_init %>% 
        mutate(
          NCD = 1,
          time = case_when(
            age_cat=="60-69" ~ 141,
            age_cat=="70-79" ~ 93,
            age_cat=="80+" ~ 53.5
          )
        )
      return(df_init)
    }
  )
  
  # Set current IC
  ic_quick_elsa <- eventReactive(
    input$run_quick_elsa,
    {
      req(
        input$loc_quick_elsa, input$psy_quick_elsa, input$cog_quick_elsa,
        input$vit_quick_elsa, input$sight_dist_quick_elsa, input$sight_close_quick_elsa,
        input$hear_quick_elsa, input$gender_quick_elsa
      )
      ic_score_elsa <- calculate_ic_elsa(
        input$loc_quick_elsa, input$psy_quick_elsa, input$cog_quick_elsa,
        input$vit_quick_elsa, input$sight_dist_quick_elsa, input$sight_close_quick_elsa,
        input$hear_quick_elsa, input$gender_quick_elsa
      )
      return(ic_score_elsa)
    }
  )
  
  # Set the model for quick evaluation
  model_use_quick_elsa <- eventReactive(
    input$run_quick_elsa,
    {
      req(input$age_quick_elsa)
      model_elsa[[input$age_quick_elsa]]$LogNormal
    }
  )
  
  # Calculate disability probability
  dis_prob_quick_elsa <- eventReactive(
    input$run_quick_elsa,
    {
      req(surv_data_quick_elsa(), model_use_quick_elsa())
      pred_surv_prob <- predict(
        model_use_quick_elsa(), 
        newdata = surv_data_quick_elsa(), 
        type = "survival", 
        time = surv_data_quick_elsa()$time
      )
      return((1 - pred_surv_prob$.pred_survival))
    }
  )
  
  # Run plot for quick evaluation
  run_plot_quick_elsa <- eventReactive(
    input$run_quick_elsa,
    {
      plot_risk(
        language = language(),
        df_cutoff = df_cutoff_elsa,
        age_info = input$age_quick_elsa,
        gender_info = input$gender_quick_elsa,
        current_ic = ic_quick_elsa(),
        dis_prob = dis_prob_quick_elsa()
      )
    }
  )
  output$plot_quick_elsa <- renderPlot({run_plot_quick_elsa()})
  
  # Run text for quick evaluation
  run_riskText_quick_elsa <- eventReactive(
    input$run_quick_elsa,
    {
      text_risk(
        language = language(),
        df = df_cutoff_elsa %>% filter(age==input$age_quick_elsa, gender==input$gender_quick_elsa),
        age = input$age_quick_elsa,
        gender = input$gender_quick_elsa
      )
    }
  )
  output$riskText_quick_elsa <- renderText({run_riskText_quick_elsa()})
  
  ##### Precise Evaluation #####
  ###### Layout ######
  # Update box title
  output$title_precise_elsa <- renderUI({
    if(language()=="en"){"Precise Evaluation"}
    else if(language()=="cn"){"详细评估"}
  })
  
  # Update introduction
  output$info_precise_elsa <- renderText({
    if(language()=="en"){
      "<p>
       This is a precise evaluation tool based on older adults aged 60 and above from the <a href='https://www.elsa-project.ac.uk/' onclick='event.preventDefault(); window.open(this.href, \"_blank\");'>ELSA cohort</a>.<br>
       Please input information about the IC-related tests, age, gender and diagnosed chronic diseases.<br>
       The output will be the estimated disability risk under current information.
      </p>"
    } else if(language()=="cn"){
      "<p>
       这是基于<a href='https://www.elsa-project.ac.uk/' onclick='event.preventDefault(); window.open(this.href, \"_blank\");'>ELSA队列</a>60岁及以上人群数据分析结果开发的详细评估工具。<br>
       请输入IC相关项目评分、年龄、性别和已诊断的慢性疾病相关信息。<br>
       输出结果为当前信息下的残疾风险评估。
      </p>"
    }
  })
  
  # Update inputs
  observeEvent(
    input$language,
    {
      if(input$language=="en"){
        updateNumericInput(session, "loc_precise_elsa", label="Input SPPB score (0-12):")
        updateNumericInput(session, "psy_precise_elsa", label="Input psychology score (0-8):")
        updateNumericInput(session, "cog_precise_elsa", label="Input cognition score (0-24):")
        updateNumericInput(session, "vit_precise_elsa", label="Input grip strength (kg):")
        updateNumericInput(session, "age_precise_elsa", label="Select age category:")
        updateSelectInput(
          session, 
          "sight_dist_precise_elsa",
          label = "How is your eyesight at a distance:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_precise_elsa",
          label = "How is your eyesight up close:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_precise_elsa",
          label = "How is your hearing:",
          choices = c("Poor"=0, "Fair"=1, "Good"=2, "Very Good"=3, "Excellent"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_precise_elsa",
          label = "Select gender:",
          choices = c("Male", "Female"),
          selected = "Male"
        )
        updatePickerInput(
          session,
          "disease_precise_elsa",
          label = "Diagnosed chronic diseases:",
          choices = c(
            "Arthritis","Cancer","Chronic lung disease","Diabetes",
            "Emotional and mental problems","Heart disease","Hypertension","Stroke"
          ),
          options = pickerOptions(
            "actionsBox" = TRUE,
            "title" = "Leave blank if none is diagnosed"
          )
        )
        updateActionButton(session, "run_precise_elsa", label="Evaluate")
        updateNumericInput(session, "predTime_elsa", label="Within")
        updateSliderInput(session, "selectProb_precise_elsa", label="Select disability probability range for plotting")
      } else if(input$language=="cn"){
        updateNumericInput(session, "loc_precise_elsa", label="输入SPPB得分(0-12)：")
        updateNumericInput(session, "psy_precise_elsa", label="输入心理得分(0-8)：")
        updateNumericInput(session, "cog_precise_elsa", label="输入认知得分(0-24)：")
        updateNumericInput(session, "vit_precise_elsa", label="输入握力(kg)：")
        updateNumericInput(session, "age_precise_elsa", label="选择年龄段：")
        updateSelectInput(
          session, 
          "sight_dist_precise_elsa",
          label = "您看远处的视力如何：",
          choices = c("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "sight_close_precise_elsa",
          label = "您看近处的视力如何：",
          choices = c("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "hear_precise_elsa",
          label = "您的听力如何：",
          choices = c("差"=0, "一般"=1, "好"=2, "很好"=3, "极好"=4),
          selected = 2
        )
        updateSelectInput(
          session, 
          "gender_precise_elsa",
          label = "选择性别：",
          choices = c("男"="Male", "女"="Female"),
          selected = "Male"
        )
        updatePickerInput(
          session,
          "disease_precise_elsa",
          label = "已确诊的慢性疾病：",
          choices = c(
            "关节炎","癌症","慢性肺部疾病","糖尿病",
            "情感及精神相关疾患","心脏病","高血压","中风"
          ),
          options = pickerOptions(
            "actionsBox" = TRUE, 
            "title" = "若无，则不用选择",
            "selectAllText" = "全部选择",
            "deselectAllText" = "全部清除"
          )
        )
        updateActionButton(session, "run_precise_elsa", label="开始评估")
        updateNumericInput(session, "predTime_elsa", label="在")
        updateSliderInput(session, "selectProb_precise_elsa", label="设置所显示的残疾概率范围")
      }
    }
  )
  
  # Update evaluation info
  output$evalInfo_precise_elsa <- renderText({
    if(language()=="en"){"<p><b>Click to evaluate:</b></p>"} 
    else if(language()=="cn"){"<p><b>点击开始评估：</b></p>"}
  })
  
  ###### Process ######
  # Show/hide predTime and selectRisk inputs
  shinyjs::hide(id="predTime_elsa")
  shinyjs::hide(id="selectProb_precise_elsa")
  observeEvent(input$run_precise_elsa, {shinyjs::show(id="predTime_elsa")})
  observeEvent(input$run_precise_elsa, {shinyjs::show(id="selectProb_precise_elsa")})
  
  # Click button and create dataframe for precise evaluation in CHARLS
  surv_data_precise_elsa <- eventReactive(
    input$run_precise_elsa,
    {
      req(
        input$loc_precise_elsa, input$psy_precise_elsa, input$cog_precise_elsa,
        input$vit_precise_elsa, input$sight_dist_precise_elsa, input$sight_close_precise_elsa,
        input$hear_precise_elsa, input$gender_precise_elsa
      )
      # check input loc_precise_elsa should be within 0-12, otherwise raise an error
      validate(
        need(
          input$loc_precise_elsa >= 0 & input$loc_precise_elsa <= 12,
          if (language() == "en") {
            "SPPB Score should be between 0 and 12."
          } else {
            "SPPB得分应在0到12之间。"
          }
        )
      )
      
      # check input psy_precise_elsa should be within 0-8, otherwise raise an error
      validate(
        need(
          input$psy_precise_elsa >= 0 & input$psy_precise_elsa <= 8,
          if (language() == "en") {
            "Psychology Score should be between 0 and 8."
          } else {
            "心理得分应在0到8之间。"
          }
        )
      )
      
      # check input cog_precise_elsa should be within 0-24, otherwise raise an error
      validate(
        need(
          input$cog_precise_elsa >= 0 & input$cog_precise_elsa <= 24,
          if (language() == "en") {
            "Cognition Score should be between 0 and 24."
          } else {
            "认知得分应在0到24之间。"
          }
        )
      )
      
      ic_score_elsa <- calculate_ic_elsa(
        input$loc_precise_elsa, input$psy_precise_elsa, input$cog_precise_elsa,
        input$vit_precise_elsa, input$sight_dist_precise_elsa, input$sight_close_precise_elsa,
        input$hear_precise_elsa, input$gender_precise_elsa
      )
      # Create dataframe
      data.frame(
        IC = ic_score_elsa,
        age_cat = input$age_precise_elsa,
        sex_cat = input$gender_precise_elsa,
        NCD = length(input$disease_precise_elsa)
      )
    }
  )
  
  # Set the model for precise evaluation
  model_use_precise_elsa <- eventReactive(
    input$run_precise_elsa,
    {
      req(input$age_precise_elsa)
      model_elsa[[input$age_precise_elsa]]$LogNormal
    }
  )
  
  # Predition by time
  predTime_elsa <- reactive({input$predTime_elsa})
  output$predTime_precise_elsa <- renderText({
    pred_time(
      language = language(),
      df = surv_data_precise_elsa(),
      time = predTime_elsa(),
      model_fit = model_use_precise_elsa()
    )
  })
  
  # Prediction by probability
  prob_elsa <- reactive({seq(input$selectProb_precise_elsa[1], input$selectProb_precise_elsa[2], by=0.01)})
  output$plot_precise_elsa <- renderPlotly({
    plot_disability(
      language = language(),
      prob_range = prob_elsa(),
      df = surv_data_precise_elsa(),
      model_fit = model_use_precise_elsa()
    )
  })
}