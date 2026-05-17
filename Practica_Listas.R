#a) Crear la lista hospital 
hospital <- list (
  camas = c(10, 5, 8),
  especialidades = factor (c("Pediatría", "Cirugía", "Medicina Interna", "Ginecología")),
  ambulancias = 3,
  personal = data.frame(
    Nombre = c("Dr.Pérez","Dra.Gómez", "Dr.Ramírez"),
    Especialidad = (c("Pediatría", "Cirugía", "Medicina Interna"))
  )
)

#b) Imprimir la lista completa
print(hospital)

#C)Extraer especialidad del segundo doctor
hospital$personal$Especialidad [2]

#d) Añadir nombre del hospital
hospital$nombre_hospital <- "Hospital San Salud"
print (hospital)