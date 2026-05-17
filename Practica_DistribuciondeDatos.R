#Distribución de datos
set.seed(123)
datos <- rlnorm(100, meanlog = 2, sdlog = 0.8) #Distribución lognormal
hist (datos, main = "Distribución original", xlab ="Valor")

log_datos <- log10 (datos)
hist (log_datos, main = "Distribución tras log10", xlab(Valor)")

mean (datos); median (datos)
mean (log_datos); median (log_datos)

#Shapiro-Wilk
shapiro.test(datos)
shapiro.test(log_datos)