# ==============================================================================
# ENCUENTRA EL ERROR - DÍA 1 (versión SOLUCIONES)
# Curso: Introducción a la programación y análisis de datos en R (v2026.2)
# Filip Andras - CIMCYC, Universidad de Granada
#
# Cada problema tiene código que NO hace lo que queremos. A veces R da un
# error, a veces solo un aviso, y a veces no dice nada pero el resultado es
# incorrecto: estos últimos son los más peligrosos, porque solo los detecta
# quien comprueba el resultado.
#
# Este script tiene errores A PROPÓSITO: no lo ejecutes entero (Source).
#
# Cómo usar este script:
#   1. Intenta encontrar el error antes de leer la explicación.
#   2. Ejecuta el código línea a línea (Ctrl/Cmd + Enter) y compara.
# ==============================================================================

# --- Paquetes -----------------------------------------------------------------
# Instalar solo la primera vez (quita el # para ejecutarlo):
# install.packages(c("tidyverse", "here"))

library(tidyverse)   # read_csv(), ...
library(here)        # rutas desde la raíz del proyecto: here("data", "raw_data", ...)


# ==============================================================================
# BLOQUE 2: calculadora, variables, tipos de datos, vectores, NA e indexación
# ==============================================================================

## PROBLEMA 1 ----
# Queremos: redondear 3.14159 a dos decimales.
# Qué pasa: da error

Round(3.14159, 2)

# Qué falla:
# R distingue mayúsculas de minúsculas: la función se llama round(), en
# minúscula. R avisa de que no encuentra ninguna función llamada Round.

# Corrección:
round(3.14159, 2)

## PROBLEMA 2 ----
# Queremos: calcular el doble de la puntuación total.
# Qué pasa: da error

puntuacion_total <- 18
puntuacion_totl * 2

# Qué falla:
# Hay una errata: el objeto se llama puntuacion_total y en la segunda línea
# pone puntuacion_totl. R no encuentra ningún objeto con ese nombre.
# Truco: escribe las primeras letras y pulsa Tab para que RStudio lo complete.

# Corrección:
puntuacion_total <- 18
puntuacion_total * 2

## PROBLEMA 3 ----
# Queremos: comprobar si el peso es 65 (que R responda TRUE o FALSE).
# Qué pasa: no da error, pero el resultado no es el que queremos

peso <- 70
peso = 65
peso

# Qué falla:
# = asigna (igual que <-), no compara: ahora peso vale 65 y hemos perdido
# el 70 sin ningún aviso. Para comparar se usa ==.

# Corrección:
peso <- 70
peso == 65

## PROBLEMA 4 ----
# Queremos: sumar un año a la edad.
# Qué pasa: da error

edad <- "34"
edad + 1

# Qué falla:
# Las comillas convierten 34 en texto (character), y R no puede sumar texto.
# Compruébalo con class(edad).

# Corrección:
edad <- 34
edad + 1

## PROBLEMA 5 ----
# Queremos: guardar el nombre de una paciente en la variable `nombre`.
# Qué pasa: da error

nombre <- Ana

# Qué falla:
# Sin comillas, R busca un objeto llamado Ana, que no existe. El texto va
# siempre entre comillas.

# Corrección:
nombre <- "Ana"
nombre

# Para los tres problemas siguientes, ejecuta primero esto (está bien):

bai <- c(12, NA, 28, 7, 45)

## PROBLEMA 6 ----
# Queremos: contar cuántos pacientes tienen una puntuación BAI mayor de 20.
# Qué pasa: no da error, pero el resultado no es el que queremos

sum(bai > 20)

# Qué falla:
# Para el valor ausente, bai > 20 da NA, y el NA se contagia a sum().
# Hay que pedir que ignore los NA con na.rm = TRUE.

# Corrección:
sum(bai > 20, na.rm = TRUE)

## PROBLEMA 7 ----
# Queremos: quedarnos solo con las puntuaciones mayores de 20.
# Qué pasa: no da error, pero el resultado no es el que queremos

bai[bai > 20]

# Qué falla:
# El NA da NA en la condición, y los corchetes devuelven un NA en esa
# posición: el resultado tiene un valor que no es mayor de 20. Hay que
# excluir los ausentes con !is.na().

# Corrección:
bai[bai > 20 & !is.na(bai)]

## PROBLEMA 8 ----
# Queremos: el primer y el tercer valor de `bai`.
# Qué pasa: da error

bai[1, 3]

# Qué falla:
# Un vector tiene una sola dimensión: [1, 3] pide la fila 1 y la columna 3,
# que no existen. Varias posiciones se juntan con c().

# Corrección:
bai[c(1, 3)]

## PROBLEMA 9 ----
# Queremos: la media de 12, 28 y 7 (debería ser 15.67).
# Qué pasa: no da error, pero el resultado no es el que queremos

mean(12, 28, 7)

# Qué falla:
# mean() espera UN vector con los datos. Toma solo el 12 como datos, y el 28
# y el 7 los interpreta como valores de otros argumentos de la función.
# Devuelve 12 sin avisar. Los valores se juntan en un vector con c().

# Corrección:
mean(c(12, 28, 7))

## PROBLEMA 10 ----
# Queremos: la mediana de 12, 28 y 100 (debería ser 28).
# Qué pasa: no da error, pero el resultado no es el que queremos

puntuaciones <- c(12, 28, "100")
median(puntuaciones)

# Qué falla:
# Un vector solo puede tener un tipo de dato: basta un valor entre comillas
# para que c() convierta TODO el vector en texto (character). median()
# ordena entonces como texto ("100" va antes que "12") y devuelve "12"
# entre comillas, sin avisar. Compruébalo con class(puntuaciones).

# Corrección:
puntuaciones <- c(12, 28, 100)
median(puntuaciones)


# ==============================================================================
# BLOQUE 3: data frames, paquetes, importar datos, exploración inicial
# ==============================================================================

# Para los dos problemas siguientes, ejecuta primero esto (está bien):

pacientes <- data.frame(
  id    = c(1, 2, 3, 4),
  grupo = c("CBT", "placebo", "CBT", "placebo"),
  edad  = c(34, 28, 45, 31),
  bai   = c(28, 14, 35, 19)
)

## PROBLEMA 11 ----
# Queremos: la edad media de los pacientes.
# Qué pasa: da un aviso (warning)

mean(pacientes$Edad)

# Qué falla:
# La columna se llama edad, en minúscula. Con $ y un nombre que no existe
# R no da error: devuelve NULL (nada), y mean() avisa y devuelve NA.
# Comprueba los nombres con names(pacientes).

# Corrección:
mean(pacientes$edad)

## PROBLEMA 12 ----
# Queremos: las filas de los pacientes con BAI de 26 o más.
# Qué pasa: no da error, pero el resultado no es el que queremos

pacientes[pacientes$bai >= 26]

# Qué falla:
# En un data frame los corchetes llevan [filas, columnas]. Sin la coma, R
# usa la condición (TRUE, FALSE, TRUE, FALSE) para elegir COLUMNAS: devuelve
# las columnas 1 y 3 (id y edad) de todos los pacientes, sin avisar. Con la
# coma, y la parte de las columnas vacía, elegimos filas y nos quedamos con
# todas las columnas.

# Corrección:
pacientes[pacientes$bai >= 26, ]

## PROBLEMA 13 ----
# Queremos: un data frame con 4 pacientes.
# Qué pasa: da error

pacientes2 <- data.frame(
  id    = c(1, 2, 3, 4),
  grupo = c("CBT", "placebo", "CBT"),
  edad  = c(34, 28, 45, 31)
)

# Qué falla:
# La columna grupo tiene 3 valores y las demás 4. Todas las columnas de un
# data frame deben tener la misma longitud.

# Corrección:
pacientes2 <- data.frame(
  id    = c(1, 2, 3, 4),
  grupo = c("CBT", "placebo", "CBT", "placebo"),
  edad  = c(34, 28, 45, 31)
)
pacientes2

## PROBLEMA 14 ----
# Queremos: leer el archivo data_gad.csv.
# Qué pasa: da error

gad <- read_csv(here("data", "data_gad.csv"))

# Qué falla:
# Falta la carpeta raw_data: el archivo está en data/raw_data/. here()
# construye la ruta carpeta a carpeta desde la raíz del proyecto (exercises/).

# Corrección:
gad <- read_csv(here("data", "raw_data", "data_gad.csv"))

## PROBLEMA 15 ----
# Queremos: la puntuación GAD-7 media antes del tratamiento (`gad_pre`), con
#   el `gad` cargado en el problema anterior (ya corregido).
# Qué pasa: da un aviso (warning)

mean(gad$gad_pre, na.rm = TRUE)

# Qué falla:
# Un paciente tiene "N/A" en gad_pre. read_csv() no lo reconoce como valor
# ausente y lee toda la columna como texto (glimpse(gad) muestra <chr>).
# na.rm = TRUE no ayuda, porque el problema es el tipo. Hay que decirle a
# read_csv() qué valores significan ausente con el argumento na.

# Corrección:
gad <- read_csv(here("data", "raw_data", "data_gad.csv"), na = c("N/A", "NA"))
mean(gad$gad_pre, na.rm = TRUE)

# ==============================================================================
sessionInfo()
