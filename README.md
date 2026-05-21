# 📊 Dashboard de Recursos Humanos com PostgreSQL e Power BI

Projeto de análise de dados desenvolvido para acompanhar indicadores de Recursos Humanos, utilizando **PostgreSQL** como banco de dados relacional e **Power BI** para criação dos dashboards interativos.

O objetivo do projeto é simular um ambiente corporativo de RH, permitindo analisar colaboradores ativos, desligamentos, turnover, absenteísmo, horas extras, salários e desempenho por departamento.

---

## 🧠 Objetivo do Projeto

Criar um dashboard de RH para apoiar a tomada de decisão da gestão, com indicadores claros sobre:

- Quantidade de colaboradores
- Colaboradores ativos e desligados
- Taxa de turnover
- Média salarial
- Desempenho médio
- Faltas, atrasos e horas extras
- Desligamentos por tipo, motivo e departamento
- Salários e desempenho por área/cargo

---

## 🛠️ Ferramentas Utilizadas

- **PostgreSQL** — banco de dados relacional
- **pgAdmin** — administração e criação do banco
- **Power BI Desktop** — criação do dashboard
- **SQL** — criação das tabelas, inserts e views
- **DAX** — criação de medidas e KPIs

---

## 🗄️ Banco de Dados

Nome do banco utilizado:

```sql
dashboard_rh
```

O banco foi estruturado com tabelas relacionais para representar um cenário de Recursos Humanos.

### Tabelas criadas

| Tabela | Descrição |
|---|---|
| `departamentos` | Cadastro dos departamentos da empresa |
| `cargos` | Cadastro dos cargos e níveis |
| `colaboradores` | Informações dos colaboradores |
| `salarios` | Histórico salarial dos colaboradores |
| `frequencia` | Registros de faltas, atrasos e horas extras |
| `desempenho` | Avaliações de desempenho |
| `desligamentos` | Informações sobre colaboradores desligados |

---

## 🔗 Modelo Relacional

Relacionamentos principais:

```text
departamentos 1:N colaboradores
cargos 1:N colaboradores
colaboradores 1:N salarios
colaboradores 1:N frequencia
colaboradores 1:N desempenho
colaboradores 1:N desligamentos
```

No Power BI, o modelo foi trabalhado principalmente com as views:

```text
vw_colaboradores_rh
vw_frequencia_rh
vw_desempenho_rh
vw_desligamentos_rh
```

Relacionamentos no Power BI:

```text
vw_colaboradores_rh[id_colaborador] 1:N vw_frequencia_rh[id_colaborador]
vw_colaboradores_rh[id_colaborador] 1:N vw_desempenho_rh[id_colaborador]
vw_colaboradores_rh[id_colaborador] 1:N vw_desligamentos_rh[id_colaborador]
```

---

## 🧾 Script do Banco de Dados

O script completo para criação do banco, tabelas, inserts e views está no arquivo:

```text
banco_de_dados.sql
```

Para executar:

1. Abra o **pgAdmin**
2. Crie o banco `dashboard_rh`
3. Abra o **Query Tool**
4. Cole ou importe o arquivo `banco_de_dados.sql`
5. Execute o script

---

## 📌 Views Criadas

### `vw_colaboradores_rh`

View principal com dados dos colaboradores, departamento, cargo e salário.

### `vw_frequencia_rh`

View com registros de faltas, atrasos e horas extras por colaborador.

### `vw_desempenho_rh`

View com as avaliações de desempenho por colaborador.

### `vw_desligamentos_rh`

View com dados dos colaboradores desligados, motivo e tipo de desligamento.

---

## 📊 Páginas do Dashboard

O dashboard foi dividido em 4 páginas principais:

### 1. Visão Geral RH

Página principal com resumo dos indicadores de RH.

Indicadores:

- Total de colaboradores
- Colaboradores ativos
- Total de desligados
- Turnover %
- Média salarial
- Média de desempenho

Gráficos:

- Colaboradores por departamento
- Distribuição por status
- Colaboradores por cargo
- Colaboradores por gênero

---

### 2. Turnover e Desligamentos

Página focada na análise de saídas de colaboradores.

Indicadores:

- Total de desligamentos
- Turnover %
- Desligamentos voluntários
- Desligamentos involuntários

Gráficos:

- Desligamentos por tipo
- Desligamentos por motivo
- Desligamentos por departamento
- Tabela de colaboradores desligados

---

### 3. Frequência e Absenteísmo

Página focada em faltas, atrasos e horas extras.

Indicadores:

- Total de faltas
- Total de atrasos em minutos
- Média de atrasos
- Total de horas extras

Gráficos:

- Faltas por departamento
- Atrasos por departamento
- Horas extras por colaborador
- Tabela de registros de frequência

---

### 4. Desempenho e Salários

Página focada em análise de remuneração e avaliação.

Indicadores:

- Média de desempenho
- Média salarial
- Maior salário
- Menor salário

Gráficos:

- Desempenho médio por departamento
- Salário médio por departamento
- Salário médio por cargo
- Ranking de desempenho por colaborador
- Tabela de colaboradores, cargos, salários e notas

---

## 🧮 Medidas DAX Utilizadas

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

---

## 📈 Principais Indicadores

| Indicador | Resultado |
|---|---:|
| Total de colaboradores | 20 |
| Colaboradores ativos | 18 |
| Total de desligados | 2 |
| Turnover | 10,00% |
| Média salarial | R$ 3.800,00 |
| Média de desempenho | 8,37 |
| Total de faltas | 7 |
| Total de atrasos | 314 min |
| Total de horas extras | 49 h |

---

## 🎨 Design do Dashboard

O layout foi pensado para ter aparência corporativa, com:

- Fundo claro
- Cards brancos
- Bordas azul escuro
- Gráficos em azul
- Títulos padronizados
- Organização por páginas temáticas

Paleta sugerida:

```text
Azul escuro: #0F4C81
Azul médio: #1E88E5
Cinza claro: #F4F6F8
Branco: #FFFFFF
Preto texto: #222222
```

---

## 🚀 Como Executar o Projeto

### 1. Criar o banco no PostgreSQL

```sql
CREATE DATABASE dashboard_rh;
```

### 2. Executar o script SQL

Execute o arquivo:

```text
banco_de_dados.sql
```

### 3. Abrir o Power BI

No Power BI Desktop:

```text
Página Inicial → Obter Dados → Banco de dados PostgreSQL
```

Preencha:

```text
Servidor: localhost
Banco de dados: dashboard_rh
```

Depois selecione as views:

```text
vw_colaboradores_rh
vw_frequencia_rh
vw_desempenho_rh
vw_desligamentos_rh
```

### 4. Criar os relacionamentos

Relacionar as views pelo campo:

```text
id_colaborador
```

### 5. Criar as medidas DAX

Criar as medidas listadas na seção **Medidas DAX Utilizadas**.

### 6. Montar o dashboard

Criar as 4 páginas:

```text
Visão Geral RH
Turnover e Desligamentos
Frequência e Absenteísmo
Desempenho e Salários
```

---

## 📁 Estrutura do Repositório

```text
dashboard-rh-postgresql-powerbi/
│
├── README.md
├── banco_de_dados.sql
├── medidas_dax.md
├── consultas_sql.md
└── imagens/
    ├── visao-geral-rh.png
    ├── turnover-desligamentos.png
    ├── frequencia-absenteismo.png
    └── desempenho-salarios.png
```

---

## 💡 Aprendizados do Projeto

Neste projeto foram aplicados conceitos importantes para a área de dados:

- Criação de banco relacional no PostgreSQL
- Modelagem de tabelas para análise de RH
- Criação de relacionamentos entre entidades
- Criação de views SQL para consumo no Power BI
- Conexão entre PostgreSQL e Power BI
- Criação de medidas DAX
- Construção de KPIs e gráficos
- Storytelling com dados para gestão

---

## 👩‍💻 Sobre o Projeto

Este projeto foi desenvolvido como parte do meu portfólio de dados, com foco em demonstrar habilidades em **SQL, PostgreSQL, Power BI, DAX e análise de indicadores corporativos**.

---

## 📌 Status do Projeto

✅ Banco de dados criado  
✅ Dados fictícios inseridos  
✅ Views SQL criadas  
✅ Dashboard desenvolvido no Power BI  
✅ README documentado  
✅ Projeto pronto para portfólio  

---

## 📎 Observação

Os dados utilizados neste projeto são fictícios e foram criados apenas para fins educacionais e de portfólio.
