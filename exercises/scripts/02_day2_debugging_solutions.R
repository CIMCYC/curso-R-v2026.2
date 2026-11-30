# ==============================================================================
# ENCUENTRA EL ERROR - DÍA 2 (versión SOLUCIONES)
# Curso: Introducción a la programación y análisis de datos en R (v2026.2)
# Filip Andras - CIMCYC, Universidad de Granada
#
# Código con el pipe, los verbos de dplyr y los joins que NO hace lo que
# queremos. A veces R da un error, a veces solo un aviso, y a veces no dice
# nada pero el resultado es incorrecto: estos últimos son los más peligrosos,
# porque solo los detecta quien comprueba el resultado.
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

library(tidyverse)   # read_csv(), el pipe |>, dplyr
library(here)        # rutas desde la raíz del proyecto

# --- Datos (esto está bien) ---------------------------------------------------
data_trial    <- read_csv(here("data", "raw_data",
                               "data_clinical_trial.csv"))
data_followup <- read_csv(here("data", "raw_data",
                               "data_clinical_trial_followup.csv"))
data_sites    <- read_csv(here("data", "raw_data", "data_sites.csv"))

## PROBLEMA 1 ----
# Queremos: quedarnos con los pacientes del grupo CBT.
# Qué pasa: da error

pacientes_cbt <- data_trial |>
  filter(group = "CBT")

# Qué falla:
# Dentro de filter() la condición se escribe con ==, que compara. Con un solo
# = R entiende que estamos dando un argumento llamado group, y dplyr lo
# detecta: el propio mensaje de error dice que probablemente queríamos ==.

# Corrección:
pacientes_cbt <- data_trial |>
  filter(group == "CBT")
nrow(pacientes_cbt)

## PROBLEMA 2 ----
# Queremos: quedarnos con los pacientes de más de 50 años y ordenarlos por
#   edad.
# Qué pasa: da error

mayores <- data_trial |>
  filter(age > 50 |>
  arrange(desc(age))

# Qué falla:
# Falta el paréntesis que cierra filter(age > 50). Al ejecutar la línea, la
# consola se queda esperando con un + (R cree que la orden no ha terminado).
# Pulsa Esc en la consola para cancelar, y mira el margen del editor: RStudio
# marca la línea con un círculo rojo con una x porque ya sabe que falta algo.

# Corrección:
mayores <- data_trial |>
  filter(age > 50) |>
  arrange(desc(age))
head(mayores)

## PROBLEMA 3 ----
# Queremos: calcular el cambio en ansiedad (post - pre) y el cambio en
#   porcentaje del valor inicial.
# Qué pasa: da error

cambios <- data_trial |>
  mutate(cambio_pct = cambio / anxiety_pre * 100,
         cambio     = anxiety_post - anxiety_pre)

# Qué falla:
# mutate() crea las columnas en el orden en que se escriben. Cuando calcula
# cambio_pct, la columna cambio todavía no existe (se crea en la línea
# siguiente). Dentro de un mismo mutate() se puede usar una columna nueva solo
# DESPUÉS de crearla.

# Corrección:
cambios <- data_trial |>
  mutate(cambio     = anxiety_post - anxiety_pre,
         cambio_pct = cambio / anxiety_pre * 100)
head(cambios)

## PROBLEMA 4 ----
# Queremos: unir los datos del ensayo con los del seguimiento a los 3 meses.
# Qué pasa: da error

datos_completos <- left_join(data_trial, data_followup, by = "patient")

# Qué falla:
# La columna que identifica al paciente se llama patient_id en las dos tablas,
# no patient. El mensaje lo dice: la columna del by tiene que existir en ambas
# tablas. Comprueba los nombres con names(data_trial) y names(data_followup).

# Corrección:
datos_completos <- left_join(data_trial, data_followup, by = "patient_id")
ncol(datos_completos)

## PROBLEMA 5 ----
# Queremos: añadir la columna cambio a data_trial y calcular su media.
# Qué pasa: da un aviso (warning)

data_trial |>
  mutate(cambio = anxiety_post - anxiety_pre)

mean(data_trial$cambio)

# Qué falla:
# El pipe calcula la columna y la MUESTRA en la consola, pero no la guarda:
# data_trial sigue igual que antes, sin cambio. Por eso data_trial$cambio es
# NULL y mean() avisa y devuelve NA. Para quedarnos con el resultado hay que
# asignarlo con <-.

# Corrección:
data_trial <- data_trial |>
  mutate(cambio = anxiety_post - anxiety_pre)

mean(data_trial$cambio)

## PROBLEMA 6 ----
# Queremos: clasificar la ansiedad después del tratamiento en alta (15 o más),
#   moderada (de 10 a 15) y baja (menos de 10).
# Qué pasa: no da error, pero el resultado no es el que queremos

data_trial <- data_trial |>
  mutate(gravedad_post = case_when(anxiety_post >= 15 ~ "alta",
                                   anxiety_post >= 10 ~ "moderada"))

count(data_trial, gravedad_post)

# Qué falla:
# case_when() pone NA a todo lo que no cumple ninguna condición: los pacientes
# con menos de 10 no son baja, son NA, y R no avisa. Falta el caso por
# defecto, que recoge lo que queda: .default = "baja" (o TRUE ~ "baja").

# Corrección:
data_trial <- data_trial |>
  mutate(gravedad_post = case_when(anxiety_post >= 15 ~ "alta",
                                   anxiety_post >= 10 ~ "moderada",
                                   .default = "baja"))

count(data_trial, gravedad_post)

# ==============================================================================
sessionInfo()
