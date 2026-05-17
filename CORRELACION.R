cor(datos_paciente$PresionSistolica, datos_paciente$Edad)
vars <- datos_paciente[c("Edad","PresionSistolica")]
cor(vars)

#Calculo correlación de Pearson
x <-c(80, 85, 90, 95, 100) #Presion diastólica
y <-c(70, 72, 75, 78,80) #Frecuencia cardiaca

media_x <- mean(x)
media_y <- mean(y)
desv_x <- x - media_x
desv_y <- y - x - media_y
covarianza <- sum(desv_x * desv_y)/(length (x)-1)
desv_std_x <- sd(x)
desv_std_y <- sd(y)
correlacion_manual <- covarianza /(desv_std_x * desv_std_y)

cor(x,y) # Verificaión con función de R


#Matriz de correlación
#Simulación de datos para 30 pacientess
set.seed(42)
n <- 30
datos <- data.frame(
  Altura = rnorm (n, mean = 170, sd= 10),
  Peso = rnorm (n, mean = 70, sd= 15),
  Presion = rnorm (n, mean = 120,sd= 12),
  colesterol = rnorm (n, mean = 200, sd = 30),
  trigliceridos = rnorm (n, mean = 150,sd= 35)
)

#Calcular matriz de correlaciones
matriz_cor <- cor (datos)

#Mostrar matriz
print(round(matriz_cor,2))

#Opcional: visualizar como mapa de calor
heatmap(matriz_cor, main = "Matriz de Correlación", col = topo.colors(10))