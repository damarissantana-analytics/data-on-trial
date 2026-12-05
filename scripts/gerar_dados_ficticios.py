"""Gera a Tabela de registro de ações com dados 100% fictícios.

Segue a estrutura descrita em docs/dicionario-de-dados.md. Usa apenas a
biblioteca padrão do Python e uma semente fixa, então o resultado é sempre o mesmo.

Uso:
    python scripts/gerar_dados_ficticios.py
    python scripts/gerar_dados_ficticios.py --registros 150 --saida data/registro_acoes_ficticio.csv
"""

import argparse
import csv
import random
from datetime import date, timedelta
from pathlib import Path

SEMENTE = 2026
N_REGISTROS = 150
N_PALESTRANTES = 60
# Data usada para decidir se um evento já aconteceu (situação). Fixa para reprodutibilidade.
DATA_REFERENCIA = date(2026, 12, 5)
PERIODO_INICIO = date(2025, 1, 1)
PERIODO_FIM = date(2026, 12, 31)

RAIZ = Path(__file__).resolve().parent.parent
SAIDA_PADRAO = RAIZ / "data" / "registro_acoes_ficticio.csv"

COLUNAS = [
    "indice", "tipo_evento", "formato", "tema_evento", "descricao",
    "data_inicio", "data_final", "colegiado", "unidade", "nome_palestrante",
    "sexo", "raca", "id_palestrante", "colaborador_interno", "link_acesso",
    "link_programacao", "integra_campanha", "campanha", "situacao",
]

# tipo_evento -> (peso, duração mínima em dias, duração máxima em dias)
TIPOS_EVENTO = {
    "Palestra": (30, 1, 1),
    "Roda de conversa": (20, 1, 1),
    "Oficina": (15, 1, 2),
    "Webinar": (15, 1, 1),
    "Seminário": (10, 1, 3),
    "Curso": (10, 2, 10),
}

FORMATOS = {"Presencial": 45, "On-line": 35, "Híbrido": 20}
# Tipos com formato fixo (um webinar é sempre on-line).
FORMATO_FIXO = {"Webinar": "On-line"}

# Feriados nacionais de data fixa (mês, dia): ações não começam nesses dias.
FERIADOS_FIXOS = {(1, 1), (4, 21), (5, 1), (9, 7), (10, 12), (11, 2), (11, 15), (11, 20), (12, 25)}

# tema -> colegiados que costumam promover o tema
TEMAS = {
    "Equidade de gênero": ["Comitê de Diversidade", "Comitê de Equidade de Gênero e Raça"],
    "Igualdade racial": ["Comitê de Diversidade", "Comitê de Equidade de Gênero e Raça"],
    "Inclusão de pessoas com deficiência": ["Comitê de Diversidade", "Comissão de Acessibilidade"],
    "Diversidade LGBTQIA+": ["Comitê de Diversidade"],
    "Saúde mental e bem-estar": ["Comitê de Saúde e Bem-estar"],
    "Prevenção ao assédio": ["Comitê de Diversidade", "Comitê de Saúde e Bem-estar"],
    "Etarismo e gerações": ["Comitê de Diversidade"],
    "Sustentabilidade ambiental": ["Comitê de Sustentabilidade"],
    "Consumo consciente": ["Comitê de Sustentabilidade"],
}

# campanha -> (mês em que ocorre, temas que a campanha abrange)
CAMPANHAS = {
    "Março das Mulheres": (3, {"Equidade de gênero", "Prevenção ao assédio"}),
    "Semana do Meio Ambiente": (6, {"Sustentabilidade ambiental", "Consumo consciente"}),
    "Mês do Orgulho": (6, {"Diversidade LGBTQIA+"}),
    "Agosto Lilás": (8, {"Equidade de gênero", "Prevenção ao assédio"}),
    "Setembro Amarelo": (9, {"Saúde mental e bem-estar"}),
    "Setembro Verde": (9, {"Inclusão de pessoas com deficiência"}),
    "Novembro Negro": (11, {"Igualdade racial"}),
}

DESCRICOES = {
    "Palestra": "Palestra sobre {tema} para o público interno.",
    "Roda de conversa": "Roda de conversa sobre {tema}, com troca de experiências entre participantes.",
    "Oficina": "Oficina prática sobre {tema}, com atividades em grupo.",
    "Webinar": "Webinar sobre {tema}, transmitido ao vivo com espaço para perguntas.",
    "Seminário": "Seminário sobre {tema}, com mesas de debate e convidados.",
    "Curso": "Curso de capacitação em {tema}, dividido em módulos.",
}

UNIDADES = [f"Unidade {letra}" for letra in "ABCDEF"]

SEXOS = {"Feminino": 55, "Masculino": 40, "Prefere não informar": 5}
# Categorias de cor ou raça do IBGE, mais a opção de não informar.
RACAS = {"Branca": 38, "Parda": 32, "Preta": 20, "Amarela": 4, "Indígena": 3, "Prefere não informar": 3}

# Nomes fictícios combinados ao acaso; não se referem a pessoas reais.
NOMES_FEMININOS = [
    "Alice", "Beatriz", "Camila", "Daniela", "Elisa", "Fernanda", "Gabriela", "Helena",
    "Isadora", "Juliana", "Larissa", "Marina", "Natália", "Olívia", "Patrícia", "Renata",
    "Sofia", "Tatiana", "Valéria", "Yasmin",
]
NOMES_MASCULINOS = [
    "André", "Bruno", "Caio", "Diego", "Eduardo", "Felipe", "Gustavo", "Henrique",
    "Igor", "João", "Leonardo", "Marcelo", "Nicolas", "Otávio", "Paulo", "Rafael",
    "Samuel", "Thiago", "Vinícius", "Wagner",
]
SOBRENOMES = [
    "Albuquerque", "Barros", "Campos", "Duarte", "Esteves", "Falcão", "Guimarães",
    "Horta", "Junqueira", "Lacerda", "Macedo", "Nogueira", "Paixão", "Quintela",
    "Rezende", "Siqueira", "Toledo", "Valadares", "Xavier", "Zanetti",
]


def escolher(rng, pesos):
    """Escolhe uma chave de um dicionário {valor: peso}."""
    return rng.choices(list(pesos), weights=list(pesos.values()))[0]


def gerar_palestrantes(rng, quantidade):
    """Cria um cadastro fixo de palestrantes, para que a mesma pessoa repita os mesmos dados."""
    palestrantes = []
    nomes_usados = set()
    for numero in range(1, quantidade + 1):
        sexo = escolher(rng, SEXOS)
        while True:
            if sexo == "Feminino":
                primeiro = rng.choice(NOMES_FEMININOS)
            elif sexo == "Masculino":
                primeiro = rng.choice(NOMES_MASCULINOS)
            else:
                primeiro = rng.choice(NOMES_FEMININOS + NOMES_MASCULINOS)
            nome = f"{primeiro} {rng.choice(SOBRENOMES)}"
            if nome not in nomes_usados:
                nomes_usados.add(nome)
                break
        palestrantes.append({
            "id_palestrante": f"PAL-{numero:04d}",
            "nome_palestrante": nome,
            "sexo": sexo,
            "raca": escolher(rng, RACAS),
            "colaborador_interno": "Sim" if rng.random() < 0.6 else "Não",
        })
    return palestrantes


def data_aleatoria(rng, inicio, fim):
    return inicio + timedelta(days=rng.randint(0, (fim - inicio).days))


def gerar_datas(rng, tipo_evento):
    """data_inicio em dia útil, fora de feriado; data_final >= data_inicio, sem passar do período."""
    _, dur_min, dur_max = TIPOS_EVENTO[tipo_evento]
    duracao = rng.randint(dur_min, dur_max)
    while True:
        inicio = data_aleatoria(rng, PERIODO_INICIO, PERIODO_FIM - timedelta(days=duracao - 1))
        if inicio.weekday() < 5 and (inicio.month, inicio.day) not in FERIADOS_FIXOS:
            break
    return inicio, inicio + timedelta(days=duracao - 1)


def gerar_situacao(rng, data_inicio, data_final):
    if data_inicio > DATA_REFERENCIA:
        return escolher(rng, {"Agendado": 90, "Adiado": 6, "Cancelado": 4})
    if data_final >= DATA_REFERENCIA:
        return "Em andamento"
    return escolher(rng, {"Realizado": 88, "Cancelado": 7, "Adiado": 5})


def gerar_registro(rng, indice, palestrantes):
    tipo_evento = escolher(rng, {tipo: peso for tipo, (peso, _, _) in TIPOS_EVENTO.items()})
    formato = FORMATO_FIXO.get(tipo_evento) or escolher(rng, FORMATOS)
    data_inicio, data_final = gerar_datas(rng, tipo_evento)

    # Campanhas do mês do evento: a maioria dos eventos nesse mês segue o tema da campanha.
    campanhas_do_mes = [nome for nome, (mes, _) in CAMPANHAS.items() if mes == data_inicio.month]
    campanha = ""
    if campanhas_do_mes and rng.random() < 0.75:
        campanha = rng.choice(campanhas_do_mes)
        tema = rng.choice(sorted(CAMPANHAS[campanha][1]))
    else:
        tema = rng.choice(list(TEMAS))

    palestrante = rng.choice(palestrantes)
    codigo = f"evento-{indice:03d}"

    # Os links usam o índice, então este registro é renumerado depois da ordenação.
    return {
        "indice": indice,
        "tipo_evento": tipo_evento,
        "formato": formato,
        "tema_evento": tema,
        "descricao": DESCRICOES[tipo_evento].format(tema=tema.lower()),
        "data_inicio": data_inicio.isoformat(),
        "data_final": data_final.isoformat(),
        "colegiado": rng.choice(TEMAS[tema]),
        "unidade": rng.choice(UNIDADES),
        **{campo: palestrante[campo] for campo in
           ("nome_palestrante", "sexo", "raca", "id_palestrante", "colaborador_interno")},
        # Link de acesso só existe para eventos com transmissão.
        "link_acesso": f"https://exemplo.com/{codigo}" if formato != "Presencial" else "",
        "link_programacao": f"https://exemplo.com/{codigo}/programacao" if rng.random() < 0.7 else "",
        "integra_campanha": "Sim" if campanha else "Não",
        "campanha": campanha,
        "situacao": gerar_situacao(rng, data_inicio, data_final),
    }


def gerar_registros(quantidade, semente=SEMENTE):
    rng = random.Random(semente)
    palestrantes = gerar_palestrantes(rng, N_PALESTRANTES)
    registros = [gerar_registro(rng, 0, palestrantes) for _ in range(quantidade)]
    # Ordena por data, como num registro real, e numera (índice e links) depois de ordenar.
    registros.sort(key=lambda r: (r["data_inicio"], r["data_final"]))
    for indice, registro in enumerate(registros, start=1):
        registro["indice"] = indice
        for campo in ("link_acesso", "link_programacao"):
            registro[campo] = registro[campo].replace("evento-000", f"evento-{indice:03d}")
    return registros


def validar(registros):
    """Confere as regras de coerência descritas no dicionário de dados."""
    for r in registros:
        assert r["data_final"] >= r["data_inicio"], r
        assert (r["campanha"] != "") == (r["integra_campanha"] == "Sim"), r
        assert (r["link_acesso"] != "") == (r["formato"] != "Presencial"), r
        assert r["tipo_evento"] not in FORMATO_FIXO or r["formato"] == FORMATO_FIXO[r["tipo_evento"]], r
        assert r["colaborador_interno"] in ("Sim", "Não"), r
        assert r["id_palestrante"].startswith("PAL-") and len(r["id_palestrante"]) == 8, r
        for campo in ("link_acesso", "link_programacao"):
            assert r[campo] == "" or r[campo].startswith("https://exemplo.com/"), r


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--registros", type=int, default=N_REGISTROS)
    parser.add_argument("--saida", type=Path, default=SAIDA_PADRAO)
    args = parser.parse_args()

    registros = gerar_registros(args.registros)
    validar(registros)

    args.saida.parent.mkdir(parents=True, exist_ok=True)
    with args.saida.open("w", encoding="utf-8", newline="") as arquivo:
        escritor = csv.DictWriter(arquivo, fieldnames=COLUNAS)
        escritor.writeheader()
        escritor.writerows(registros)

    print(f"{len(registros)} registros salvos em {args.saida}")


if __name__ == "__main__":
    main()
