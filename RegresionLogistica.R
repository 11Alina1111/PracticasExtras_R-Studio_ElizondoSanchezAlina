#REGRESION LOGISTICA
#Ejemplo: regreseión logística - probabilidad de diabtetes según glucosa

#1) Datos simulados de 100 pacientes
set.seed(456) # semilla de reproducidad
n <-100 # 100 pacientes

#2) Uso distribución normal(promedio = 120 y desviacion estandar = 30)
Glucosa <- rnorm(n, mean = 120, sd= 30) # niveles de glucosa simulados

Glucosa [Glucosa < 50] <- 50 # limitar rango 50-200 mg/dL
Glucosa [Glucosa > 200]<-200

#Probabilidad real de diabetes según un modelo logístico subyacente
p <-1/ (1 + exp(-(-4.9 + 0.03 * Glucosa))) #Fórmula logística para p
Diabetes <- rbinom(n, size = 1, prob = p) #generar 0/1 según esa prob
datos2 <- data.frame(Glucosa = Glucosa, Diabetes= Diabetes) #Creación de data.frame

#Ajustar el modelo de regresión logística
modelo <- glm(Diabetes ~ Glucosa, data= datos2, family = binomial)

#Resumen del modelo logístico
summary(modelo)

cat("La ecuación del modelo ajustado sería: -6.08856+0.03610 * Glucosa")
cat("Donde el intercepto es:  -6.08856 y el coeficiente es de 0.03610 ")
cat("Como el coeficiente de glucosa es positivo, se determina que a mayor nivel de glucosa, mayor es la probabilidad de tener diabetes")

#Predicción de probabilidad de diabetes para un paciente con glucosa = 150
predict (modelo, newdata = data.frame(Glucosa = 150), type = "response")

#Matriz de confusión (Usar un umbral o  punto de corte de 0.5)
pred_clase <- ifelse(predict(modelo, type = "response")>= 0.5, 1, 0)
table(Predicho =pred_clase, Real = datos2$Diabetes )


#EJERCICIO. ANALISIS DEL CONJUNTO DE DATOS INFERT(R)
#1) CARGAR DATOS 
data(infert)
?infert # muestra informacion sobre el conjunto de datos
str(infert) #funcion que muestra estructura interna
summary(infert) #resumen

#2)AJUSTAR EL MODELO DE REGRESIÓN LOGISTICA SIMPLE (INFERTILIDAD~EDAD)
modelo_age <- glm(case~age, data =infert, family= binomial)
summary(modelo_age)

#3) Probabilidades predichas de ser caso (infertil)
prob <- predict(modelo_age, type = "response")
#clasificacion con umbral 0.5
pred_class <- ifelse(prob > 0.5, 1, 0)
#Matriz de confusión comparando predicción vr real
table (Prediccion = pred_class, Real = infert$case)

#Real
#Prediccion   0   1
#0 165  83

#Modelo múltiple con dos predictores adcionales
modelo_mult <- glm (case ~ age +parity + induced, data = infert, family = binomial)
summary(model_mult)


#EJEMPLO PREPARAR DATOS CATEGORICOS 
set.seed(123) #Para reproducibilidad
pacientes <- data.frame(
  enfermo = c(0,0,1,0,0,1,1,1,1,1), #10 valores 0/1
  fuma = factor (c("no","no","no","no","sí","sí","sí","sí","sí","no"),
                 levels = c("no", "sí")), # define factor con"no" como nivel base
  edad = c( 25,30, 45, 28, 34, 50, 52, 48, 40, 37) #edades simuladas
  
  )
str(pacientes)

# Ajustar la regresión logística con la variable categórica y la numérica
modelo_ej <- glm (enfermo ~ fuma + edad, data= pacientes, family = binomial)
summary(modelo_ej)


#EJERCCIO 3_ CURVA ROC Y AUC EN REGRESIÓN LINEAL
install.packages("pROC") # si no esta instalada
library(pROC)

#Obtener probabilidades predichas del modelo de edad
probabilidades <- predict(modelo_age, type = "response")

#Calcular objeto ROC comparando predicicones con valores reales
roc_obj <- roc(infert$case, probabilidades)

#Calcular el AUC
auc_val <- auc(roc_obj)
auc_val

#Graficar la curva ROC
plot(roc_obj, col= "#1c61b6", main= "ROC-Modelo edad vs infertilidad")