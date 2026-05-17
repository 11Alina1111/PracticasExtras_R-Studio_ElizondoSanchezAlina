#Tabla de contigencia en R
# Fijamos semilla
set.seed(20)

# Generamos datos aleatorios para la variable X
X <- sample(c("Si", "No"), 10, replace = TRUE)
# "No" "Si" "Si" "No"  "No" "Si" "No" "Si" "No" "No"

# Generamos datos aleatorios para la variable Y
Y <- sample(c("Europa", "America", "Africa"), 10, replace = TRUE)
# "Europa" "Africa"  "Africa"  "Europa"  "Africa" 
# "Europa" "Europa"  "Europa"  "America" "America"

tabla <- table(X, Y)
tabla

table(X)
# X
#  No  Si 
#   6   4 

table(Y)
# Y
#  Africa America  Europa 
#       3       2       5 

#Modificar los nombres de las columnas y filas
rownames(tabla) <- c("0", "1")
colnames(tabla) <- c("Af", "Am", "Eu")
tabla

#También puedes convertir un data frame o una matriz en una tabla.
#Para ello, puedes utilizar la función as.table

#Calcular proporciones
tabla_prop <- prop.table(tabla)
tabla_prop

#el argumento margin permite seleccionar el índice (1: filas, 2: columnas)
prop.table(tabla, margin = 1)

#si estableces margin = 2, la frecuencia relativa 
#se calculará por columnas, por lo que cada columna sumará 1.
tabla_2 <- prop.table(tabla, margin = 2)
tabla_2 

#mostrar totales o
#la frecuencia relativa acumulada
#(o la frecuencia absoluta acumulada, si 
#se aplica a una tabla de frecuencias absoluta)
tabla_3 <- addmargins(tabla_prop * 100)
tabla_3

#Gráficos de tablas de contingencia de dos entradas
#Graficos de barra
# Dividimos la ventana gráfica en dos columnashttp://127.0.0.1:9307/graphics/6445c6c8-861b-4146-9d05-496f6ab167d5.png
par(mfrow = c(1, 2))

colores <- c("#80FFFF", "#FFFFFF")

barplot(tabla, col = colores)

# Añadimos una leyenda
legend("topleft", legend = c("No", "Si"), fill = colores)

barplot(tabla_2, col = colores)

# Volvemos a la ventana gráfica original
par(mfrow = c(1, 1))

#Grafico barras agrupadas
par(mfrow = c(1, 2))

barplot(tabla, col = colores, beside = TRUE)
legend("topleft", legend = c("No", "Si"), fill = colores)
barplot(tabla_2, col = colores, beside = TRUE)

par(mfrow = c(1, 1))

#Graficos mosaicos
par(mfrow = c(1, 2))

mosaicplot(tabla, cex = 1.1, col = 3:5)
mosaicplot(tabla_2, col = 3:5)

par(mfrow = c(1, 1))

#Si todos los cuadros en todas las categorías 
#tienen la misma área estamos ante una señal 
#de independencia.

#Medidas de asociación en R
#Coeficiente Chi-cuadrado en R
#cuanto mayor sea el valor de $ ^ 2$, mayor 
#será la asociación entre las variables
#no está acotada entre 0 y 1
chi <- chisq.test(tabla)
chi$statistic

#Coeficiente de contingencia
Contingency <- function(x) {
  chi <- chisq.test(x)
  unname(sqrt(chi$statistic / (chi$statistic + sum(x))))
}
Contingency(tabla) # 0.4264014

#Una alternativa es usar 
#la función ContCoef del paquete DescTools
install.packages("DescTools")
library(DescTools)

ContCoef(tabla) # 0.4264014

#Coeficientes Phi y V de Cramer
# Coeficiente Phi
PhiCoef <- function(x){
  unname(sqrt(chisq.test(x)$statistic / sum(x)))
}

# Coeficiente V de Cramer
V <- function(x) {
  unname(sqrt(chisq.test(x)$statistic / (sum(x) * (min(dim(x)) - 1))))
}
PhiCoef(tabla) # 0.4714045
V(tabla)   # 0.4714045

# install.packages("DescTools")
library(DescTools)

Phi(tabla) # 0.4714045
CramerV(tabla) # 0.4714045

#calcular varias medidas de asociación en R
#al mismo tiempo con la función assocstats
#de la biblioteca vcd.
 install.packages("vcd")
library(vcd)

assocstats(tabla)

installed.packages()