# Medindo a capacidade da área: a fotografia do antes

Dezembro de 2026 · Damaris Santana

Antes de mudar um processo, é preciso saber quanto ele custa. Este capítulo do case Data on Trial conta como a sobrecarga virou o ponto de partida para medir a capacidade real de uma área numa organização pública.

## Quando a sobrecarga ficou visível

No fim do ano, ficou claro para mim que o volume de demandas da área tinha passado da capacidade de uma pessoa só. Prazos curtos, reuniões e entregas disputavam as mesmas horas.

Não era um episódio isolado. Era um padrão que eu percebia, mas ainda não conseguia mostrar. E o que não se mostra dificilmente entra na conta na hora de decidir.

## O problema: uma pessoa, três áreas, tempo invisível

Sou gestora e executora, sozinha, de três áreas: sustentabilidade, acessibilidade e inclusão, e inovação. Numa empresa privada, cada uma delas seria um setor.

O trabalho que ocupa o dia não aparece em nenhum relatório:

- dias inteiros só de reuniões, sem tempo para executar;
- atas de cada reunião, com prazo curto de entrega;
- eventos obrigatórios que contam para metas institucionais;
- relatórios e questionários complexos, que levam vários dias;
- laboratórios de inovação, com briefing, execução, relatório e desdobramentos;
- interrupções constantes que quebram o ritmo.

Quando algo atrasa, a leitura é de falha individual. Sem dados, não há como mostrar que o atraso vem da capacidade, não do cuidado.

## A virada: transformar dor em dado

A pergunta mudou de “por que as entregas atrasam?” para “quanto trabalho cabe na capacidade que existe?”. Uma percepção pode ser contestada. Um registro consistente sustenta a conversa.

Decidi registrar, a partir do início do novo ciclo, cada demanda que passa pela minha mesa. Não para reclamar, mas para planejar. A conversa sobre limites e apoio vai acontecer com os dados na mão, depois de um ciclo completo da área.

A mesma percepção que revelou o problema mostrou o que medir. Quem vive o processo sabe onde procurar.

## Como a planilha foi desenhada

A regra central é uma linha por dia trabalhado em cada demanda. Uma linha, uma observação: o formato organizado (tidy) que o Power BI e o R leem sem ajuste.

| Coluna | Para que serve |
| --- | --- |
| Data | Quando o trabalho aconteceu |
| Área | Sustentabilidade, acessibilidade e inclusão, ou inovação |
| Tipo de demanda | Reunião, ata, laboratório, evento obrigatório, relatório, questionário, pedido avulso |
| Código da demanda | Liga os vários dias de um mesmo trabalho, como LAB-2027-01 |
| Etapa | Briefing, execução, relatório ou desdobramento |
| Tempo (min) | Quanto tempo aquele registro consumiu |
| Foi interrupção? | Se a demanda chegou quebrando outra tarefa |
| Complexidade | Alta, média ou baixa |
| Conta para meta? | Se o esforço alimenta uma meta institucional |

Quase tudo se escolhe numa lista, para que cada registro leve cerca de 30 segundos. Um resumo automático mostra horas por área, tipo, etapa e complexidade, os dias com três reuniões ou mais e o custo total, em horas, de cada demanda longa.

## Onde ela entra no Lean: antes e depois

O Lean começa medindo onde está o desperdício. A planilha é esse primeiro passo: a fotografia do antes.

1. **Medir o antes.** O registro do primeiro ciclo mostra para onde vai o tempo e quanto custa cada tipo de demanda.
2. **Identificar os desperdícios.** Retrabalho, reuniões que voltam aos mesmos assuntos, interrupções e cobranças repetidas deixam de ser sensação e viram horas.
3. **Mudar o processo.** Com o diagnóstico, entram propostas concretas, como dividir as atas ou reduzir as reuniões em que a chefia precisa estar.
4. **Medir o depois.** O mesmo registro, com a mesma estrutura, mostra o novo retrato.

A diferença entre as duas fotografias é o resultado do trabalho. É ela que vai provar, com números, o que mudou.

## Próximos passos

- [ ] Começar o registro no início do novo ciclo, em janeiro de 2027.
- [ ] Com dois ou três meses de dados, montar o painel em Power BI ou R.
- [ ] Levar o diagnóstico à gestão como proposta de planejamento, com soluções junto.
- [ ] Repetir a medição depois das mudanças e comparar as duas fotografias.

O que este capítulo quer mostrar é o ciclo inteiro de dados: um problema real, a coleta desenhada para ele, os dados organizados, o painel e a decisão que sai dele.
