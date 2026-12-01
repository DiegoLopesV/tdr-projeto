meses_calendario <- c(
  "jan", "fev", "mar", "abr", "mai", "jun",
  "jul", "ago", "set", "out", "nov", "dez"
)

colunas_cadastro <- c("codigo", "nome", "estrutura", "potencia_kwp")

#' Localizar um arquivo de dados brutos
#'
#' @param nome Nome de um arquivo distribuído com o pacote.
#' @returns Caminho para o arquivo em \code{extdata}.
#' @examples
#' caminho_dados("LEIA-ME.txt")
#' @export
caminho_dados <- function(nome) {
  conferir_arquivo(system.file("extdata", nome, package = "solcoop"))
}

conferir_arquivo <- function(arquivo) {
  if (length(arquivo) != 1L || !file.exists(arquivo) || dir.exists(arquivo)) {
    rlang::abort("Informe o caminho de um arquivo existente.",
      class = "solcoop_arquivo_inexistente"
    )
  }
  arquivo
}

conferir_colunas <- function(tabela, colunas) {
  if (!is.data.frame(tabela) || !all(colunas %in% names(tabela))) {
    rlang::abort(
      paste("Colunas esperadas:", paste(colunas, collapse = ", ")),
      class = "solcoop_colunas_invalidas"
    )
  }
}

#' Ler o cadastro das usinas solares
#'
#' @param arquivo Caminho para o CSV do cadastro em Windows-1252.
#' @returns Tibble com código, nome, estrutura e potência instalada em kWp.
#' @examples
#' ler_cadastro()
#' @export
ler_cadastro <- function(arquivo = caminho_dados("cadastro.csv")) {
  cadastro <- readr::read_delim(
    conferir_arquivo(arquivo),
    delim = ";",
    locale = readr::locale(decimal_mark = ",", encoding = "Windows-1252"),
    na = "-",
    col_types = readr::cols_only(
      codigo = readr::col_character(),
      nome = readr::col_character(),
      estrutura = readr::col_character(),
      potencia_kwp = readr::col_double()
    )
  )
  conferir_colunas(cadastro, colunas_cadastro)
  readr::stop_for_problems(cadastro)
  cadastro
}

#' Ler a geração mensal de um ano
#'
#' @param ano Ano de referência. O pacote inclui os anos de 2023 a 2025.
#' @param arquivo Caminho para o CSV anual em UTF-8.
#' @returns Tibble com o código da usina, os meses em MWh e a coluna \code{ano}.
#'   O marcador de mês sem registro é lido como \code{NA}.
#' @examples
#' ler_geracao(2024)
#' @export
ler_geracao <- function(ano, arquivo = caminho_dados(sprintf("geracao_%d.csv", ano))) {
  geracao <- readr::read_delim(
    conferir_arquivo(arquivo),
    delim = ";",
    locale = readr::locale(decimal_mark = ",", encoding = "UTF-8"),
    na = "-",
    col_types = readr::cols(codigo = readr::col_character(), .default = readr::col_double())
  )
  colunas <- c("codigo", meses_calendario)
  conferir_colunas(geracao, colunas)
  readr::stop_for_problems(geracao)
  dplyr::mutate(geracao[colunas], ano = as.integer(ano))
}

#' Arrumar as medicoes de geração solar
#'
#' @param geracao Lista de tabelas anuais produzidas por [ler_geracao()].
#' @param cadastro Cadastro produzido por [ler_cadastro()].
#' @returns Objeto da classe \code{solcoop}, um tibble com uma linha por usina, ano e mês, os meses em ordem
#'   de calendário, os dados do cadastro e a geração relativa em MWh/kWp.
#' @examples
#' anuais <- lapply(2023:2025, ler_geracao)
#' arrumar_geracao(anuais, ler_cadastro())
#' @importFrom rlang .data
#' @export
arrumar_geracao <- function(geracao, cadastro) {
  conferir_colunas(cadastro, colunas_cadastro)
  medicoes <- dplyr::bind_rows(geracao)
  conferir_colunas(medicoes, c("codigo", meses_calendario, "ano"))
  stopifnot(
    !anyNA(medicoes[c("codigo", "ano")]),
    !anyDuplicated(medicoes[c("codigo", "ano")]),
    !anyNA(cadastro[colunas_cadastro]),
    !anyDuplicated(cadastro$codigo),
    all(is.finite(cadastro$potencia_kwp) & cadastro$potencia_kwp > 0),
    all(medicoes$codigo %in% cadastro$codigo)
  )

  dados <- medicoes |>
    tidyr::pivot_longer(
      cols = dplyr::all_of(meses_calendario),
      names_to = "mes", values_to = "energia_mwh"
    ) |>
    dplyr::mutate(mes = factor(.data$mes, levels = meses_calendario)) |>
    dplyr::left_join(cadastro, by = "codigo", relationship = "many-to-one") |>
    dplyr::mutate(energia_mwh_por_kwp = .data$energia_mwh / .data$potencia_kwp)

  class(dados) <- c("solcoop", class(dados))
  dados
}
