#Tablas de contigencia
fumador <- c(rep("Sí", 50), rep("No", 50))
enfermo <- c(rep(c("Sí","No"), times= c(20, 30)),
            rep(c("Sí","No"), times =c(5, 45)))
                 
tabla_cont <- table (Fumador=fumador, Enfermedad=enfermo)
tabla_cont

#CHI CUADRADO
chisq_result <- chisq.test(tabla_cont)
chisq_result
#estadistico= X-squered/grados de libertas=df, p-value

tabla_vacuna <- matrix(c(15,135, 50,150), nrow = 2, byron = TRUE)
chisq.test(tabla_vacuna)

#Ejercicio 3 p.101
observados <- c(O = 70, A=80, B=30, AB=20)
esperados <- c(0.40, 0.40, 0.15, 0.05) * 200 #vector de expectativas
chisq.test(observados, p = c(0.40, 0.40, 0.15, 0.05))

#Respuesta: La prueba chi-cuadrado de bondad de ajuste sugiere que la 
#distribución de grupos sanguíneos en nuestros pacientes difiere de la de la 
#población general (χ²≈11.3, df=3, p≈0.01). En particular, se observaron más 
#pacientes del grupo AB de lo esperado. 