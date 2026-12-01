# Geração de energia solar

## Os dados

Os dados simulados para o login **diegolopesv** descrevem a geração
mensal de energia das usinas solares de uma cooperativa. O cadastro tem
12 usinas, das quais 11 têm medições. A unidade **Usina São José dos
Pinhais** (SO04) está sem medições no período.

Cada linha representa um mês de uma usina em um ano. A energia é medida
em MWh. A medida relativa divide a energia pela potência instalada em
kWp. Os meses sem registro ficam como `NA` e são excluídos das médias.
Os totais incluem somente a energia registrada.

As contagens de meses sem registro e os totais anuais abaixo coincidem
com os valores do `LEIA-ME.txt` distribuído com os dados.

|  Ano | Linhas | Meses sem registro | Energia registrada (MWh) |
|-----:|-------:|-------------------:|-------------------------:|
| 2023 |    132 |                  5 |                  14253,2 |
| 2024 |    132 |                  2 |                  13765,3 |
| 2025 |    132 |                  5 |                  12808,7 |

## Sazonalidade

Considerando os três anos, **dez** teve a maior média mensal, de 0,1515
MWh/kWp. A menor média foi em **jun**, com 0,0894 MWh/kWp.

![Gráfico em linha da geração relativa média por mês, de janeiro a
dezembro.](analise-solar_files/figure-html/unnamed-chunk-3-1.png)

## Variação entre 2023 e 2025

A média da geração relativa passou de 0,1303 MWh/kWp em 2023 para 0,1187
MWh/kWp em 2025, uma variação de **-8,94%**. A variação resulta da razão
entre a última e a primeira média, menos um, multiplicada por cem.

## Diferenças entre categorias

A categoria **Com rastreador** teve a maior média da geração relativa,
de 0,1347 MWh/kWp. A menor foi a da categoria **Fixa**, com 0,1127
MWh/kWp. Cada medição mensal registrada tem o mesmo peso na média de sua
categoria.
