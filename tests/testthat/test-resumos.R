test_that("summary reproduz a conferencia por ano", {
  resultado <- summary(arrumar_geracao(lapply(2023:2025, ler_geracao), ler_cadastro()))
  expect_identical(resultado$ano, 2023:2025)
  expect_identical(resultado$linhas, rep(132L, 3))
  expect_identical(resultado$meses_sem_registro, c(5L, 2L, 5L))
  expect_equal(resultado$soma_mwh, c(14253.2, 13765.3, 12808.7))
})

test_that("print mostra o resumo antes da tabela", {
  expect_snapshot(print(geracao_solar, n = 1, width = Inf))
  invisible(capture.output(resultado <- withVisible(print(geracao_solar, n = 0))))
  expect_identical(resultado$value, geracao_solar)
  expect_false(resultado$visible)
})

test_that("os resumos somam somente a energia registrada", {
  unidades <- resumir_unidades(geracao_solar)
  categorias <- resumir_categorias(geracao_solar)
  anos <- resumir_anos(geracao_solar)
  meses <- resumir_meses(geracao_solar)
  total <- sum(c(14253.2, 13765.3, 12808.7))

  expect_equal(nrow(unidades), 33L)
  expect_identical(categorias$estrutura, c("Com rastreador", "Fixa"))
  expect_identical(categorias$unidades, c(6L, 5L))
  expect_identical(anos$meses_com_registro, c(127L, 130L, 127L))
  expect_identical(as.character(meses$mes), levels(geracao_solar$mes))
  expect_equal(vapply(list(unidades, categorias, anos, meses), function(x) sum(x$total_mwh),
    numeric(1)
  ), rep(total, 4))
})

test_that("as medias usam apenas meses com registro", {
  dados <- geracao_solar
  esperado <- tapply(dados$energia_mwh_por_kwp, dados$mes, mean, na.rm = TRUE)
  expect_equal(resumir_meses(dados)$media_mwh_por_kwp, as.numeric(esperado))
  expect_equal(resumir_anos(dados)$media_mwh_por_kwp,
    as.numeric(tapply(dados$energia_mwh_por_kwp, dados$ano, mean, na.rm = TRUE))
  )

  sem_registro <- dados[is.na(dados$energia_mwh), ]
  resumo <- resumir_meses(sem_registro)
  expect_identical(resumo$meses_com_registro, rep(0L, nrow(resumo)))
  expect_identical(resumo$media_mwh_por_kwp, rep(NA_real_, nrow(resumo)))
})
