# Glossário e base de conhecimento

Em qualquer domínio, o glossário garante que todos registrem o mesmo dado com o mesmo critério. Aqui, o domínio é a sustentabilidade.

> Parte da camada de **conhecimento** do projeto. Antes de medir, a equipe precisa falar a mesma língua: o que é uma variável, o que é um indicador e como eles viram a nota final. Todo o conteúdo abaixo vem de normas e publicações **públicas** do Conselho Nacional de Justiça (CNJ). Nenhuma informação interna é apresentada aqui.

## Por que um glossário faz parte da governança de dados

Na governança de dados, o **glossário de negócio** garante que todos entendam cada termo do mesmo jeito. Sem ele, duas áreas podem informar o mesmo dado com critérios diferentes, e o indicador final perde a confiabilidade.

No contexto da sustentabilidade no Poder Judiciário, isso tem consequência direta. Pelas regras do Prêmio CNJ de Qualidade, **uma única informação faltante ou inconsistente pode zerar toda a pontuação do eixo de sustentabilidade**. Qualidade de dado deixa de ser detalhe técnico e passa a ser resultado institucional.

## As normas básicas

| Norma | O que trata |
|---|---|
| Resolução CNJ nº 400/2021 | Política de sustentabilidade do Poder Judiciário. Cria as unidades de sustentabilidade, o Plano de Logística Sustentável (PLS) e o sistema de coleta de dados (PLS-Jud). Alterada pelas Resoluções 550/2024 e 594/2024. |
| Resolução CNJ nº 594/2024 | Cria o Programa Justiça Carbono Zero: inventário, redução e compensação de emissões, com neutralidade de carbono até 2030. |
| Resolução CNJ nº 401/2021 | Acessibilidade e inclusão de pessoas com deficiência. Norma "irmã" da 400, ligada à dimensão social. |
| Portaria CNJ nº 471/2025 (alterada pela 554/2026) | Regulamento do Prêmio CNJ de Qualidade. Define quanto vale, em pontos, cumprir as normas acima. |
| Portaria CNJ nº 238/2026, de 01/06/2026 | Regulamenta o Indicador de Desempenho na Promoção da Equidade Racial (IPER) e o Prêmio Equidade Racial para o ano de 2026. Ligada à dimensão social e aos dados de cor ou raça autodeclarada coletados na tabela de registro de ações. |

**PLS** é o plano de cada órgão, com metas e ações próprias, válido por 5 anos. **PLS-Jud** é o sistema do CNJ em que os dados são informados. São coisas diferentes: o plano é a estratégia, o sistema é a coleta.

## Do dado à nota: variável, indicador e índice

Uma escada de três degraus, que é também uma **linhagem de dados**:

```
Variável  ──►  Indicador  ──►  IDS
(o dado)       (a conta)       (a nota)
```

| Degrau | O que é | Exemplo |
|---|---|---|
| **Variável** | O dado bruto informado | Resmas de papel compradas no ano |
| **Indicador** | A conta feita com as variáveis | Papel por pessoa = papel ÷ força de trabalho |
| **IDS** | O índice sintético que reúne os indicadores | Nota usada para comparar os órgãos |

As variáveis e os indicadores estão no Anexo da Resolução 400, cada um com definição, unidade de medida, periodicidade e fórmula. **Um erro numa variável se propaga para todos os indicadores que dependem dela.** É por isso que a qualidade na origem importa mais do que qualquer painel.

**Variável-chave:** a Força de Trabalho Total (FTT) e a área construída são denominadores de vários indicadores. Um erro nelas distorce o resultado inteiro.

## Como o IDS é calculado

O Índice de Desempenho de Sustentabilidade (IDS) usa metodologia do Departamento de Pesquisas Judiciárias (DPJ) do CNJ, em três etapas:

1. **Pesos pelo método AHP** (Analytic Hierarchy Process): os indicadores são comparados dois a dois, com notas de 1 a 5, e daí saem os pesos.
2. **Padronização:** cada indicador é convertido para uma escala de 0 a 1, em que maior é sempre melhor.
3. **Nota final:** média ponderada, de 0 a 100%, comparando órgãos do mesmo ramo.

| Indicador | Fórmula | Peso |
|---|---|---|
| Energia por pessoa | (CEE − Einj) / FTT | 12,2% |
| Energia por m² | (CEE − Einj) / área total | 12,2% |
| Água por pessoa | CA / FTT | 12,2% |
| Água por m² | CA / área total | 12,2% |
| Copos descartáveis por pessoa | CC / FTT | 6,9% |
| Papel e gráfica por pessoa | (GPP + GCGraf) / FTT | 6,9% |
| Água envasada por pessoa | CED / FTT | 6,9% |
| Servidoras em chefia | servidoras chefes / total de chefes | 6,9% |
| Mulheres na magistratura | magistradas / total de vagas da magistratura | 6,9% |
| Pessoas por veículo | FTT / QVe | 3,9% |
| Transporte por km² | (GMV + GCM + GC + GCV + GOT) / área | 3,9% |
| Reciclagem por pessoa | (TMR + DEL + DIMP + DPB) / FTT | 3,9% |
| Telefonia por pessoa | (GTF + GTM) / FTT | 2,5% |
| Impressoras por pessoa | QEI / FTT | 2,5% |

*FTT = força de trabalho total; Einj = energia injetada na rede. Fonte: 10º Balanço da Sustentabilidade do Poder Judiciário (CNJ, 2026).*

**Leitura analítica:** energia e água somam quase 49% do índice. Como a nota é comparativa, melhorias pequenas em indicadores de peso alto e desempenho baixo rendem mais do que avanços onde o órgão já vai bem. É uma decisão de priorização que só é possível com dados confiáveis.

## Grandes temas de variáveis

| Tema | Exemplos do que se informa | Área que costuma ter o dado |
|---|---|---|
| Papel e impressão | Resmas, impressões, impressoras | Almoxarifado e TI |
| Copos e água envasada | Copos descartáveis e garrafões | Almoxarifado |
| Energia elétrica | Consumo em kWh e gasto | Engenharia / Manutenção |
| Água e esgoto | Consumo em m³ e gasto | Engenharia / Manutenção |
| Telefonia | Linhas fixas e móveis e gastos | TI / Contratos |
| Resíduos | Reciclagem e descarte | Serviços gerais |
| Reformas, limpeza, vigilância | Gastos com contratos e obras | Contratos / Engenharia |
| Veículos e combustível | Frota, quilometragem, litros | Transportes |
| Pessoas | Força de trabalho e área construída | RH e Engenharia |
| Qualidade de vida e capacitação | Ações e participações | RH / escola de formação |
| Contratações sustentáveis | Compras com critério de sustentabilidade | Licitações |
| Emissões (Carbono Zero) | Inventário e plano de descarbonização | Unidade de sustentabilidade |

A última coluna mostra onde a governança faz diferença: **o dado nasce em muitas áreas diferentes**, e cada uma precisa de um responsável definido e de um padrão de registro.

## Regras de registro que costumam gerar dúvida

Resumo do FAQ oficial do CNJ sobre a Política de Sustentabilidade. São exemplos de **regras de negócio** que precisam estar no dicionário de dados para que todos registrem do mesmo jeito.

| Situação | Regra |
|---|---|
| Energia solar própria | No consumo, entra o total em kWh, sem descontar o injetado. No gasto, desconta-se o retorno à rede. |
| Resíduos pesados em quilos | Converter para litros: comuns, peso × 3,57; de saúde, peso × 4,35 (manual do IBAM). |
| Mudança de leiaute | Conta como reforma. |
| Quilometragem | Somam-se veículos próprios e locados. |
| Carros híbridos | Ainda não contam como fonte alternativa. |
| Ações de qualidade de vida | A mesma pessoa conta em cada ação diferente; ações continuadas contam como uma única ação. |
| Capacitação × sensibilização | Capacitação exige público definido e certificado, entre outros critérios. O que não se encaixa é sensibilização. |
| Copos biodegradáveis | Não entram em nenhum indicador; podem ser registrados como boa prática. |

## Glossário rápido

| Termo | Significado |
|---|---|
| AHP | Analytic Hierarchy Process, método de definição de pesos usado no IDS |
| DPJ | Departamento de Pesquisas Judiciárias do CNJ |
| FTT | Força de Trabalho Total |
| GEE | Gases de efeito estufa |
| IDS | Índice de Desempenho de Sustentabilidade |
| Indicador | Cálculo feito com variáveis |
| IPER | Indicador de Desempenho na Promoção da Equidade Racial, do CNJ |
| MPM | Módulo de Pessoal e Estrutura Judiciária Mensal |
| PLS | Plano de Logística Sustentável |
| PLS-Jud | Sistema do CNJ para envio dos dados de sustentabilidade |
| Variável | Dado bruto informado |

## Fontes públicas

- Resoluções CNJ nº 400/2021, 401/2021 e 594/2024 (textos compilados)
- Portarias CNJ nº 471/2025, 554/2026 e 238/2026
- 10º Balanço da Sustentabilidade do Poder Judiciário (CNJ, 2026)
- FAQ do CNJ sobre a Política de Sustentabilidade do Poder Judiciário
