#Lectura de archivos en R
#Leer un archivo CSV básico
datos <- read.csv("Prueba.csv", header = TRUE, sep= ",", stringsAsFactors =FALSE)

#Leer un archivo Excel
library(readxl)
#Leer la primera hoja de un archivo excel
datos_excel <- read_excel("Prueba.xlsx", sheet = 1)

#Leer un archivo JSON

library(jsonlite)
datos_json <-fromJSON ("datos.json")

##Lectura directa desde url
url<-"https://"

##
library (jsonlite)
url<- "https//:"
respuesta <- fromJSON(url)

##Para más controñ clave API, manejar paginación

library(httr)
res <- GET ("https:",query = list(anio = 2025, api_key = "MI_CLAVE"))
datos_api <- content(res, as = "text") # obtener contenido como texto JSON
datos_lista <- fromJSON (datos_api) # parsear JSON a lista/data frame


#Conectarse a una base de datos
#Instalar el conector si no lo tenemos
install.packages("RMySQL")

library (RMySQL)
#Establecer la conexión:
con <- dbConnect(RMySQL::MySQL(),
    dbname= "HIS_Hospital",
    host= "servidor.hospital.org", # puede ser "Localhost" o una IP
    port = 3306,                   # puerto MySQL por defecto
    user = "analista_saliud",      # nombre de usuario
    password = "mi_contrase\u00f1a_segura") #contraseña

#Verificar que estamos conectados listando tablas disponibles:
dbListTables(con)
#Supongamos que entre las tablas listadas esta "Pacientes"


#Consulta filtrada usando dbGetQuery
consulta <- "SELECT ID, Nombre, Edad, Diagnostico
FROM Pacientes
WHERE Sexo = 'F' AND Edad < 50"
pacientes_f <- dbGetQuery (con, consulta)

#Desconectar
dbDisconnect(con)

library (RSQLite)

#Conexión a un arcivo SQLite existente
con_sqlite <- dbConnect (RSQLite::SQLite(), "hospital.db")

#Listar tablas en la base de datos SQLite
dbListTables(con_sqlite)
#(imaginamos que aparece "Ingresos" en la lista)

#Desconectar al terminar
dbDisconnect(con_sqlite)

#Ejemplo de consulta
consulta_sql <- "
SELECT Servicio, COUNT (*) AS ingresos, AVG (DiasEstancia) AS estancia_promedio
FROM Ingresos
WHERE AltaViva = 1
GROUP BY Servicios;
"
estancias <- dbGetQuery(con_sqlite, consulta_sql)