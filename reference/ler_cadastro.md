# Ler o cadastro das usinas solares

Ler o cadastro das usinas solares

## Uso

``` r
ler_cadastro(arquivo = caminho_dados("cadastro.csv"))
```

## Argumentos

- arquivo:

  Caminho para o CSV do cadastro em Windows-1252.

## Valor

Tibble com código, nome, estrutura e potência instalada em kWp.

## Exemplos

``` r
ler_cadastro()
#> # A tibble: 12 × 4
#>    codigo nome                       estrutura      potencia_kwp
#>    <chr>  <chr>                      <chr>                 <dbl>
#>  1 SO01   Usina Lapa                 Com rastreador          312
#>  2 SO02   Usina Maringá              Com rastreador          291
#>  3 SO03   Usina Guarapuava           Com rastreador         1392
#>  4 SO04   Usina São José dos Pinhais Fixa                    580
#>  5 SO05   Usina Londrina             Fixa                    696
#>  6 SO06   Usina Apucarana            Fixa                   1733
#>  7 SO07   Usina Pato Branco          Fixa                   1583
#>  8 SO08   Usina Foz do Iguaçu        Fixa                    586
#>  9 SO09   Usina Telêmaco Borba       Com rastreador         1059
#> 10 SO10   Usina Castro               Fixa                    620
#> 11 SO11   Usina Antonina             Com rastreador          210
#> 12 SO12   Usina Paranavaí            Com rastreador          754
```
