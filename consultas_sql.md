# Consultas SQL úteis

## Visão geral dos colaboradores

```sql
SELECT 
    c.id_colaborador,
    c.nome,
    c.genero,
    c.data_nascimento,
    c.data_admissao,
    c.status,
    d.nome_departamento,
    ca.nome_cargo,
    ca.nivel,
    s.salario
FROM colaboradores c
LEFT JOIN departamentos d 
    ON c.id_departamento = d.id_departamento
LEFT JOIN cargos ca 
    ON c.id_cargo = ca.id_cargo
LEFT JOIN salarios s 
    ON c.id_colaborador = s.id_colaborador
ORDER BY c.id_colaborador;
```

## Colaboradores por departamento

```sql
SELECT 
    d.nome_departamento,
    COUNT(c.id_colaborador) AS total_colaboradores
FROM colaboradores c
INNER JOIN departamentos d 
    ON c.id_departamento = d.id_departamento
GROUP BY d.nome_departamento
ORDER BY total_colaboradores DESC;
```

## Ativos e desligados

```sql
SELECT 
    status,
    COUNT(*) AS total
FROM colaboradores
GROUP BY status;
```

## Média salarial por departamento

```sql
SELECT 
    d.nome_departamento,
    ROUND(AVG(s.salario), 2) AS media_salarial
FROM colaboradores c
INNER JOIN departamentos d 
    ON c.id_departamento = d.id_departamento
INNER JOIN salarios s 
    ON c.id_colaborador = s.id_colaborador
GROUP BY d.nome_departamento
ORDER BY media_salarial DESC;
```

## Faltas, atrasos e horas extras por colaborador

```sql
SELECT 
    c.nome,
    d.nome_departamento,
    SUM(f.faltas) AS total_faltas,
    SUM(f.atrasos_minutos) AS total_atrasos_minutos,
    SUM(f.horas_extras) AS total_horas_extras
FROM frequencia f
INNER JOIN colaboradores c 
    ON f.id_colaborador = c.id_colaborador
INNER JOIN departamentos d 
    ON c.id_departamento = d.id_departamento
GROUP BY c.nome, d.nome_departamento
ORDER BY total_faltas DESC, total_atrasos_minutos DESC;
```

## Desempenho médio por departamento

```sql
SELECT 
    dep.nome_departamento,
    ROUND(AVG(des.nota_desempenho), 2) AS media_desempenho
FROM desempenho des
INNER JOIN colaboradores c 
    ON des.id_colaborador = c.id_colaborador
INNER JOIN departamentos dep 
    ON c.id_departamento = dep.id_departamento
GROUP BY dep.nome_departamento
ORDER BY media_desempenho DESC;
```

## Turnover simples

```sql
SELECT 
    COUNT(d.id_desligamento) AS total_desligamentos,
    COUNT(c.id_colaborador) AS total_colaboradores,
    ROUND(
        COUNT(d.id_desligamento)::NUMERIC / COUNT(c.id_colaborador) * 100, 
        2
    ) AS turnover_percentual
FROM colaboradores c
LEFT JOIN desligamentos d 
    ON c.id_colaborador = d.id_colaborador;
```
