#a) Crear el dataframe
estudio <- data.frame(
  PacienteID =  1:5,
  Edad = c(45, 60, 33, 52, 40),
  Sexo = factor (c("M", "F", "M", "F", "M"), levels  = c ("M", "F")),
  Fumador = factor (c("Sí", "No", "No", "Sí", "No"), levels= c("No", "Sí"))
)

#b)Verificar estructura
str(estudio)

# c)Edad promedio 
mean(estudio$Edad)

#d) Tablas de frecuencia
table(estudio$Sexo)
table(estudio$Fumador)