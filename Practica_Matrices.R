##Manipulando matrices
#Crear la matriz de concentraciones
concentraciones <- matrix (c(5.2, 4.8, 6.1, 5.5,
                             5.5, 5.0, 6.3, 5.8,
                             5.8, 5.2, 6.5, 6.0),
                           nrow = 4 , byrow = FALSE)

# b) Asignar nombres
colnames(concentraciones)<- c(Día1, Día2, Día3)
rownames(concentraciones)<- c(Paciente1, Paciente2, Paciente3, Paciente4)


#c) Extraer fila del Paciente2 y columna Día3
concentraciones["Paciente2",]
concetraciones[,"Día3"]

#d) Calcular medias
media_por_día
media_por_paciente