# Roadmap: de área operacional a área estratégica orientada a dados

Roteiro de transformação organizado em três camadas: **conhecimento**, **dados** e **visualização**. A governança de dados vem antes de qualquer painel.

As fases não dependem do tema e servem para qualquer área que precise transformar dados dispersos em decisão, como finanças, RH, operações ou compliance. Os status abaixo se referem à primeira aplicação prática do roteiro, numa área de sustentabilidade.

Este roadmap está em **desenvolvimento contínuo**: é revisado a cada etapa concluída e a cada nova área incorporada. Ele também funciona como fonte de **gestão do conhecimento** da área, registrando decisões, etapas e responsáveis. Junto com o FAQ, a gestão do conhecimento é um dos pilares da transformação orientada a dados.

> **Atualizado em:** 06/12/2026
> Legenda: ✅ concluído · 🔄 em andamento · ⏳ planejado

## Visão geral

| Fase | Camada | Entrega principal | Status |
|---|---|---|---|
| 1. Diagnóstico | Conhecimento | Mapa de dados exigidos pelas metas e suas origens | ✅ |
| 2. Lean: diagnóstico e padronização do processo | Conhecimento e dados | Fluxo de trabalho mapeado, desperdícios eliminados e registro padronizado ([metodologia Lean](metodologia-lean.md)) | 🔄 |
| 3. Centralização | Dados | Repositório único no SharePoint, organizado por tema | 🔄 |
| 4. Co-criação | Dados | Tabela de captura validada com as áreas | ✅ (primeiras áreas) |
| 5. Formalização | Dados | Patrocínio da alta gestão e preenchimento obrigatório | 🔄 aguardando aprovação |
| 6. Operação da coleta | Dados | Áreas alimentando a tabela nos prazos | ⏳ |
| 7. Painel | Visualização | Painel em Power BI com atingimento das metas | ⏳ |
| 8. Automação | Visualização | Lembretes e fluxos em Power Automate | ⏳ |
| 9. Escala e medição | Todas | Ciclo replicado em toda a organização, ganhos medidos | 🔄 |

O Lean entra antes dos dashboards: primeiro organiza e padroniza o processo de trabalho, para que os indicadores sejam construídos sobre dados consistentes. O detalhamento está em [metodologia-lean.md](metodologia-lean.md).

## Camada 1: Conhecimento

Entender o que precisa ser medido e por quê.

- [x] Levantar as metas que a área precisa comprovar (na aplicação prática, as do órgão regulador) e seus critérios de pontuação (normas no [glossário](glossario-base-de-conhecimento.md)).
- [x] Mapear quais dados cada meta exige.
- [x] Identificar onde cada dado nasce e quem o produz.
- [x] Documentar as metas e indicadores neste repositório (sem dados sensíveis): [glossário e base de conhecimento](glossario-base-de-conhecimento.md).

## Camada 2: Dados

Criar a base: coleta, armazenamento e governança.

**Governança**
- [ ] Matriz de responsabilidades (quem produz, quem valida, quem consome cada dado).
- [ ] Dicionário de dados preenchido para cada tabela de captura ([modelo](dicionario-de-dados.md)) (em andamento: primeira tabela documentada).
- [ ] Formalização pela alta gestão, tornando o preenchimento obrigatório.

**Coleta e armazenamento**
- [ ] Concluir a migração da unidade de rede para o SharePoint.
- [x] Tabela de captura co-criada com as áreas que produzem os dados (na aplicação prática: diversidade e inclusão, comunicação e RH).
- [x] Controle de prazos e entregas em Microsoft Lists.
- [ ] Validação na entrada (tipos, listas de valores, obrigatoriedade).
- [ ] Repetir o ciclo diagnóstico → co-criação → formalização nas demais áreas.

## Camada 3: Visualização

Transformar os dados em acompanhamento de metas.

- [ ] Painel em Power BI lendo direto das tabelas de captura.
- [ ] Indicador de atingimento por meta e por área.
- [ ] Lembretes automáticos de prazo via Power Automate.
- [ ] Medir ganhos: número de áreas enviando dados padronizados e horas economizadas na elaboração de relatórios.

## Indicadores de sucesso do roadmap

| Indicador | Como medir | Linha de base | Meta |
|---|---|---|---|
| Áreas com coleta padronizada | Nº de áreas enviando pela tabela de captura | 0 | Todas as áreas que produzem dados das metas |
| Entregas no prazo | % de envios dentro do prazo no Lists | a definir | a definir |
| Tempo de elaboração de relatórios | Horas por ciclo de reporte | a medir | redução a definir |
| Metas com indicador no painel | Nº de metas acompanhadas no Power BI | 0 | 100% |
