#Ejemplo de uso de una fucnión predefinida
numero <- 3.14159
round(numero) # Redondea al entero
round(numero, digits = 2 ) #Define el número de decimales en el redondeo

# Definición de una función para convertir colesterol de mg/dL a mmol/L
convertir_colesterol <- function (col_mg){
col_mmol <- col_mg * 0.02586
return (col_mmol)
}

#Uso de la función con un valor de ejemplo:
valor_mg <- 200
valor_mmol <- convertir_colesterol (valor_mg)
print (valor_mmol)

install.packages("readxl") #Instala el paquete
library(readxl) #Carga el paquete en la sección actual

#Calcular IMC
calcular_bmi <- function (peso, altura){
  imc <- peso /(altura^2)
  return(imc)
}

#Prueba #1
resultado_imc <- calcular_bmi (70, 1.75)
print("El IMC es de ")
print (round(resultado_imc))

#Prueba #2
resultado_imc <- calcular_bmi (52, 1.65)
cat("El IMC es de", round(resultado_imc))


#Convertir temperaturas de grados Celsius a Fahrenheit
celsius_a_fahr <- function(temp_c){
  temp_f <- temp_c * 9/5 +32
  return (temp_f)
}

#Convertir 37 °C a Fahrenheit
celsius <- 37
fahrenheit <- celsius_a_fahr(celsius)
cat(celsius, "C° equivale a", fahrenheit, "F°/n")