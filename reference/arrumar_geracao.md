# Arrumar as medicoes de geração solar

Arrumar as medicoes de geração solar

## Uso

``` r
arrumar_geracao(geracao, cadastro)
```

## Argumentos

- geracao:

  Lista de tabelas anuais produzidas por
  [`ler_geracao()`](https://diegolopesv.github.io/tdr-projeto/reference/ler_geracao.md).

- cadastro:

  Cadastro produzido por
  [`ler_cadastro()`](https://diegolopesv.github.io/tdr-projeto/reference/ler_cadastro.md).

## Valor

Objeto da classe `solcoop`, um tibble com uma linha por usina, ano e
mês, os meses em ordem de calendário, os dados do cadastro e a geração
relativa em MWh/kWp.

## Exemplos

``` r
anuais <- lapply(2023:2025, ler_geracao)
arrumar_geracao(anuais, ler_cadastro())
#> Geração solar: 11 usinas, 3 anos, 12 meses sem registro.
#> # A tibble: 396 × 8
#>    codigo   ano mes   energia_mwh nome       estrutura      potencia_kwp
#>    <chr>  <int> <fct>       <dbl> <chr>      <chr>                 <dbl>
#>  1 SO01    2023 jan          54   Usina Lapa Com rastreador          312
#>  2 SO01    2023 fev          55.5 Usina Lapa Com rastreador          312
#>  3 SO01    2023 mar          50.4 Usina Lapa Com rastreador          312
#>  4 SO01    2023 abr          43.4 Usina Lapa Com rastreador          312
#>  5 SO01    2023 mai          34.2 Usina Lapa Com rastreador          312
#>  6 SO01    2023 jun          33.8 Usina Lapa Com rastreador          312
#>  7 SO01    2023 jul          35.1 Usina Lapa Com rastreador          312
#>  8 SO01    2023 ago          39.3 Usina Lapa Com rastreador          312
#>  9 SO01    2023 set          41.9 Usina Lapa Com rastreador          312
#> 10 SO01    2023 out          48.2 Usina Lapa Com rastreador          312
#> # ℹ 386 more rows
#> # ℹ 1 more variable: energia_mwh_por_kwp <dbl>
```
