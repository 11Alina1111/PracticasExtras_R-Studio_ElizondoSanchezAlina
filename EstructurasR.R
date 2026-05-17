#Estructuras de programación en R

#Ejercicio IMC
# 1. Definir el dataframe de pacientes con datos simulados:
pacientes <- data.frame(
  id = 1:6,# seis id pacientes
  peso = c(50,60,85,72,100,50), # en Kg
  altura = c(1.70, 1.65, 1.75, 1.60, 1.80, 1.55) # en metros
)
pacientes # mostrar

#2. Calcular IMC y clasificación para cada paciente usando un bucle
pacientes$imc <- NA #crear columna vacía para IMC
pacientes$clasificacion <- NA # crear columna vacía para categoría IMC

for (i in 1:nrow(pacientes)){ #Iterar por el índice de fila
  #Calcular IMC del paciente i
  imc_i <- pacientes$peso [i] / (pacientes$altura[i]^2)
  pacientes$imc[i] <- imc_i #almacenar IMC calculado
  
  #Determinar categoría según el valor de imc_i usando condicionales
  if(imc_i < 18.5){
    pacientes$clasificacion [i]<- "Bajo peso"
  }else if (imc_i < 25){
    pacientes$clasificacion[i] <- "Normal"
  }else if (imc_i < 30 ){
    pacientes$clasificacion[i] <- "Sobrepeso"
  }else {
    pacientes$clasificacion[i]<- "Obesidad"
  }
}

#Redondear la columna IMC a dos decimales para presentar
pacientes$imc <- round(pacientes$imc, 2)
pacientes #visualizar resultados


pacientes$imc <- pacientes$peso / (pacientes$altura^2)