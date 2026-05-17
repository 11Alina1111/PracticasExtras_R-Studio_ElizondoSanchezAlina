#Tutoría 4_Alina Elizondo Sánchez
pkgs <- c("dplyr","ggplot2","survival","survminer","gtsummary","broom","rmarkdown","knitr")
inst <- pkgs[!pkgs %in% installed.packages()[,"Package"]]
if(length(inst)) install.packages(inst, dependencies = TRUE)


library(dplyr);
library(ggplot2); 
library(survival); 
library(survminer); 
library(gtsummary); 
library(broom)
set.seed(123); dir.create("figs", showWarnings = FALSE)

data("lung", package = "survival")

lung
lung2 <- lung %>%
  mutate(
    status_event = factor(ifelse(status == 2, 1, 0),
                          levels = c(0, 1, 2),
                          labels = c("Censurado", "Evento", "Otro")),
    sex = factor(sex, levels = c(1, 2), labels = c("Male", "Female")),
    ph.ecog = factor(ph.ecog),
    ph.karno = as.numeric(ph.karno),
    pat.karno = as.numeric(pat.karno)
  )
glimpse(lung2)


library(survival)
data(lung)
fit <- survfit(Surv(time, status == 2) ~ sex, data = lung)
plot(fit)


#Analisis status, sexo, wt.loss
library(survival)
data(lung)
fit <- survfit(Surv(status, status == 2) ~ sex, data = lung)
plot(fit)

library(survival)
data(lung)
fit <- survfit(Surv(sex, status == 2) ~ sex, data = lung)
plot(fit)

library(survival)
data(lung)
fit <- survfit(Surv(wt.loss, status == 2) ~ sex, data = lung)
plot(fit)

library(dplyr)
library(ggplot2)

lung2 <- lung %>%
  mutate(status_event = ifelse(status == 2, 1, 0)) %>%
  arrange(time)

lung2 %>%
  mutate(event_acum = cumsum(status_event)) %>%
  ggplot(aes(x = time, y = event_acum)) +
  geom_line(color = "red") +
  labs(title = "Eventos acumulados en el tiempo",
       x = "Días de seguimiento",
       y = "Número acumulado de eventos")


lung2 %>%
  mutate(en_riesgo = rev(cumsum(rev(1)))) %>%
  ggplot(aes(x = time, y = en_riesgo)) +
  geom_line(color = "blue") +
  labs(title = "Pacientes en riesgo a lo largo del tiempo",
       x = "Días",
       y = "Número de pacientes")


library(survival)
library(survminer)

fit <- survfit(Surv(time, status == 2) ~ 1, data = lung)
ggsurvplot(fit, conf.int = TRUE, risk.table = TRUE,
           title = "Curva de supervivencia global")

fit_sex <- survfit(Surv(time, status == 2) ~ sex, data = lung)
ggsurvplot(fit_sex, data = lung, conf.int = TRUE, risk.table = TRUE,
           title = "Supervivencia por sexo")


tbl1 <- lung2 %>%
  select(status_event, age, sex, ph.ecog, ph.karno, pat.karno, wt.loss) %>%
  tbl_summary(by = status_event, missing = "no", label = list(
    #status_event ~ "Evento (muerte)",
    age ~ "Edad (años)",
    sex ~ "Sexo",
    ph.ecog ~ "ECOG",
    ph.karno ~ "Karnofsky (médico)",
    pat.karno ~ "Karnofsky (paciente)",
    wt.loss ~ "Pérdida de peso (lb)"
 )) %>% add_p() %>% bold_labels()
tbl1

library(kableExtra)

data <- lung 

head(data) %>% kable(format = "pandoc", caption = paste("Supervivencia en pacientes con cancer avanzado de pulmon"))

fit <- surv_fit(Surv(time, status)~ sex, data, type = "kaplan-meier")

df <- data.frame(tiempo = fit$time, n.risk = fit$n.risk, n.event = fit$n.event, surv = fit$surv, upper =fit$upper, lower = fit$lower)

head(df) %>% kable(format = "pandoc", caption = paste("Probabilidad de supervivencia por genero"))

ggsurvplot(fit, data, pval = TRUE, conf.int = TRUE, risk.table = TRUE, risk.table.col = "strata", 
           linetype = "strata", surv.median.line = "hv", ggtheme = theme_bw(), 
           palette = c( "#2E9FDF","#E7B800"))
##Resumen
summary(fit)$table
surv_diff <- survdiff(Surv(time, status)~ sex, data)
surv_diff

#Riesgo de modelo de cox
res.cox <- coxph(Surv(time, status)~sex, data)
summary(res.cox)


covariates <- c("age", "sex", "ph.karno", "ph.ecog", "wt.loss")

univ_formulas <- sapply(covariates, function(x) as.formula(paste('Surv(time, status)~',x)))

univ_models <- lapply(univ_formulas, function(x){coxph(x,data)})

#extraer datos

univ_results <- lapply(univ_models, 
                       
                       function(x){
                         
                         x = summary(x)
                         
                         p.value = signif(x$wald["p.value"], digits = 2)
                         
                         wald.test = signif(x$wald["test"], digits = 2)
                         
                         beta = signif(x$coef[1], digits = 2)
                         
                         HR = signif(x$coef[2], digits = 2)
                         
                         HR.confint.lower = signif(x$conf.int[,"lower .95"], digits = 2)
                         
                         HR.confint.upper = signif(x$conf.int[, "upper .95"], digits = 2)
                         
                         HR = paste0(HR,"(",HR.confint.lower,"-", HR.confint.upper,")")
                         
                         res = c(beta, HR, wald.test, p.value)
                         
                         names(res) = c("Beta", "HR(95% CI for HR)", "Wald Test", "p.value")
                         
                         return(res)
                         
                       }
                       
)

res <- t(as.data.frame(univ_results, check.names = FALSE))

as.data.frame(res)
