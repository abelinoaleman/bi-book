# ETL / ELT

ETL (Extract, Transform, Load) y ELT (Extract, Load, Transform) son dos patrones para mover datos desde sistemas fuente hacia el destino analítico. La elección entre uno u otro depende del volumen de datos, la capacidad de procesamiento y los requisitos del proyecto.

Proceso ETL:

1. Extraer datos desde orígenes diversos.
2. Transformarlos en una capa de staging para limpieza, normalización y enriquecimiento.
3. Cargar los datos transformados en el data warehouse.

Proceso ELT:

1. Extraer datos.
2. Cargar los datos en bruto en el destino.
3. Aplicar transformaciones dentro del almacén o motor de datos.

ETL es común cuando se necesita control estricto sobre la calidad de los datos antes de cargarlos. ELT gana terreno con plataformas modernas que pueden procesar grandes volúmenes dentro del propio almacenamiento, como data warehouses en la nube.
