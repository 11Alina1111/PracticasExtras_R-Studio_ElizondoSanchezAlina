#Practica. Temperatura
#a) Crear el vector de temperatura en C°
temperaturas <- c(36.7, 37.4, 38.0, 36.5, 39.1, 37.8)

#b)Convertir en Fahrenheit
temperaturas_F <- temperaturas * 9/5 + 32

#C) Extraer temperaturas mayores de 37°C
temperaturas_altas <-temperaturas[temperaturas> 37]

#d) Calcular temperatura promedio
promedio_temp <- mean (temperaturas)

#Mostrar resultados
temperaturas_F
temperaturas_altas
promedio_temp