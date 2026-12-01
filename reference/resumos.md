# Resumir a geração de energia solar

Os meses sem registro permanecem como `NA` e ficam de fora das médias.
Os totais somam somente a energia registrada. A média é `NA` se o grupo
ficar sem medições e cada medição válida tem o mesmo peso.

## Uso

``` r
resumir_unidades(dados)

resumir_categorias(dados)

resumir_anos(dados)

resumir_meses(dados)
```

## Argumentos

- dados:

  Tabela arrumada por
  [`arrumar_geracao()`](https://diegolopesv.github.io/tdr-projeto/reference/arrumar_geracao.md).

## Valor

Tibble com o número de meses com registro, o total de energia em MWh e a
média mensal da geração relativa em MWh/kWp por grupo. O resumo por
categoria também informa o número de usinas.

## Exemplos

``` r
resumir_unidades(geracao_solar)
#> # A tibble: 33 × 7
#>      ano codigo nome    estrutura meses_com_registro total_mwh media_mwh_por_kwp
#>    <int> <chr>  <chr>   <chr>                  <int>     <dbl>             <dbl>
#>  1  2023 SO12   Usina … Com rast…                 12     1609.             0.178
#>  2  2023 SO03   Usina … Com rast…                 12     2479              0.148
#>  3  2023 SO01   Usina … Com rast…                 12      543.             0.145
#>  4  2023 SO06   Usina … Fixa                      12     2872.             0.138
#>  5  2023 SO11   Usina … Com rast…                 10      286.             0.136
#>  6  2023 SO02   Usina … Com rast…                 10      379.             0.130
#>  7  2023 SO07   Usina … Fixa                      12     2340              0.123
#>  8  2023 SO05   Usina … Fixa                      12      979.             0.117
#>  9  2023 SO09   Usina … Com rast…                 11     1260.             0.108
#> 10  2023 SO08   Usina … Fixa                      12      750.             0.107
#> # ℹ 23 more rows
resumir_categorias(geracao_solar)
#> # A tibble: 2 × 5
#>   estrutura      meses_com_registro total_mwh media_mwh_por_kwp unidades
#>   <chr>                       <int>     <dbl>             <dbl>    <int>
#> 1 Com rastreador                206    18874.             0.135        6
#> 2 Fixa                          178    21954.             0.113        5
resumir_anos(geracao_solar)
#> # A tibble: 3 × 4
#>     ano meses_com_registro total_mwh media_mwh_por_kwp
#>   <int>              <int>     <dbl>             <dbl>
#> 1  2023                127    14253.             0.130
#> 2  2024                130    13765.             0.124
#> 3  2025                127    12809.             0.119
resumir_meses(geracao_solar)
#> # A tibble: 12 × 4
#>    mes   meses_com_registro total_mwh media_mwh_por_kwp
#>    <fct>              <int>     <dbl>             <dbl>
#>  1 jan                   30     4115.            0.150 
#>  2 fev                   32     4013.            0.145 
#>  3 mar                   33     3866.            0.139 
#>  4 abr                   32     3140.            0.117 
#>  5 mai                   32     2780.            0.0993
#>  6 jun                   32     2376.            0.0894
#>  7 jul                   33     2626.            0.0941
#>  8 ago                   31     2941             0.114 
#>  9 set                   32     3147.            0.118 
#> 10 out                   32     3622.            0.132 
#> 11 nov                   33     4098.            0.146 
#> 12 dez                   32     4104.            0.151 
```
