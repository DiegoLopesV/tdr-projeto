test_that("os arquivos brutos da Lista 03 acompanham o pacote", {
  arquivos <- c("LEIA-ME.txt", "cadastro.csv", sprintf("geracao_%d.csv", 2023:2025))
  caminhos <- vapply(arquivos, caminho_dados, character(1))
  expect_true(all(file.exists(caminhos)))
  expect_identical(unname(basename(caminhos)), arquivos)
})

test_that("as leituras preservam as contagens e os totais do LEIA-ME", {
  cadastro <- ler_cadastro()
  anuais <- lapply(2023:2025, ler_geracao)
  medicoes <- lapply(anuais, function(tabela) tabela[meses_calendario])

  expect_named(cadastro, c("codigo", "nome", "estrutura", "potencia_kwp"))
  expect_equal(nrow(cadastro), 12L)
  expect_identical(cadastro$nome[cadastro$codigo == "SO04"],
    "Usina S\u00e3o Jos\u00e9 dos Pinhais"
  )
  expect_identical(vapply(anuais, nrow, integer(1)), rep(11L, 3))
  expect_true(all(vapply(anuais, function(tabela) is.character(tabela$codigo), logical(1))))
  expect_true(all(vapply(medicoes, function(tabela) is.double(unlist(tabela)), logical(1))))
  expect_equal(vapply(medicoes, function(tabela) sum(is.na(tabela)), integer(1)),
    c(5L, 2L, 5L)
  )
  expect_equal(vapply(medicoes, function(tabela) sum(unlist(tabela), na.rm = TRUE), numeric(1)),
    c(14253.2, 13765.3, 12808.7)
  )
})

test_that("a arrumacao preserva as chaves, o calendario e a geracao relativa", {
  cadastro <- ler_cadastro()
  dados <- arrumar_geracao(lapply(2023:2025, ler_geracao), cadastro)

  expect_s3_class(dados, "solcoop")
  expect_s3_class(dados, "tbl_df")
  expect_equal(nrow(dados), 396L)
  expect_equal(length(unique(dados$codigo)), 11L)
  expect_identical(setdiff(cadastro$codigo, dados$codigo), "SO04")
  expect_equal(anyDuplicated(dados[c("codigo", "ano", "mes")]), 0L)
  expect_identical(levels(dados$mes),
    c("jan", "fev", "mar", "abr", "mai", "jun", "jul", "ago", "set", "out", "nov", "dez")
  )
  expect_equal(dados$energia_mwh_por_kwp, dados$energia_mwh / dados$potencia_kwp)

  duplicado <- rbind(cadastro, cadastro[1, ])
  expect_error(arrumar_geracao(list(ler_geracao(2023)), duplicado))
  sem_correspondencia <- cadastro[cadastro$codigo != "SO01", ]
  expect_error(arrumar_geracao(list(ler_geracao(2023)), sem_correspondencia))
})

test_that("arquivos ausentes e colunas invalidas geram erros de classe propria", {
  expect_error(caminho_dados("arquivo-ausente.csv"), class = "solcoop_arquivo_inexistente")
  expect_error(ler_cadastro(tempfile()), class = "solcoop_arquivo_inexistente")
  expect_error(ler_geracao(2023, tempfile()), class = "solcoop_arquivo_inexistente")
  expect_error(arrumar_geracao(list(), data.frame()), class = "solcoop_colunas_invalidas")
  expect_error(arrumar_geracao(list(data.frame(codigo = "SO01")), ler_cadastro()),
    class = "solcoop_colunas_invalidas"
  )
})
