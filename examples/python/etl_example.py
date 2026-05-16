"""Ejemplo simple de proceso ETL en Python para BI."""

import pandas as pd

# Extracción: carga de datos desde CSV
sales = pd.read_csv('data/sales.csv')
customers = pd.read_csv('data/customers.csv')

# Transformación: limpiar y agregar columnas clave
sales['sale_date'] = pd.to_datetime(sales['sale_date'])
sales = sales[sales['amount'] > 0]

summary = (
    sales
    .groupby(['customer_id', sales['sale_date'].dt.to_period('M')])
    .agg(total_revenue=('amount', 'sum'), total_units=('quantity', 'sum'))
    .reset_index()
)
summary['sale_month'] = summary['sale_date'].dt.to_timestamp()

# Unión con datos de cliente
result = summary.merge(customers[['customer_id', 'customer_name', 'segment']], on='customer_id', how='left')

# Carga: exportar resultado para análisis
result.to_csv('output/bi_sales_summary.csv', index=False)

print('ETL completado: archivo generado en output/bi_sales_summary.csv')
