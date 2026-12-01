# Geração mensal das usinas solares

Dados simulados para o login diegolopesv na Lista 03. O cadastro
completo pode ser lido com
[`ler_cadastro()`](https://diegolopesv.github.io/tdr-projeto/reference/ler_cadastro.md).
Os meses sem registro têm energia `NA`.

## Uso

``` r
geracao_solar
```

## Formato

Um tibble da classe `solcoop` com 396 linhas e 8 colunas:

- codigo:

  Identificador da usina.

- ano:

  Ano da medição, de 2023 a 2025.

- mes:

  Mês como fator em ordem de calendário.

- energia_mwh:

  Energia gerada no mês, em MWh.

- nome:

  Nome da usina.

- estrutura:

  Tipo de estrutura, fixa ou com rastreador.

- potencia_kwp:

  Potência instalada, em kWp.

- energia_mwh_por_kwp:

  Energia mensal dividida pela potência instalada.

## Fonte

Arquivos da Lista 03 distribuídos em `inst/extdata`.

## Exemplos

``` r
summary(geracao_solar)
#> # A tibble: 3 × 4
#>     ano linhas meses_sem_registro soma_mwh
#>   <int>  <int>              <int>    <dbl>
#> 1  2023    132                  5   14253.
#> 2  2024    132                  2   13765.
#> 3  2025    132                  5   12809.
```
