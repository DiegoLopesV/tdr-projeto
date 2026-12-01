# print mostra o resumo antes da tabela

    Code
      print(geracao_solar, n = 1, width = Inf)
    Output
      Geração solar: 11 usinas, 3 anos, 12 meses sem registro.
      # A tibble: 396 x 8
        codigo   ano mes   energia_mwh nome       estrutura      potencia_kwp
        <chr>  <int> <fct>       <dbl> <chr>      <chr>                 <dbl>
      1 SO01    2023 jan            54 Usina Lapa Com rastreador          312
        energia_mwh_por_kwp
                      <dbl>
      1               0.173
      # i 395 more rows

