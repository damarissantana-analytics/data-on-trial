# Modelo de dicionário de dados

Use este modelo para documentar cada tabela de captura, de qualquer área. Copie o arquivo, renomeie (por exemplo, `dicionario-<tabela>.md`) e preencha. Os exemplos abaixo são fictícios. No fim do arquivo, a [Tabela de registro de ações](#tabela-de-registro-de-ações) mostra o modelo preenchido para a aplicação prática do método, numa área de sustentabilidade.

## 1. Identificação da tabela

| Item | Descrição |
|---|---|
| **Nome da tabela** | ex.: `captura_indicadores_metas` |
| **Descrição** | O que a tabela registra e para qual finalidade |
| **Meta(s) relacionada(s)** | Meta(s) do órgão regulador que a tabela alimenta |
| **Ferramenta de coleta** | Microsoft Lists / Excel |
| **Local de armazenamento** | Site e biblioteca no SharePoint |
| **Área responsável (dono do dado)** | Área que produz e responde pela informação |
| **Responsável pelo preenchimento** | Cargo ou função (não usar nomes) |
| **Responsável pela validação** | Cargo ou função |
| **Periodicidade** | Mensal / trimestral / semestral / anual |
| **Prazo de envio** | ex.: até o 10º dia útil após o fechamento do período |
| **Consumidores** | ex.: painel de metas em Power BI, relatórios à diretoria |
| **Classificação (LGPD)** | Público / interno / confidencial / contém dados pessoais |
| **Versão e data** | ex.: v1.0 · 05/12/2026 |

## 2. Campos

| Campo | Rótulo no formulário | Descrição | Tipo | Formato / domínio | Obrigatório | Regra de validação | Exemplo | Origem |
|---|---|---|---|---|---|---|---|---|
| `id_registro` | ID | Identificador único do registro | Inteiro | Gerado automaticamente | Sim | Único | 1024 | Sistema |
| `area` | Área | Área que envia o dado | Escolha | Lista de áreas | Sim | Valor da lista | Recursos Humanos | Formulário |
| `periodo_referencia` | Período | Período a que o dado se refere | Data | AAAA-MM | Sim | Não pode ser futuro | 2026-11 | Formulário |
| `codigo_meta` | Meta | Meta do órgão regulador | Escolha | Lista de metas | Sim | Valor da lista | M-03 | Formulário |
| `indicador` | Indicador | Nome do indicador medido | Escolha | Lista de indicadores da meta | Sim | Coerente com a meta | Ações de capacitação realizadas | Formulário |
| `valor` | Valor | Valor apurado no período | Decimal | 2 casas decimais | Sim | ≥ 0 | 12 | Formulário |
| `unidade` | Unidade | Unidade de medida do valor | Escolha | un, %, kWh, m³, t, R$ | Sim | Valor da lista | un | Formulário |
| `evidencia` | Evidência | Link ou anexo que comprova o valor | Link / anexo | URL do SharePoint | Sim | Link válido | (link) | Formulário |
| `observacoes` | Observações | Contexto ou ressalvas sobre o dado | Texto | Até 500 caracteres | Não | — | Inclui ações remotas | Formulário |
| `status_validacao` | Status | Situação da conferência | Escolha | Pendente / Validado / Devolvido | Sim | Valor da lista | Validado | Validador |
| `data_envio` | Enviado em | Data e hora do envio | Data/hora | Automático | Sim | — | 2026-12-05 10:32 | Sistema |
| `enviado_por` | Enviado por | Conta que fez o envio | Pessoa | Automático | Sim | — | (conta) | Sistema |

**Tipos sugeridos:** Texto, Inteiro, Decimal, Data, Data/hora, Escolha, Sim/Não, Pessoa, Link, Anexo.

## 3. Listas de valores (domínios)

### `area`
| Código | Valor |
|---|---|
| RH | Recursos Humanos |
| COM | Comunicação |
| DI | Comitê de Diversidade e Inclusão |

### `codigo_meta`
| Código | Descrição da meta | Critério de pontuação |
|---|---|---|
| M-01 | _descrição_ | _critério do órgão regulador_ |

## 4. Regras de negócio e qualidade

- Um registro por área, indicador e período (sem duplicidade).
- Valores sem evidência ficam com status **Pendente** e não entram no painel.
- Registros **Devolvidos** devem ser corrigidos até o prazo seguinte.
- Alterações após a validação exigem nova validação.

## 5. Histórico de alterações

| Versão | Data | Alteração | Aprovado por (cargo) |
|---|---|---|---|
| 1.0 | 05/12/2026 | Versão inicial | — |
| 1.1 | 05/12/2026 | Inclusão da Tabela de registro de ações | — |

---

# Tabela de registro de ações

Exemplo preenchido do modelo acima, na aplicação prática do método (uma área de sustentabilidade). Registra as ações (eventos, palestras, cursos e campanhas) promovidas pelas áreas e colegiados e alimenta os indicadores de diversidade e de sustentabilidade exigidos pelas metas. Os dados publicados neste repositório são fictícios e foram gerados por [`scripts/gerar_dados_ficticios.R`](../scripts/gerar_dados_ficticios.R), no arquivo [`data/registro_acoes_ficticio.csv`](../data/registro_acoes_ficticio.csv).

## Identificação

| Item | Descrição |
|---|---|
| **Nome da tabela** | `registro_acoes` |
| **Descrição** | Uma linha por ação realizada ou planejada, com o palestrante responsável |
| **Ferramenta de coleta** | Microsoft Lists |
| **Local de armazenamento** | Site da área responsável pelas metas no SharePoint |
| **Área responsável (dono do dado)** | Colegiado que promove a ação |
| **Periodicidade** | Contínua (registro a cada ação) |
| **Consumidores** | Painel de metas em Power BI |
| **Classificação (LGPD)** | Contém dados pessoais e dados pessoais sensíveis (ver `sexo` e `raca`) |

## Colunas

| Coluna | Tipo | Descrição | Valores permitidos | Obrigatória |
|---|---|---|---|---|
| `indice` | Inteiro | Número sequencial do registro | Inteiro positivo, único | Sim |
| `tipo_evento` | Escolha | Tipo da ação | Palestra; Roda de conversa; Oficina; Webinar; Seminário; Curso | Sim |
| `formato` | Escolha | Forma de participação | Presencial; On-line; Híbrido | Sim |
| `tema_evento` | Escolha | Tema principal da ação | Equidade de gênero; Igualdade racial; Inclusão de pessoas com deficiência; Diversidade LGBTQIA+; Saúde mental e bem-estar; Prevenção ao assédio; Etarismo e gerações; Sustentabilidade ambiental; Consumo consciente | Sim |
| `descricao` | Texto | Resumo da ação, até 500 caracteres | — | Sim |
| `data_inicio` | Data | Data de início (AAAA-MM-DD) | — | Sim |
| `data_final` | Data | Data de término (AAAA-MM-DD); igual a `data_inicio` em ações de um dia | Igual ou posterior a `data_inicio` | Sim |
| `colegiado` | Escolha | Colegiado que promove a ação | Comitê de Diversidade; Comitê de Equidade de Gênero e Raça; Comissão de Acessibilidade; Comitê de Saúde e Bem-estar; Comitê de Sustentabilidade | Sim |
| `unidade` | Escolha | Unidade onde a ação ocorre ou que a organiza | Unidade A a Unidade F (nomes genéricos) | Sim |
| `nome_palestrante` | Texto | Nome de quem conduz a ação. **Dado pessoal.** Nos dados do repositório, nomes totalmente fictícios | — | Sim |
| `sexo` | Escolha | Sexo declarado pela pessoa palestrante. **Dado pessoal sensível (LGPD), coletado com a finalidade de compor indicadores de diversidade** | Feminino; Masculino; Prefere não informar | Sim |
| `raca` | Escolha | Cor ou raça autodeclarada (categorias do IBGE). **Dado pessoal sensível (LGPD), coletado com a finalidade de compor indicadores de diversidade**. Base normativa: Portaria CNJ nº 238/2026, que regulamenta o Indicador de Desempenho na Promoção da Equidade Racial (IPER). | Branca; Preta; Parda; Amarela; Indígena; Prefere não informar | Sim |
| `id_palestrante` | Texto | Código mascarado da pessoa palestrante, usado no lugar de documentos pessoais. Nunca usar CPF | `PAL-` + 4 dígitos (ex.: PAL-0001) | Sim |
| `colaborador_interno` | Escolha | Indica se a pessoa palestrante é colaboradora da organização | Sim; Não | Sim |
| `link_acesso` | Link | Endereço da transmissão ou sala virtual | URL; no repositório, somente `https://exemplo.com/...` | Sim, se `formato` for On-line ou Híbrido; vazio se Presencial |
| `link_programacao` | Link | Página com a programação da ação | URL; no repositório, somente `https://exemplo.com/...` | Não |
| `integra_campanha` | Escolha | Indica se a ação faz parte de uma campanha temática | Sim; Não | Sim |
| `campanha` | Escolha | Campanha à qual a ação pertence | Março das Mulheres; Semana do Meio Ambiente; Mês do Orgulho; Agosto Lilás; Setembro Amarelo; Setembro Verde; Novembro Negro | Sim, se `integra_campanha` = Sim; vazio se Não |
| `situacao` | Escolha | Situação da ação | Agendado; Em andamento; Realizado; Adiado; Cancelado | Sim |

## Regras de coerência

- `data_final` é igual ou posterior a `data_inicio`.
- `campanha` só é preenchida quando `integra_campanha` = Sim.
- `link_acesso` só é preenchido quando `formato` é On-line ou Híbrido.
- Webinar tem sempre `formato` On-line.
- `situacao` acompanha as datas: ações futuras ficam Agendado, Adiado ou Cancelado; ações em curso, Em andamento; ações passadas, Realizado, Adiado ou Cancelado.
- O mesmo `id_palestrante` sempre traz o mesmo nome, sexo, raça e vínculo.

## Cuidados de LGPD

- `sexo` e `raca` são dados pessoais sensíveis (art. 5º, II, da LGPD). São coletados apenas para compor indicadores de diversidade, com autodeclaração e a opção "Prefere não informar".
- A finalidade da coleta de `raca` decorre da Portaria CNJ nº 238/2026 (IPER), norma pública de equidade racial. A de `sexo` é compor indicadores de diversidade e equidade de gênero. Ver o [glossário](glossario-base-de-conhecimento.md).
- Os indicadores são divulgados de forma agregada, sem identificar pessoas.
- `id_palestrante` é um código interno mascarado; documentos pessoais (como CPF) não são coletados nesta tabela.
- O acesso à tabela com dados reais fica restrito às pessoas responsáveis pela coleta e pela validação.
