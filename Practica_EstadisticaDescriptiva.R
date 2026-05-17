#Estadística descriptiva en R
#Ejemplo
glucosa <- c(90, 110, 85, 150, 95, 135, 200, 99 ,105, 120,99)

#Medidas de tendencia central
mean (glucosa) #media
median(glucosa) #mediana
tabla <-table(glucosa)
tabla

moda_valor <- names(which.max(table(glucosa)))

names(which.max(table(glucosa)))# moda
#Medidas de dispersión
min(glucosa); max(glucosa) # Minimo y máximo
range(glucosa)
max(edades)-min(edades) #rango
sd(glucosa) # desviación estándar
var(glucosa) #varianza
quantile(glucosa, probs = c(0.25, 0.75)) #Q1 y Q3
summary(glucosa) #resumen completo

diagnosticos <- c ("Apendicitis", "Gastritis", "Apendicitis", "Migraña", "Gastritis", "Gastritis")
names(which.max(table(diagnosticos)))


#Ejemplo con NA
valores <- c(4, 6, NA, 10)
mean (valores) # devuelve NA
mean(valores, na.rm = TRUE) #devuelve (4+6+10)/3= 6.67

#Practica. 
edades <- c(34,28, 54, 47, 65, 34, 40, 59, 51, 30, 42, 77)
#Calcular media y la mediana
mean (edades) #media

median(edades) #mediana
#Calcular valor min, max, rango, desviacion estandar
min(edades); max(edades) # Minimo y máximo
range(edades)
max(edades)-min(edades)
sd(edades) # desviación estándar

#Calcular moda
table(edades)

names(which.max(table(edades)))# moda