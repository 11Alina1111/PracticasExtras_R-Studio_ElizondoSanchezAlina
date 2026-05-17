install.packages("ggplot2")
library(ggplot2)

#Gráfico de dispersión
#Simulación de datos
set.seed(123)
edad <- sample(30:80, 50, replace = TRUE)
presion <- round(100 + 0.5 * edad + rnorm(50, 0,10),1) #Preisón aumentada con edad + ruido

#Gráfico de dispersión básico
plot (edad, presion, main = "Edad vr Presión Sistólica",
      xlab = "Edad(años)", ylab ="Presión Sistólica (mmHg)",
      pch = 19, col ="blue")

#Interpretación
#Al observar el gráfico, se ve una **correlación positiva moderada**:
# a mayor edad, tiende a haber una mayor presión sistólica

#Agregar variable sexo
sexo <- sample(c("M", "F"), 50, replace = TRUE)

#Gráfico en base R
plot (edad, presion, col = ifelse(sexo == "M", "blue", "red"),
        pch = 19, main = "Edad vr Presión Sistólica por Sexo",
        xlab = "Edad", ylab = "Presión Sistólica")
legend("bottomright", legend = c("Hombre","Mujer"),
col = c("blue", "red"), pch =19)

#Creación de un boxplot(caja de bigotes)
#Crear datos simulados
set.seed(456)
actividad <- rep(c("Sedentario", "Moderado", "Activo"), each = 10)
IMC <- c(rnorm(10,30,2), #Sedentario
         rnorm(10, 25,2), #Moderado
         rnorm (10,22,2)) #Activo

#Boxplot en R base
boxplot(IMC ~ actividad, col = c("orange", "lightblue", "lightgreen"),
       main = "IMC según Nivel de Actividad Física",
       xlab = "Actividad Física", ylab = "IMC")

install.packeges(ggplot2)
#Grafico de caja de bigotes con dispersión gglot2 y jitter
#Cargar gglot2
library (ggplot2)

#Crear dataframe con datos del ejercicio 3
datos_IMC <- data.frame(Actividad = actividad, IMC = IMC)

#gglot con jitter
ggplot (datos_IMC, aes(x = Actividad, y = IMC)) +
  geom_boxplot(fill = "orange")+
  geom_jitter(width = 0.2, alpha = 0.5) +
  labs(little ="IMC por Nivel de Actividad Física",
       x="Actividad", y= "IMC")

