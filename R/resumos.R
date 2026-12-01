#' Métodos para a geração solar
#'
#' @param x,object Objeto da classe \code{solcoop} produzido por [arrumar_geracao()].
#' @param ... Argumentos adicionais. O método de impressão os encaminha ao
#'   método do tibble.
#' @returns \code{print()} imprime o resumo e a tabela, e devolve a tabela
#'   invisivelmente. \code{summary()} devolve um tibble com as contagens
#'   de linhas e meses sem registro e a soma da energia registrada por ano.
#' @examples
#' print(geracao_solar, n = 3)
#' summary(geracao_solar)
#' @name metodos-solcoop
NULL

#' @rdname metodos-solcoop
#' @export
print.solcoop <- function(x, ...) {
  cat(sprintf(
    "Gera\u00e7\u00e3o solar: %d usinas, %d anos, %d meses sem registro.\n",
    dplyr::n_distinct(x$codigo), dplyr::n_distinct(x$ano), sum(is.na(x$energia_mwh))
  ))
  NextMethod()
}

#' @rdname metodos-solcoop
#' @export
summary.solcoop <- function(object, ...) {
  dplyr::summarise(
    object,
    linhas = dplyr::n(),
    meses_sem_registro = sum(is.na(.data$energia_mwh)),
    soma_mwh = sum(.data$energia_mwh, na.rm = TRUE),
    .by = "ano"
  ) |>
    dplyr::arrange(.data$ano)
}

#' Resumir a geração de energia solar
#'
#' Os meses sem registro permanecem como \code{NA} e ficam de fora das médias.
#' Os totais somam somente a energia registrada. A média é \code{NA} se o
#' grupo ficar sem medições e cada medição válida tem o mesmo peso.
#'
#' @param dados Tabela arrumada por [arrumar_geracao()].
#' @returns Tibble com o número de meses com registro, o total de energia
#'   em MWh e a média mensal da geração relativa em MWh/kWp por grupo.
#'   O resumo por categoria também informa o número de usinas.
#' @examples
#' resumir_unidades(geracao_solar)
#' resumir_categorias(geracao_solar)
#' resumir_anos(geracao_solar)
#' resumir_meses(geracao_solar)
#' @name resumos
NULL

resumir_grupos <- function(dados, grupos) {
  dplyr::summarise(
    dados,
    meses_com_registro = sum(!is.na(.data$energia_mwh)),
    total_mwh = sum(.data$energia_mwh, na.rm = TRUE),
    media_mwh_por_kwp = dplyr::na_if(mean(.data$energia_mwh_por_kwp, na.rm = TRUE), NaN),
    .by = dplyr::all_of(grupos)
  )
}

#' @rdname resumos
#' @export
resumir_unidades <- function(dados) {
  resumir_grupos(dados, c("ano", "codigo", "nome", "estrutura")) |>
    dplyr::arrange(.data$ano, dplyr::desc(.data$media_mwh_por_kwp))
}

#' @rdname resumos
#' @export
resumir_categorias <- function(dados) {
  unidades <- dplyr::summarise(dados, unidades = dplyr::n_distinct(.data$codigo),
    .by = "estrutura"
  )
  resumir_grupos(dados, "estrutura") |>
    dplyr::left_join(unidades, by = "estrutura", relationship = "one-to-one") |>
    dplyr::arrange(.data$estrutura)
}

#' @rdname resumos
#' @export
resumir_anos <- function(dados) {
  resumir_grupos(dados, "ano") |>
    dplyr::arrange(.data$ano)
}

#' @rdname resumos
#' @export
resumir_meses <- function(dados) {
  resumir_grupos(dados, "mes") |>
    dplyr::arrange(.data$mes)
}
