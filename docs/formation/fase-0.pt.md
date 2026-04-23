# Fase 0 — Consolidação

**Datas:** 21–22 abril
**Duração:** 2 dias
**Horas por dia:** 3–4h

---

## Objetivo desta fase

Transformar experiência prática em conhecimento consciente.

Já fizeste o Lead Intake Router end-to-end. Isso significa que já viste na prática:
- webhook a receber JSON
- Code node a normalizar dados
- HTTP Request a chamar a Anthropic
- headers, auth, body, response parsing
- como diagnosticar erros 400, modos teste/produção

O problema é que fizeste isso a resolver problemas concretos — não a aprender formalmente.
Esta fase serve para consolidar: transformar "fiz aquilo" em "sei explicar aquilo".

---

## Dia 1 — 21 de abril

### Foco
Articular o que já sabes sobre o sistema.

### Exercício 1 — Mapa mental em papel (30 min)

Sem abrir o n8n, sem ler documentação:

Desenha no papel a sequência completa do Lead Intake Router.
Para cada node escreve:
- nome
- o que entra
- o que faz
- o que sai

Não te preocupes se não está perfeito. O objetivo é ver onde estão os buracos.

### Exercício 2 — Abrir e confirmar (45 min)

Abre o workflow no n8n.
Compara com o teu desenho.
Para cada diferença, escreve UMA frase que explica o que te faltava.

### Exercício 3 — Explicação oral (30 min)

Explica o workflow em voz alta como se estivesses a falar com um recrutador não técnico.
Usa este guia: `../01-lead-intake-router/docs/training-guide.pt.md` — secção 23.1.

Faz pelo menos 2 tentativas. A segunda deve ser mais fluida que a primeira.

### Conceitos para rever (1h)

Lê estas secções do training-guide do Lead Intake Router:
- Secção 8 — O que significa "normalizar input"
- Secção 9 — O que significa "idempotência"
- Secção 10 — O que significa "persistência"
- Secção 14 — O que é "structured output"

Não memorizes. Percebe. Se não percebes, sublinha a frase que não ficou clara e avança.

### Critério de pronto — Dia 1

Consegues explicar em 2 minutos, sem notas:
- o que faz o Lead Intake Router
- o que é um webhook
- o que é JSON
- o que é uma API call
- porque existe o Validate Output

Se travas em algum destes, lê a secção correspondente do training-guide e tenta outra vez.

---

## Dia 2 — 22 de abril

### Foco
Praticar as três formas de explicar o projeto.

### Exercício 1 — Explicação técnica (45 min)

Abre o n8n. Percorre cada node e explica em voz alta:
- o que entra
- o que faz
- o que sai
- onde pode falhar

Usa a secção 7 do training-guide como referência depois de teres tentado sozinha.

### Exercício 2 — Explicação de negócio (30 min)

Usa a secção 23.1 do training-guide.
Explica o projeto como se fosses falar com o diretor de operações de uma empresa.
Sem linguagem técnica. Foca no problema que resolve.

### Exercício 3 — Explicação de entrevista (45 min)

Lê a secção 24 do training-guide.
Pratica a resposta em voz alta. Cronometra: deve durar 60 a 90 segundos.

### Checklist de auto-avaliação

Responde a estas perguntas sem consultar nada:

1. O que faz o `Lead Intake Webhook`?
2. Porque existe `Normalize Input`?
3. Para que serve a `idempotency_key`?
4. O que verifica `Check Existing Result`?
5. Porque é que o único ponto de IA está no `HTTP Request`?
6. O que protege `Validate Output`?
7. Porque é que `Persist Result` é necessário?

Se não consegues responder a alguma: lê a secção correspondente na secção 7 e 31 do training-guide.

### Critério de pronto — Dia 2

Consegues responder às 7 perguntas acima sem hesitar mais de 5 segundos em cada uma.

---

## O que tens no fim da Fase 0

- O workflow na cabeça como sequência clara
- Capacidade de explicar para 3 audiências diferentes
- Buracos identificados (vão ser preenchidos na Fase 1)
