#Transformaciones de datos
#Vector de fechas de nacimiento en formato "dia/mes/año" convertir a date
fechas_texto <- c("13/05/1980", "28/11/1995","07/01/2003")
fechas <- as.Date (fechas_texto, format = "%d/%m/%Y")
fechas

fechas_visita <- c("13/05/1980", "28/11/1995","07/01/2003")
fechas_visita_date <- as.Date (fechas_visita_date, format = "%d/%m/%Y")
fechas_visita_date

#Intervalo entre primera y última
intervalo_dias <- fechas_visita_date[3] - fechas_visita_date[1]
intervalo_dias
as.numeric(intervalo_dias, units = "days")

#Fechas con hora(DataTime)
fechas_hora_txt <- "2024-12-31 23:45:00"
fecha_hora <- as.POSIXct (fechas_hora_txt, format= "%Y/%m/%d %H:%M:%S")
fecha_hora

#Ejemplo: Un vector sexo_cod <- c(1,1,2,2,2,1) donde 1=M, 2=F
sexo_cod <- c(1,1,2,2,2,1)
sexo_factor <-factor (sexo_cod, levels = c(1,2), labels =c("Masculino", "Femenino"))
sexo_factor

#En un sistema se exporta el sexo como M y F, al importarlo en R se decide usar etiquetas completas
#Convertir
datos$Sexo <-factor (datos$Sexo, levels = c("M", "F"), labels =c("Masculino", "Femenino"))


#Transformaciones matematicas
datos$logValor <-(datos$Valor)

#Transformaciones de date frame
pacientes <- raw_pacientes # hacemos una copia para no alterar el original sin backup

#Convertir fechas de texto a Date
pacientes$f_ingreso <- as.Data(pacientes$f_ingreso, format,"%d-%m-%Y")
pacientes$f_alta <- as.Date(pacientes$f_alta, format ="%d-%m-%Y")

#Calcular duración de la estancia en días
pacientes$dias_estancia <- as.numeric (pacientes$f_alta - pacientes$f_ingreso, units= "days")

#Recodificar sexo
pacientes$Sexo <- factor(pacientes$sex_code, levels = c(1,2), labels =c("Masculino", "Femenino"))

#Eliminar o dejar de usar la columna codificada original
pacientes$sex_code <- NULL #Eliminamos la columna que ya no hace falta

#Revisar estructura después de transformaciones
str(pacientes)


#Convertir en numérico y limpiar columna

#Suponemos que datos_lab$Resultado es caracter inicialmente
datos_lab$Resultado_limpio <- ifelse(datos$Resultado == "<5", 5, datos_lab$Resultado)
datos_lab$Resultado_limpio <- as.numeric(datos_lab$Resultado_limpio)