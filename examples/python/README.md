# Ejemplo ETL en Python

Esta carpeta contiene un script de ejemplo para extraer datos de ventas y clientes, transformarlos y generar un resumen listo para análisis.

## Requisitos

- Python 3.9+ 
- pandas

## Instalación

```bash
pip install pandas
```

## Uso

1. Coloca `sales.csv` y `customers.csv` en `examples/data/`.
2. Ejecuta el script desde el directorio raíz del repositorio:

```bash
python examples/python/etl_example.py
```

3. El archivo de salida se generará en `examples/python/output/bi_sales_summary.csv` (crea esa carpeta si no existe antes de ejecutar).