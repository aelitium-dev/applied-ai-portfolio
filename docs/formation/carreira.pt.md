# Guia de Carreira — CDI Remote EU

## Objetivo

Este documento é o teu manual operacional para candidaturas.

Não é teoria. É uma lista de empresas, mensagens, tracking e preparação.

---

## Empresas-alvo (Abril 2026)

### Tier 1 — Match directo com o teu perfil

| Empresa | Localização | Stack | Porquê |
|---|---|---|---|
| **Powerprozesse** | Remote EU | n8n, LLMs | Aceita junior explicitamente, €36-60k, 100% remote |
| **simon&co** | Alemanha, Remote EU | n8n, Clay, Claude | GTM Engineer role, exactamente o teu stack |
| **Upvest** | Berlin, Remote EU | MCP, n8n, LLMs | Procura integração LLM via MCP — tens experiência em MCP |
| **n8n.io** | Berlin, Remote EU | n8n (a empresa) | Remote-first, valorizam builders, sem exigência de diploma |
| **Visor.ai** | Portugal, Remote | AI automation | Empresa portuguesa, stack alinhado |

### Tier 2 — Applied AI remote EU

| Empresa | Notas |
|---|---|
| **Adaptive Teams** | "Junior AI Agent Builder" — aceita junior explicitamente |
| **Lodgify** | Barcelona, remote, SaaS com automação |
| **BetterMe** | Europeia, contrata AI automation |
| **Dust.tt** | Francesa, AI workflows, mais técnico |
| **Naturtreu** | Stack similar, remote |

### Tier 3 — Ambição mais alta (para depois de ter 1-2 entrevistas feitas)

| Empresa | Notas |
|---|---|
| **Mistral AI** | França, remoto possível, mais técnico |
| **HuggingFace** | França, muito técnico — para quando tiveres mais experiência |

---

## Onde encontrar vagas

### Fontes primárias

- **LinkedIn** — filtros: "n8n" OU "AI automation" OU "workflow engineer" + Remote + Europe
- **Wellfound (AngelList)** — startups, remote, Applied AI
- **n8n Community** (community.n8n.io) — frequentemente aparecem vagas directas
- **Otta.com** — startups europeias com bom filtro remote
- **Remote.co / We Work Remotely** — vagas remote EU
- **jobs.ashbyhq.com** — muitas startups tech europeias usam Ashby

### Pesquisas LinkedIn que funcionam

```
"n8n" "remote" "Europe"
"AI automation engineer" "remote"
"workflow automation" "LLM" "remote"
"Applied AI" "n8n" OR "make" OR "zapier"
"GTM engineer" "Clay" "n8n"
"integration engineer" "AI" "remote"
```

---

## Templates de mensagem

### Candidatura (inglês — adaptar para cada empresa)

```
Subject: [Role Name] — Applied AI / n8n + Claude

Hi [Nome],

I'm applying for the [Role] position.

I build applied AI automation workflows with n8n and Claude — structured output
systems with validation, fallback handling, and human review queues.
My portfolio: lead intake classification, email triage, document review.

[2 linhas específicas sobre esta empresa — obrigatório]

Portfolio: [GitHub link]
CV: [link ou "attached"]

[Nome]
```

### Connect no LinkedIn (curta, não pedir emprego directamente)

```
Hi [Nome], I'm building applied AI workflows with n8n + Claude and following
[Company]'s work closely. Would be great to connect — I think my background
in [algo específico deles] could be relevant to what you're doing.
```

### Seguimento (após 7 dias sem resposta — enviar uma única vez)

```
Hi [Nome],

Following up on my application for [Role] sent [data].
Still very interested — happy to share more if useful.

[Nome]
```

---

## Sistema de tracking

Cria uma tabela (Notion, Google Sheets, ou Excel) com estas colunas:

| Empresa | Cargo | Data | Canal | Estado | Próximo passo | Notas |
|---|---|---|---|---|---|---|
| Powerprozesse | n8n Developer | 22 mai | LinkedIn | Enviado | Follow-up 29 mai | Mencionei Lead Intake |

### Estados possíveis

- `A enviar` — na lista mas ainda não enviado
- `Enviado` — candidatura enviada
- `Visto` — LinkedIn mostra que foi lido
- `Resposta recebida` — qualquer resposta (mesmo negativa)
- `Entrevista marcada`
- `Entrevista feita`
- `Oferta`
- `Rejeitado`
- `Desistido`

### Métrica de saúde das candidaturas

Depois de 20 candidaturas, calcula:
- Taxa de resposta: respostas / candidaturas enviadas
- Se < 10%: rever CV e targeting
- Se > 20%: o targeting está bom, foca em converter entrevistas

---

## Preparação para entrevistas técnicas

### Perguntas de sistema — responder sem hesitar

**"How does a webhook work?"**
Um webhook é um endpoint HTTP que recebe dados de um sistema externo via POST. Em vez de pedir dados periodicamente, o sistema envia-os quando algo acontece. No meu Lead Intake Router, o webhook recebe payloads de leads e despoleta o pipeline de classificação.

**"What happens if Claude returns invalid JSON?"**
O Validate Output apanha antes de causar problemas downstream. Verifica se é JSON válido, se todos os campos obrigatórios existem, e se os valores pertencem aos enums permitidos. Se algo falhar, aplica valores de fallback seguros e marca `validation_status: fallback_applied` + `needs_human_review: true`.

**"How do you handle duplicate inputs?"**
Chave de idempotência. Construo uma chave única a partir dos campos do input e verifico no storage antes de chamar a Claude. Se já existe, devolvo o resultado em cache. O short-circuit completo (saltar a chamada à API) é a próxima melhoria — a estrutura já está lá.

**"How would you scale this for high volume?"**
Substituir o static data por Postgres ou Supabase. Adicionar uma fila antes da chamada à Claude para absorver picos. Implementar o short-circuit de idempotência completo para evitar chamadas redundantes. Monitorizar latência e taxa de erro por node. A estrutura já é adequada — é um problema de hardening, não de redesign.

**"Walk me through your lead intake workflow."**
POST chega ao webhook com o payload. Normalize Input padroniza os campos. Build Idempotency Key cria a chave de deduplicação. Check Existing Result verifica no storage. Se é novo, HTTP Request envia para a Anthropic API com prompt estruturado. Validate Output verifica JSON, enums e campos obrigatórios — aplica fallback se falhar. Persist Result guarda o resultado com log de execução.

**"What's the difference between your three projects?"**
Lead Intake é classificação de inputs semi-estruturados — o lead já vem organizado, só fazemos routing. Email Triage é classificação de texto ambíguo — emails são mais difíceis, com intenção mista e urgência implícita. Document Review é extração — não só "o que é isto", mas "quais os campos específicos, há conflitos, qual o risk score". Desafios diferentes, padrões base iguais.

### Perguntas comportamentais

**"Why this area?"**
Porque combina automação operacional com IA aplicada. Não é teoria — é resolver problemas reais de negócio. Os sistemas que construí já mostram que sei integrar modelos em pipelines que precisam de ser fiáveis, não só de funcionar.

**"You don't have formal experience — how do we know you can do the job?"**
Portefólio concreto. Workflows a correr. Outputs testados. Documentação de produção. A pergunta que faço sempre é: qual é o problema que precisam de resolver? Podemos ver se o que construí é relevante para isso.

**"Where do you want to be in 2 years?"**
Especializada em Applied AI systems — integração, automação, LLMs em operações reais. Não em research ou modelos fundacionais. Em sistemas que entregam valor operacional de forma fiável.

---

## Calendário de candidaturas

| Semana | Actividade |
|---|---|
| 22–28 mai | 5 candidaturas · LinkedIn optimizado · GitHub público |
| 29 mai–4 jun | 5 candidaturas · Seguimento das primeiras · Mock interview |
| 5–11 jun | 5-10 candidaturas · Primeiras respostas esperadas |
| 12 jun+ | Ritmo 5/semana · Entrevistas a começar |

Agosto em França é morto — mas Alemanha, Países Baixos, Irlanda e Portugal não param.
Como procuras remote EU, agosto não é problema se não limitares a França.

---

## O que fazer quando receberes uma resposta positiva

1. Responder em 24h máximo
2. Confirmar disponibilidade para entrevista
3. Antes da entrevista: rever o projeto mencionado na candidatura + pesquisar a empresa (produto, equipa, funding recente)
4. Na entrevista: deixar o entrevistador falar primeiro sobre o que procuram, depois adaptar a narrativa

---

## Sinais de que algo precisa de mudar

**Se a taxa de resposta for < 10% após 20 candidaturas:**
- Rever o headline do LinkedIn
- Rever o Summary do CV (é demasiado genérico?)
- Rever o targeting (estás a candidatar-te a empresas com stack diferente do teu?)
- Pedir feedback a alguém de fora

**Se receberes entrevistas mas não avançares:**
- Identificar em que ponto paras (técnico? fit cultural? apresentação do projeto?)
- Fazer mais mock interviews
- Rever as respostas às perguntas técnicas — estás a ser específica o suficiente?

**Se não receberes nada depois de 30 candidaturas:**
- Problema de targeting ou de CV — pede ajuda para rever
- Considera Upwork em paralelo para ter referências rápidas de clientes reais
