# solcoop

[![R CMD
check](https://github.com/DiegoLopesV/tdr-projeto/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main)](https://github.com/DiegoLopesV/tdr-projeto/actions/workflows/R-CMD-check.yaml)
[![pkgdown](https://github.com/DiegoLopesV/tdr-projeto/actions/workflows/pkgdown.yaml/badge.svg?branch=main)](https://github.com/DiegoLopesV/tdr-projeto/actions/workflows/pkgdown.yaml)

O **solcoop** é um pacote R para ler, arrumar e resumir dados mensais de
geração de energia das usinas solares de uma cooperativa. Ele calcula a
geração por potência instalada (MWh/kWp) e permite comparar usinas,
estruturas, anos e meses.

Os dados foram obtidos da Lista 03 da disciplina Tecnologia de Dados.
São 12 usinas cadastradas e 11 com medições entre 2023 e 2025. O pacote
inclui os cinco arquivos originais e a tabela arrumada `geracao_solar`.
Meses sem registro ficam como `NA` e são excluídos das médias.
[Enunciado do
projeto](https://fernandomayer.github.io/tdr/atividades/projeto-final.html)

## Instalação

Com o pacote `pak` já instalado, use o comando abaixo.

``` r

pak::pak("DiegoLopesV/tdr-projeto@v0.1.0")
```

No Windows, o `pak` pode precisar do Rtools correspondente à versão do R
para instalar a partir do GitHub. [Rtools no
CRAN](https://cran.r-project.org/bin/windows/Rtools/)

## Exemplo

``` r

library(solcoop)

print(geracao_solar, n = 3)
summary(geracao_solar)
resumir_meses(geracao_solar)
```

A primeira chamada mostra o número de usinas, anos e meses sem registro
antes da tabela. A segunda confere as contagens e os totais por ano. A
última calcula a média mensal da energia por potência instalada.
[Análise
completa](https://diegolopesv.github.io/tdr-projeto/articles/analise-solar.html)

## Verificação

A verificação local com `devtools::check(cran = FALSE)` no Windows, com
R 4.6.1, terminou com **0 erros, 0 avisos e 0 notas**. Os testes tiveram
**100% de cobertura de linhas**, medida com `covr::package_coverage()`.
O GitHub Actions executa o `R CMD check` em cinco combinações de sistema
operacional e versão do R.

## Uso de LLMs

Usei o OpenAI Codex no ChatGPT para auxiliar implementar as funções do
pacote a partir da análise intermediária, dar suporte na criação de
testes e gerar a documentação. As saídas foram conferidas com os números
do `LEIA-ME.txt` da Lista 03. A verificação também incluiu a comparação
dos arquivos brutos por SHA-256, a execução dos testes e do`R CMD check`
e a instalação e renderização da vinheta.
