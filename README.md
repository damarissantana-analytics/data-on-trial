<p align="center">
  <img src="assets/logo.png" alt="Data on Trial: dados à prova antes de orientar decisões" width="600">
</p>

### Dados à prova antes de orientar decisões

Venho do mundo jurídico, onde nada se sustenta sem prova, e levo essa lógica para os dados. Antes de orientar uma decisão, o dado precisa ser testado, governado e confiável.

Portfólio de transformação de áreas orientada a dados: governança e qualidade de dados, proteção de dados (LGPD), estruturação de coleta, gestão do conhecimento, gestão de mudança, indicadores estratégicos, análise e visualização.

Ferramentas: Excel, Microsoft Lists, SharePoint, Power Automate, Power BI, R com Shiny e Git.

---

## Case: De Área Operacional a Área Estratégica Orientada a Dados

> **Status:** em andamento · **Atualizado em:** 06/12/2026
>
> **Nota de transparência:** este case se baseia na minha experiência profissional real, conduzida no setor público. Os dados publicados são fictícios ou anonimizados, nenhuma pessoa ou informação interna é identificada, e o conteúdo não representa posição oficial da organização. As normas citadas são públicas.
>
> Case anonimizado conforme princípios éticos e a LGPD.

### Resumo

Ao assumir a chefia de uma área com perfil operacional, numa organização de pequeno porte e com equipe enxuta, passei a atuar como gestora e executora única de um escopo amplo de demandas. Meu desafio é transformá-la numa área estratégica orientada a dados, usando governança de dados, gestão do conhecimento e automação para ganhar eficiência e eficácia sem aumentar a equipe. O ponto de partida era anterior à análise: os dados estavam fragmentados e, em muitos casos, nem existia um instrumento de coleta. Comecei do zero, pela governança, estruturando a coleta junto com as áreas que produzem os dados, para alimentar um painel de acompanhamento de metas.

**Aplicação real e método replicável:** o caso acontece numa área de sustentabilidade, que serve de prova prática. O método, porém, não depende do tema: diagnóstico, centralização, co-criação da coleta, patrocínio executivo e painel valem para qualquer área que precise transformar dados dispersos em decisão, seja finanças, RH, operações ou compliance.

### Situação

A organização precisava comprovar o cumprimento de metas (neste caso, de sustentabilidade) definidas por um órgão regulador. As normas públicas de referência estão no [glossário](docs/glossario-base-de-conhecimento.md). Os dados para isso estavam distribuídos entre diversas áreas, em planilhas e pastas de rede, ainda sem um padrão comum e sem responsáveis formalizados.

Esse cenário tem nome: **silos de dados**. E aponta para a principal oportunidade de melhoria: estruturar a **governança de dados**, o que significa:

- criar uma fonte única da verdade;
- criar um padrão de coleta e um dicionário de dados;
- formalizar os responsáveis por cada informação;
- criar instrumentos de coleta onde eles ainda não existiam.

Nesse ponto de partida, medir o atingimento das metas dependia de consolidação manual, com muito esforço e risco de inconsistência. Estruturar a governança é o que permite chegar a indicadores confiáveis com menos esforço.

### Tarefa

Transformar uma área operacional numa unidade estratégica e orientada a dados, capaz de mostrar, com indicadores confiáveis, se a organização está atingindo as metas exigidas. Antes de qualquer painel, era preciso resolver a base: criar a estrutura de coleta.

### Ação

Comecei do zero, um passo antes da captura: desenhar como os dados seriam coletados.

Esse trabalho segue um roteiro de transformação que elaborei logo ao assumir a área, organizado em três camadas: **conhecimento, dados e visualização** (veja o [roadmap](docs/roadmap.md)). O roteiro já previa a governança de dados antes de qualquer painel, com matriz de responsabilidades e cobrança formal pela alta gestão. É exatamente a etapa em execução agora: o plano está saindo do papel conforme o desenhado.

O roadmap está em desenvolvimento contínuo e também funciona como fonte de gestão do conhecimento da área. Junto com o FAQ, a gestão do conhecimento é um dos pilares da transformação orientada a dados. [Exemplo de glossário de negócio aplicado ao contexto do case](docs/glossario-base-de-conhecimento.md).

1. **Diagnóstico:** mapeei quais dados as metas exigem e onde cada um nasce dentro da organização.
2. **Centralização:** migrei os arquivos da área, antes guardados numa unidade de rede, para um site no SharePoint organizado por tema. Com isso, a área passou a gerenciar os próprios acessos, desafogando a TI, e o acesso deixou de depender da rede interna: consigo consultar e encaminhar documentos de qualquer lugar, com a conta Microsoft, para responder com rapidez às demandas da diretoria e de outras autoridades, sem nenhuma infraestrutura extra.
3. **Co-criação com as áreas:** reuni representantes do comitê de diversidade e inclusão, da comunicação e de recursos humanos, com apoio de um analista de estatística na modelagem, e montei com eles, em tempo real, a tabela de captura. A estrutura foi ajustada à necessidade de quem preenche e alinhada aos critérios de pontuação do órgão regulador.
4. **Formalização:** encaminhei o modelo aprovado pelas áreas à alta gestão em busca de patrocínio executivo. A formalização torna o preenchimento obrigatório para as áreas e institucionaliza o processo de coleta, porque governança de dados não se sustenta só com boa vontade.

A co-criação foi decisiva: quem participa do desenho da coleta tende a aderir a ela, o que reduz retrabalho e aumenta a qualidade do dado na origem.

Após validar o modelo com as primeiras áreas, estou escalando a estrutura de coleta para toda a organização, repetindo o mesmo ciclo de diagnóstico, co-criação e formalização em cada nova área.

### Abordagem técnica

O fluxo de dados foi desenhado em quatro camadas, usando ferramentas já disponíveis no ambiente Microsoft 365 e a linguagem R, que é software livre, sem custo adicional:

```
Coleta  ──►  Armazenamento  ──►  Controle  ──►  Visualização e análise
(Lists/Excel)   (SharePoint)     (Lists/Power Automate)   (Power BI, R/Shiny)
```

1. **Coleta:** formulários estruturados em Microsoft Lists e planilhas Excel padronizadas, com campos definidos e validação na entrada.
2. **Armazenamento:** repositório central no SharePoint, como fonte única da verdade.
3. **Controle:** Lists para acompanhamento de prazos e entregas, com previsão de automação via Power Automate.
4. **Visualização e análise:** painel em Power BI lendo diretamente as tabelas de captura e mostrando o atingimento de cada meta, e tratamento, validação e análise dos dados em linguagem R, com painel interativo em Shiny (próxima etapa).

| Ferramenta | Papel no fluxo |
|---|---|
| Microsoft Lists | Coleta padronizada e controle de prazos |
| Excel | Tabelas de captura com estrutura fixa |
| SharePoint | Repositório central dos dados |
| Power Automate | Automação de lembretes e fluxos (próxima etapa) |
| Power BI | Painel de acompanhamento de metas |
| Linguagem R | Tratamento, validação e análise dos dados coletados (próxima etapa) |
| Shiny (R) | Painel interativo de análise dos indicadores (próxima etapa) |

Este portfólio reproduz o caso real com dados fictícios: a **linguagem R** gera os dados com a mesma estrutura da coleta ([`scripts/gerar_dados_ficticios.R`](scripts/gerar_dados_ficticios.R)), e o painel em **Shiny** é construído sobre eles, sem expor nenhuma informação real.

A estrutura dos campos coletados segue o [modelo de dicionário de dados](docs/dicionario-de-dados.md).

### Resultados e próximos passos

O principal resultado até agora é a base: as áreas responsáveis aprovaram uma estrutura de coleta única, alinhada aos critérios de pontuação, e o modelo seguiu para validação da alta gestão.

**Status atual:** estrutura validada com as áreas, aguardando formalização pela alta gestão. A tabela ainda não começou a ser alimentada; o preenchimento passa a valer após a determinação formal.

- Tabela de captura co-criada com as áreas que produzem os dados.
- Início da centralização dos arquivos num repositório único.
- Controle de prazos estruturado em Lists.

**Próximos passos:**

- [ ] Colocar a coleta em operação após a aprovação.
- [ ] Construir o painel em Power BI para acompanhar o atingimento das metas.
- [ ] Tratar, validar e analisar os dados em linguagem R e construir o painel interativo em Shiny.
- [ ] Automatizar lembretes e prazos com Power Automate.
- [ ] Medir ganhos: número de áreas enviando dados padronizados e tempo economizado na elaboração de relatórios.

### Competências demonstradas

- **Governança de dados:** definição de padrões, responsáveis e fonte única da verdade.
- **Engenharia de coleta:** desenho de instrumentos estruturados antes da análise.
- **Gestão de stakeholders:** co-criação com as áreas e articulação com a alta gestão.
- **Visão de negócio:** dados conectados diretamente às metas da organização, com método aplicável a qualquer área.
- **Ferramentas:** Microsoft Lists, Excel, SharePoint, Power Automate, Power BI e linguagem R com Shiny.
- **IA generativa** como apoio de produtividade: Microsoft Copilot (Excel, Teams e SharePoint) e Claude / Claude Code (documentação, apoio ao código em R e versionamento). Diagnóstico, escolha de métodos, modelagem dos dados, validação e anonimização são decisões da autora.

---

## Dados

Os dados deste repositório são **fictícios**. O arquivo [`data/registro_acoes_ficticio.csv`](data/registro_acoes_ficticio.csv) tem 150 registros gerados pelo script [`scripts/gerar_dados_ficticios.R`](scripts/gerar_dados_ficticios.R), que segue a mesma estrutura da tabela real de coleta usada na aplicação prática do método (a área de sustentabilidade), descrita no [dicionário de dados](docs/dicionario-de-dados.md#tabela-de-registro-de-ações). O script usa uma semente fixa, então gera sempre o mesmo resultado:

```
Rscript scripts/gerar_dados_ficticios.R
```

Cuidados de LGPD: os nomes de palestrantes são inventados, cada pessoa é identificada por um código mascarado (`PAL-0001`) e não há CPF nem outros documentos. Sexo e raça são tratados como dados pessoais sensíveis, usados apenas para indicadores de diversidade. Unidades, colegiados e links (`https://exemplo.com/...`) são genéricos e não identificam nenhuma instituição real.

## Metodologia: Lean

Antes de construir indicadores, o projeto aplica princípios do **Lean** para entender o processo real, eliminar registros que não agregam valor e padronizar a coleta. Um dado confiável depende de um processo organizado. Por isso o Lean vem antes do dashboard.

O detalhamento está em [`docs/metodologia-lean.md`](docs/metodologia-lean.md) e as fases do projeto estão no [`docs/roadmap.md`](docs/roadmap.md).

## Medindo a capacidade da área

Antes de mudar um processo, é preciso saber quanto ele custa. Este capítulo mostra como a sobrecarga de uma área conduzida por uma só pessoa virou um problema de dados, com uma planilha desenhada para registrar o tempo gasto em cada demanda. O registro começa em janeiro de 2027 e será a fotografia do antes, para comparar com o depois das melhorias.

Leia o capítulo completo em [`docs/medindo-capacidade-area.md`](docs/medindo-capacidade-area.md).

## Estrutura do repositório

```
data-on-trial/
├── README.md                     # O case e a visão geral do portfólio
├── docs/
│   ├── roadmap.md                # Roteiro de transformação em três camadas
│   ├── dicionario-de-dados.md    # Modelo de dicionário de dados
│   ├── glossario-base-de-conhecimento.md  # Glossário, normas e regras de registro
│   └── metodologia-lean.md       # Metodologia Lean aplicada ao case
├── data/
│   ├── registro_acoes_ficticio.csv  # Dados fictícios da tabela de registro de ações
│   ├── raw/                      # Dados brutos (não versionados)
│   └── processed/                # Dados tratados (não versionados)
└── scripts/
    └── gerar_dados_ficticios.R   # Gera o CSV fictício (R)
```

Nenhum dado real da organização é publicado neste repositório.

## Autoria

Damaris Santana · [LinkedIn](https://www.linkedin.com/in/daalvesantana/) · [GitHub](https://github.com/damarissantana-analytics)
