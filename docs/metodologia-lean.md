# Lean na transformação em área de dados

> Status: **em andamento**. Este documento descreve a abordagem metodológica do case. Nenhum dado real da organização é publicado aqui; os dados do repositório são fictícios.

## Por que Lean

Uma área operacional não se torna orientada a dados só porque ganha um dashboard. Se o processo de trabalho ainda não está padronizado, com controles paralelos, registros duplicados e critérios diferentes entre pessoas, qualquer indicador construído em cima dele herda essas falhas. É o problema clássico de *garbage in, garbage out*.

O Lean foi escolhido porque ataca esse problema na origem. Ele parte de uma pergunta simples: **o que, neste processo, gera valor e o que é desperdício?** Ao mapear o fluxo de trabalho antes de pensar em ferramentas, é possível:

- **enxergar o processo real**, e não o processo imaginado;
- **eliminar registros e controles que não agregam valor**, reduzindo o esforço de coleta;
- **padronizar a forma de registrar**, o que garante dados consistentes e comparáveis;
- **definir o que vale a pena medir**, a partir das etapas que de fato importam para a decisão.

Em resumo, o Lean organiza o processo e a governança de dados garante a qualidade da informação. Só depois disso os dashboards fazem sentido. Por isso o case se apresenta como *"antes do dashboard, a governança de dados"*.

## Como o Lean se conecta às fases do projeto

| Fase | Princípio Lean | Entrega de dados |
|---|---|---|
| Diagnóstico | Mapear o fluxo de valor | Visão das etapas, dos responsáveis e dos pontos de espera |
| Padronização | Trabalho padronizado, co-criado com a equipe | Tabela única de captura de dados e [dicionário de dados](dicionario-de-dados.md) |
| Medição | Medir o fluxo para melhorar o fluxo | Linha de base: primeiros meses de registros na tabela padronizada |
| Melhoria contínua | Ciclo PDCA (planejar, executar, verificar, agir) | Comparação antes e depois de cada mudança no processo |

A sequência completa de fases está no [roadmap](roadmap.md).

## Desperdícios que o mapeamento busca identificar

No case, o mapeamento partiu de pontos reais do processo. Cada um está ligado a um desperdício do Lean e a uma oportunidade de melhoria:

- **Dados em silos:** informações distribuídas em planilhas e pastas de rede, ainda sem padrão comum. Oportunidade de centralizar e padronizar. *Desperdício: busca e movimentação de informação.*
- **Responsáveis pelos dados:** oportunidade de formalizar quem responde por cada informação. *Desperdício: espera.*
- **Consolidação manual das metas:** cálculo feito à mão, com risco de inconsistência. Oportunidade de automatizar e ganhar confiabilidade. *Desperdício: processamento excessivo e defeitos.*
- **Retrabalho:** informações corrigidas ou refeitas a cada ciclo. Oportunidade de garantir a qualidade na origem. *Desperdício: defeitos.*
- **Solicitações repetidas de dados:** o mesmo pedido às áreas a cada ciclo, enquanto o fluxo de envio não é formalizado. Oportunidade de criar um fluxo com prazos e lembretes. *Desperdício: espera.*
- **Reuniões que retomam os mesmos temas:** sem dados consolidados, as discussões têm dificuldade de chegar à decisão. Oportunidade de decidir com base em dados. *Desperdício: processamento excessivo.*

## Situação atual

- [x] Tabela padronizada de captura de dados, co-criada com a equipe
- [ ] Validação formal da tabela pela alta gestão
- [ ] Início do preenchimento da tabela
- [ ] Linha de base consolidada
- [ ] Primeiro ciclo de melhoria medido (antes e depois)

## Aprendizado até aqui

Padronizar a coleta **com** a equipe, e não **para** a equipe, reduz a resistência e melhora a qualidade do dado na origem. Governança de dados começa no processo, não na ferramenta.
