# Modelo de dicionário de dados

Use este modelo para documentar cada tabela de captura. Copie o arquivo, renomeie (por exemplo, `dicionario-<tabela>.md`) e preencha. Os exemplos abaixo são fictícios.

## 1. Identificação da tabela

| Item | Descrição |
|---|---|
| **Nome da tabela** | ex.: `captura_indicadores_sustentabilidade` |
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
