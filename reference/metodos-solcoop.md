# Métodos para a geração solar

Métodos para a geração solar

## Uso

``` r
# método S3 para a classe 'solcoop'
print(x, ...)

# método S3 para a classe 'solcoop'
summary(object, ...)
```

## Argumentos

- x, object:

  Objeto da classe `solcoop` produzido por
  [`arrumar_geracao()`](https://diegolopesv.github.io/tdr-projeto/reference/arrumar_geracao.md).

- ...:

  Argumentos adicionais. O método de impressão os encaminha ao método do
  tibble.

## Valor

[`print()`](https://rdrr.io/r/base/print.html) imprime o resumo e a
tabela, e devolve a tabela invisivelmente.
[`summary()`](https://rdrr.io/r/base/summary.html) devolve um tibble com
as contagens de linhas e meses sem registro e a soma da energia
registrada por ano.

## Exemplos

``` r
print(geracao_solar, n = 3)
#> Geração solar: 11 usinas, 3 anos, 12 meses sem registro.
#> # A tibble: 396 × 8
#>   codigo   ano mes   energia_mwh nome       estrutura      potencia_kwp
#>   <chr>  <int> <fct>       <dbl> <chr>      <chr>                 <dbl>
#> 1 SO01    2023 jan          54   Usina Lapa Com rastreador          312
#> 2 SO01    2023 fev          55.5 Usina Lapa Com rastreador          312
#> 3 SO01    2023 mar          50.4 Usina Lapa Com rastreador          312
#> # ℹ 393 more rows
#> # ℹ 1 more variable: energia_mwh_por_kwp <dbl>
summary(geracao_solar)
#> # A tibble: 3 × 4
#>     ano linhas meses_sem_registro soma_mwh
#>   <int>  <int>              <int>    <dbl>
#> 1  2023    132                  5   14253.
#> 2  2024    132                  2   13765.
#> 3  2025    132                  5   12809.
```
