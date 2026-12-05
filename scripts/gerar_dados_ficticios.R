# Gera a Tabela de registro de ações com dados 100% fictícios.
#
# Segue a estrutura descrita em docs/dicionario-de-dados.md. Usa apenas R base
# (nenhum pacote extra) e uma semente fixa, então o resultado é sempre o mesmo.
#
# Uso (a partir da raiz do repositório):
#   Rscript scripts/gerar_dados_ficticios.R
#   Rscript scripts/gerar_dados_ficticios.R 150 data/registro_acoes_ficticio.csv
#
# O arquivo está em UTF-8 (tem acentos). No Windows, use R 4.2 ou superior.

if (!isTRUE(l10n_info()[["UTF-8"]])) {
  warning("A sessão do R não está em UTF-8; os acentos podem sair errados no CSV.")
}

args <- commandArgs(trailingOnly = TRUE)

SEMENTE <- 2026L
N_REGISTROS <- if (length(args) >= 1) as.integer(args[1]) else 150L
SAIDA <- if (length(args) >= 2) args[2] else file.path("data", "registro_acoes_ficticio.csv")
N_PALESTRANTES <- 60L
# Data usada para decidir se um evento já aconteceu (situação). Fixa para reprodutibilidade.
DATA_REFERENCIA <- as.Date("2026-12-05")
PERIODO_INICIO <- as.Date("2025-01-01")
PERIODO_FIM <- as.Date("2026-12-31")

COLUNAS <- c(
  "indice", "tipo_evento", "formato", "tema_evento", "descricao",
  "data_inicio", "data_final", "colegiado", "unidade", "nome_palestrante",
  "sexo", "raca", "id_palestrante", "colaborador_interno", "link_acesso",
  "link_programacao", "integra_campanha", "campanha", "situacao"
)

# tipo_evento: peso e duração mínima e máxima em dias
TIPOS_EVENTO <- list(
  "Palestra"         = list(peso = 30, dur_min = 1, dur_max = 1),
  "Roda de conversa" = list(peso = 20, dur_min = 1, dur_max = 1),
  "Oficina"          = list(peso = 15, dur_min = 1, dur_max = 2),
  "Webinar"          = list(peso = 15, dur_min = 1, dur_max = 1),
  "Seminário"        = list(peso = 10, dur_min = 1, dur_max = 3),
  "Curso"            = list(peso = 10, dur_min = 2, dur_max = 10)
)

FORMATOS <- c("Presencial" = 45, "On-line" = 35, "Híbrido" = 20)
# Tipos com formato fixo (um webinar é sempre on-line).
FORMATO_FIXO <- c("Webinar" = "On-line")

# Feriados nacionais de data fixa (MM-DD): ações não começam nesses dias.
FERIADOS_FIXOS <- c("01-01", "04-21", "05-01", "09-07", "10-12", "11-02", "11-15", "11-20", "12-25")

# tema -> colegiados que costumam promover o tema
TEMAS <- list(
  "Equidade de gênero" = c("Comitê de Diversidade", "Comitê de Equidade de Gênero e Raça"),
  "Igualdade racial" = c("Comitê de Diversidade", "Comitê de Equidade de Gênero e Raça"),
  "Inclusão de pessoas com deficiência" = c("Comitê de Diversidade", "Comissão de Acessibilidade"),
  "Diversidade LGBTQIA+" = "Comitê de Diversidade",
  "Saúde mental e bem-estar" = "Comitê de Saúde e Bem-estar",
  "Prevenção ao assédio" = c("Comitê de Diversidade", "Comitê de Saúde e Bem-estar"),
  "Etarismo e gerações" = "Comitê de Diversidade",
  "Sustentabilidade ambiental" = "Comitê de Sustentabilidade",
  "Consumo consciente" = "Comitê de Sustentabilidade"
)

# campanha -> mês em que ocorre e temas que a campanha abrange
CAMPANHAS <- list(
  "Março das Mulheres"      = list(mes = 3,  temas = c("Equidade de gênero", "Prevenção ao assédio")),
  "Semana do Meio Ambiente" = list(mes = 6,  temas = c("Consumo consciente", "Sustentabilidade ambiental")),
  "Mês do Orgulho"          = list(mes = 6,  temas = "Diversidade LGBTQIA+"),
  "Agosto Lilás"            = list(mes = 8,  temas = c("Equidade de gênero", "Prevenção ao assédio")),
  "Setembro Amarelo"        = list(mes = 9,  temas = "Saúde mental e bem-estar"),
  "Setembro Verde"          = list(mes = 9,  temas = "Inclusão de pessoas com deficiência"),
  "Novembro Negro"          = list(mes = 11, temas = "Igualdade racial")
)

DESCRICOES <- c(
  "Palestra"         = "Palestra sobre {tema} para o público interno.",
  "Roda de conversa" = "Roda de conversa sobre {tema}, com troca de experiências entre participantes.",
  "Oficina"          = "Oficina prática sobre {tema}, com atividades em grupo.",
  "Webinar"          = "Webinar sobre {tema}, transmitido ao vivo com espaço para perguntas.",
  "Seminário"        = "Seminário sobre {tema}, com mesas de debate e convidados.",
  "Curso"            = "Curso de capacitação em {tema}, dividido em módulos."
)

UNIDADES <- paste("Unidade", LETTERS[1:6])

SEXOS <- c("Feminino" = 55, "Masculino" = 40, "Prefere não informar" = 5)
# Categorias de cor ou raça do IBGE, mais a opção de não informar.
RACAS <- c("Branca" = 38, "Parda" = 32, "Preta" = 20, "Amarela" = 4, "Indígena" = 3,
           "Prefere não informar" = 3)

# Nomes fictícios combinados ao acaso; não se referem a pessoas reais.
NOMES_FEMININOS <- c("Alice", "Beatriz", "Camila", "Daniela", "Elisa", "Fernanda", "Gabriela",
                     "Helena", "Isadora", "Juliana", "Larissa", "Marina", "Natália", "Olívia",
                     "Patrícia", "Renata", "Sofia", "Tatiana", "Valéria", "Yasmin")
NOMES_MASCULINOS <- c("André", "Bruno", "Caio", "Diego", "Eduardo", "Felipe", "Gustavo",
                      "Henrique", "Igor", "João", "Leonardo", "Marcelo", "Nicolas", "Otávio",
                      "Paulo", "Rafael", "Samuel", "Thiago", "Vinícius", "Wagner")
SOBRENOMES <- c("Albuquerque", "Barros", "Campos", "Duarte", "Esteves", "Falcão", "Guimarães",
                "Horta", "Junqueira", "Lacerda", "Macedo", "Nogueira", "Paixão", "Quintela",
                "Rezende", "Siqueira", "Toledo", "Valadares", "Xavier", "Zanetti")

# Sorteia um elemento de um vetor (sem o comportamento especial de sample() com tamanho 1)
sortear <- function(valores) valores[sample.int(length(valores), 1)]

# Escolhe um nome de um vetor nomeado c(valor = peso)
escolher <- function(pesos) names(pesos)[sample.int(length(pesos), 1, prob = pesos)]

# Cria um cadastro fixo de palestrantes, para que a mesma pessoa repita os mesmos dados
gerar_palestrantes <- function(quantidade) {
  nomes_usados <- character(0)
  linhas <- lapply(seq_len(quantidade), function(numero) {
    sexo <- escolher(SEXOS)
    primeiros <- switch(sexo,
                        "Feminino" = NOMES_FEMININOS,
                        "Masculino" = NOMES_MASCULINOS,
                        c(NOMES_FEMININOS, NOMES_MASCULINOS))
    repeat {
      nome <- paste(sortear(primeiros), sortear(SOBRENOMES))
      if (!(nome %in% nomes_usados)) break
    }
    nomes_usados <<- c(nomes_usados, nome)
    data.frame(
      id_palestrante = sprintf("PAL-%04d", numero),
      nome_palestrante = nome,
      sexo = sexo,
      raca = escolher(RACAS),
      colaborador_interno = if (runif(1) < 0.6) "Sim" else "Não",
      stringsAsFactors = FALSE
    )
  })
  do.call(rbind, linhas)
}

# data_inicio em dia útil, fora de feriado; data_final >= data_inicio, sem passar do período
gerar_datas <- function(tipo_evento) {
  t <- TIPOS_EVENTO[[tipo_evento]]
  duracao <- t$dur_min + sample.int(t$dur_max - t$dur_min + 1, 1) - 1
  ultimo_inicio <- PERIODO_FIM - (duracao - 1)
  repeat {
    inicio <- PERIODO_INICIO + sample.int(as.integer(ultimo_inicio - PERIODO_INICIO) + 1, 1) - 1
    dia_semana <- as.integer(format(inicio, "%u")) # 1 = segunda ... 7 = domingo
    if (dia_semana <= 5 && !(format(inicio, "%m-%d") %in% FERIADOS_FIXOS)) break
  }
  list(inicio = inicio, final = inicio + (duracao - 1))
}

gerar_situacao <- function(data_inicio, data_final) {
  if (data_inicio > DATA_REFERENCIA) return(escolher(c("Agendado" = 90, "Adiado" = 6, "Cancelado" = 4)))
  if (data_final >= DATA_REFERENCIA) return("Em andamento")
  escolher(c("Realizado" = 88, "Cancelado" = 7, "Adiado" = 5))
}

gerar_registro <- function(palestrantes) {
  tipo_evento <- escolher(vapply(TIPOS_EVENTO, function(t) t$peso, numeric(1)))
  formato <- if (tipo_evento %in% names(FORMATO_FIXO)) FORMATO_FIXO[[tipo_evento]] else escolher(FORMATOS)
  datas <- gerar_datas(tipo_evento)

  # Campanhas do mês do evento: a maioria dos eventos nesse mês segue o tema da campanha.
  mes <- as.integer(format(datas$inicio, "%m"))
  campanhas_do_mes <- names(CAMPANHAS)[vapply(CAMPANHAS, function(c) c$mes == mes, logical(1))]
  campanha <- ""
  if (length(campanhas_do_mes) > 0 && runif(1) < 0.75) {
    campanha <- sortear(campanhas_do_mes)
    tema <- sortear(sort(CAMPANHAS[[campanha]]$temas))
  } else {
    tema <- sortear(names(TEMAS))
  }

  p <- palestrantes[sample.int(nrow(palestrantes), 1), ]

  data.frame(
    indice = NA_integer_,
    tipo_evento = tipo_evento,
    formato = formato,
    tema_evento = tema,
    descricao = sub("{tema}", tolower(tema), DESCRICOES[[tipo_evento]], fixed = TRUE),
    data_inicio = datas$inicio,
    data_final = datas$final,
    colegiado = sortear(TEMAS[[tema]]),
    unidade = sortear(UNIDADES),
    nome_palestrante = p$nome_palestrante,
    sexo = p$sexo,
    raca = p$raca,
    id_palestrante = p$id_palestrante,
    colaborador_interno = p$colaborador_interno,
    # Link de acesso só existe para eventos com transmissão (preenchido após a numeração).
    tem_link_acesso = formato != "Presencial",
    tem_link_programacao = runif(1) < 0.7,
    integra_campanha = if (campanha != "") "Sim" else "Não",
    campanha = campanha,
    situacao = gerar_situacao(datas$inicio, datas$final),
    stringsAsFactors = FALSE
  )
}

gerar_registros <- function(quantidade) {
  set.seed(SEMENTE, kind = "Mersenne-Twister", normal.kind = "Inversion", sample.kind = "Rejection")
  palestrantes <- gerar_palestrantes(N_PALESTRANTES)
  d <- do.call(rbind, lapply(seq_len(quantidade), function(i) gerar_registro(palestrantes)))
  # Ordena por data, como num registro real, e numera (índice e links) depois de ordenar.
  d <- d[order(d$data_inicio, d$data_final), ]
  d$indice <- seq_len(nrow(d))
  codigo <- sprintf("evento-%03d", d$indice)
  d$link_acesso <- ifelse(d$tem_link_acesso, paste0("https://exemplo.com/", codigo), "")
  d$link_programacao <- ifelse(d$tem_link_programacao, paste0("https://exemplo.com/", codigo, "/programacao"), "")
  d$data_inicio <- format(d$data_inicio, "%Y-%m-%d")
  d$data_final <- format(d$data_final, "%Y-%m-%d")
  d <- d[, COLUNAS]
  rownames(d) <- NULL
  d
}

# Confere as regras de coerência descritas no dicionário de dados
validar <- function(d) {
  stopifnot(
    all(d$data_final >= d$data_inicio),
    all((d$campanha != "") == (d$integra_campanha == "Sim")),
    all((d$link_acesso != "") == (d$formato != "Presencial")),
    all(d$formato[d$tipo_evento == "Webinar"] == "On-line"),
    all(d$colaborador_interno %in% c("Sim", "Não")),
    all(grepl("^PAL-[0-9]{4}$", d$id_palestrante)),
    all(d$link_acesso == "" | startsWith(d$link_acesso, "https://exemplo.com/")),
    all(d$link_programacao == "" | startsWith(d$link_programacao, "https://exemplo.com/"))
  )
  # O mesmo id_palestrante sempre traz o mesmo nome, sexo, raça e vínculo
  pessoas <- unique(d[, c("id_palestrante", "nome_palestrante", "sexo", "raca", "colaborador_interno")])
  stopifnot(!anyDuplicated(pessoas$id_palestrante))
  invisible(TRUE)
}

# Grava CSV em UTF-8, com aspas só quando o campo tem vírgula, aspas ou quebra de linha
escrever_csv <- function(d, caminho) {
  proteger <- function(x) {
    x <- as.character(x)
    precisa <- grepl('[",\n]', x)
    x[precisa] <- paste0('"', gsub('"', '""', x[precisa], fixed = TRUE), '"')
    x
  }
  linhas <- c(paste(names(d), collapse = ","),
              do.call(paste, c(lapply(d, proteger), sep = ",")))
  dir.create(dirname(caminho), showWarnings = FALSE, recursive = TRUE)
  con <- file(caminho, open = "wb")
  on.exit(close(con))
  writeLines(enc2utf8(linhas), con, sep = "\n", useBytes = TRUE)
}

registros <- gerar_registros(N_REGISTROS)
validar(registros)
escrever_csv(registros, SAIDA)
cat(sprintf("%d registros salvos em %s\n", nrow(registros), SAIDA))
