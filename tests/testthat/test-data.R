test_that("os dados do pacote correspondem aos arquivos brutos", {
  dados <- arrumar_geracao(lapply(2023:2025, ler_geracao), ler_cadastro())
  expect_identical(geracao_solar, dados)
})
