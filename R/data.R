#' Geração mensal das usinas solares
#'
#' Dados simulados para o login diegolopesv na Lista 03. O cadastro completo
#' pode ser lido com [ler_cadastro()]. Os meses sem registro têm energia
#' \code{NA}.
#'
#' @format Um tibble da classe \code{solcoop} com 396 linhas e 8 colunas:
#' \describe{
#'   \item{codigo}{Identificador da usina.}
#'   \item{ano}{Ano da medição, de 2023 a 2025.}
#'   \item{mes}{Mês como fator em ordem de calendário.}
#'   \item{energia_mwh}{Energia gerada no mês, em MWh.}
#'   \item{nome}{Nome da usina.}
#'   \item{estrutura}{Tipo de estrutura, fixa ou com rastreador.}
#'   \item{potencia_kwp}{Potência instalada, em kWp.}
#'   \item{energia_mwh_por_kwp}{Energia mensal dividida pela potência instalada.}
#' }
#' @source Arquivos da Lista 03 distribuídos em \code{inst/extdata}.
#' @examples
#' summary(geracao_solar)
"geracao_solar"
