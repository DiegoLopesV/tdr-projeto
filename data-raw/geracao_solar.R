devtools::load_all()

anuais <- lapply(2023:2025, ler_geracao)
geracao_solar <- arrumar_geracao(anuais, ler_cadastro())

usethis::use_data(geracao_solar, overwrite = TRUE, compress = "xz")
