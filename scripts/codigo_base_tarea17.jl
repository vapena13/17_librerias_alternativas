# Tarea 17 - Librerías Alternativas y Ecosistemas Secundarios
# Estudiante: Viviana Andrea Peña Gonzalez

using LibGEOS
using GeoTables
using Meshes
using DataFrames

# ------------------------------------------------------------
# 1. Geometría básica con LibGEOS
# ------------------------------------------------------------
plaza_bolivar = LibGEOS.readgeom("POINT (-74.076 4.598)")
println("Tipo de geometría: ", typeof(plaza_bolivar))

# Buffer matemático. Nota: si las coordenadas están en grados, la distancia también queda en grados.
buffer_plaza = LibGEOS.buffer(plaza_bolivar, 0.005)
println("Área euclidiana calculada por GEOS: ", LibGEOS.area(buffer_plaza))

# ------------------------------------------------------------
# 2. Tabla espacial con GeoTables y Meshes
# ------------------------------------------------------------
df = DataFrame(
    Ciudad = ["Bogotá", "Medellín", "Cali"],
    Pob_Millones = [7.9, 2.5, 2.2]
)

puntos = [
    Meshes.Point(-74.08, 4.60),
    Meshes.Point(-75.56, 6.25),
    Meshes.Point(-76.52, 3.42)
]

gt = georef(df, puntos)

println("--- Tabla espacial GeoTable ---")
println(gt)

println("--- Atributos ---")
println(values(gt))
