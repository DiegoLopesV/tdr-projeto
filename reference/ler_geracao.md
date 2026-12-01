# Ler a geração mensal de um ano

Ler a geração mensal de um ano

## Uso

``` r
ler_geracao(ano, arquivo = caminho_dados(sprintf("geracao_%d.csv", ano)))
```

## Argumentos

- ano:

  Ano de referência. O pacote inclui os anos de 2023 a 2025.

- arquivo:

  Caminho para o CSV anual em UTF-8.

## Valor

Tibble com o código da usina, os meses em MWh e a coluna `ano`. O
marcador de mês sem registro é lido como `NA`.

## Exemplos

``` r
ler_geracao(2024)
#> # A tibble: 11 × 14
#>    codigo   jan   fev   mar   abr   mai   jun   jul   ago   set   out   nov
#>    <chr>  <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#>  1 SO01    NA    50.5  50.5  41.1  33.5  32.4  32.4  43.2  44    52.1  41.2
#>  2 SO02    44.8  42    42.4  37.6  26.9  27.9  28.2  31.6  31.4  42.2  47  
#>  3 SO03   245.  221.  191.  185.  163   148.  160.  178    NA   210.  217. 
#>  4 SO05   102.   87.6  89.9  78.8  58.8  59.3  60.7  79.2  72.1  82.2 101. 
#>  5 SO06   306.  292.  264.  222.  184.  159.  162.  219.  240.  266.  294. 
#>  6 SO07   234.  223.  208.  150.  153.  134.  141.  177.  159.  204.  216. 
#>  7 SO08    70.4  76.7  64    53.8  46.5  43.8  47.5  55.6  49.5  63    71.4
#>  8 SO09   154.  138.  135.  111    87.1  87.5  77.8 102.   97   118.  138. 
#>  9 SO10    76.1  58.9  70.1  57.6  47.1  43    43.9  57.1  56.6  61.2  64.1
#> 10 SO11    27.5  33.3  27    21.1  21.6  17.3  19    27.5  27.5  27.2  29.3
#> 11 SO12   136.  165   138.  124.   93.4  87   101.  101.  130.  126.  162  
#> # ℹ 2 more variables: dez <dbl>, ano <int>
```
