#REGRESIÓN LINEAL
#Ejemplo: regresión linela- presión arterial en función de la edad
#Datos simulados de 50 pacientes

set.seed(123) # reproductividad
edad <- sample (20:80, 50, replace = TRUE) #Edades entre 20 y 80 años #50 pacientes
presion <- 90 + 0.6 * edad + rnorm (50, sd= 10) # presion = 90 + 0.6 * edad + ruido

#Creación de dataframe
datos <- data.frame(Edad = edad, Presion = presion)

#Ajustatr el modelo de regresion lineal
modelo <- lm(Presion ~ Edad, data = datos)
coef(modelo)
#Resumen del modelo ajustado
summary(modelo)

#Predecir con una edad especifica de 50 años
predict (modelo, newdata = data.frame(Edad = 50 ))

#Diagrama de dispersión con la recta de regresión
plot(datos$Edad, datos$Presion, 
     main = "Edad vs. Presión",
     xlab = "Edad", ylab = "Presión")
abline (modelo, col = "purple")


#Ejercicio. Modelo lineal simple con el conjunto de datos
#Cargar conjunto de datos
data(women) #Cargar el dataset
head(women) # ver las primeras filas

#Modelo de regresión lineal simple
#Predecir el peso a partir de la estatura
modelo <- lm (weight ~ height, data = women)
coef(modelo)
summary(modelo)

#Predicción de modelo
predict(modelo, newdata = data.frame(height = 65))

#Diagrama de dispersión con la recta de regresión
plot(women$height, women$weight, 
     main = "Peso vs. Estatura(women)",
     xlab = "Estatura(pulgadas)", ylab = "Peso (libras)")
abline (modelo, col = "red")


#Simulacion de datos y ajuste de regresion 
set.seed(125)
X <- runif (30, min =0, max= 10) # 30 dosis aleatorias entre 0 y 10
Y <- 5 +2 * X + rnorm (30, mean= 0, sd= 2) #efecto con ruido N(0,2)
datos<- data.frame (X= X, Y= Y)
head (datos, 5)

#REgresión lineal
modelo <-lm (Y~X, data = datos)
coef(modelo) #coeficientes estimados

#Calcular R^
summary(modelo)$r.squared
