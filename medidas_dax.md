# 🧮 Medidas DAX — Dashboard RH

```DAX
Total Colaboradores = 
COUNTROWS('public vw_colaboradores_rh')
```

```DAX
Colaboradores Ativos = 
CALCULATE(
    COUNTROWS('public vw_colaboradores_rh'),
    'public vw_colaboradores_rh'[status] = "Ativo"
)
```

```DAX
Total Desligados = 
CALCULATE(
    COUNTROWS('public vw_colaboradores_rh'),
    'public vw_colaboradores_rh'[status] = "Desligado"
)
```

```DAX
Total Desligamentos = 
COUNTROWS('public vw_desligamentos_rh')
```

```DAX
Turnover % = 
DIVIDE(
    [Total Desligamentos],
    [Total Colaboradores],
    0
)
```

```DAX
Média Salarial = 
AVERAGE('public vw_colaboradores_rh'[salario])
```

```DAX
Média Desempenho = 
AVERAGE('public vw_desempenho_rh'[nota_desempenho])
```

```DAX
Total Faltas = 
SUM('public vw_frequencia_rh'[faltas])
```

```DAX
Total Atrasos Minutos = 
SUM('public vw_frequencia_rh'[atrasos_minutos])
```

```DAX
Total Horas Extras = 
SUM('public vw_frequencia_rh'[horas_extras])
```

```DAX
Média de Atrasos = 
AVERAGE('public vw_frequencia_rh'[atrasos_minutos])
```

```DAX
Média de Atrasos Formatada = 
FORMAT(
    [Média de Atrasos],
    "0.0"
) & " min"
```

```DAX
Total Horas Extras Formatado = 
FORMAT(
    [Total Horas Extras],
    "0"
) & " h"
```

```DAX
Desligamentos Voluntários = 
CALCULATE(
    COUNTROWS('public vw_desligamentos_rh'),
    'public vw_desligamentos_rh'[tipo_desligamento] = "Voluntário"
)
```

```DAX
Desligamentos Involuntários = 
CALCULATE(
    COUNTROWS('public vw_desligamentos_rh'),
    'public vw_desligamentos_rh'[tipo_desligamento] = "Involuntário"
)
```

```DAX
Maior Salário = 
MAX('public vw_colaboradores_rh'[salario])
```

```DAX
Menor Salário = 
MIN('public vw_colaboradores_rh'[salario])
```

```DAX
Maior Nota Desempenho = 
MAX('public vw_desempenho_rh'[nota_desempenho])
```

```DAX
Menor Nota Desempenho = 
MIN('public vw_desempenho_rh'[nota_desempenho])
```
