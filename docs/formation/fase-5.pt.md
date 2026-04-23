# Fase 5 — Portfolio, CV, Candidaturas

**Datas:** 22–30 maio
**Duração:** 9 dias
**Horas por dia:** 3–4h

---

## Objetivo desta fase

Transformar o trabalho técnico em valor profissional visível.

Tens 3 projetos. Esta fase torna-os candidatáveis.

---

## Dia 1 — 22 de maio — GitHub: estrutura e README do portfolio

### Objetivo
Criar (ou organizar) o repositório GitHub público que vai acompanhar todas as candidaturas.

### Estrutura do repositório

```
applied-ai-portfolio/
├── README.md                         ← portfolio overview (em inglês)
├── 01-lead-intake-router/
│   ├── README.md
│   ├── workflow/
│   └── docs/
├── 02-email-triage-agent/
│   ├── README.md
│   ├── workflow/
│   └── docs/
└── 03-document-review-pipeline/
    ├── README.md
    ├── workflow/
    └── docs/
```

### README do portfolio (raiz) — conteúdo

```markdown
# Applied AI Automation Portfolio

Three applied AI workflows built with n8n and Claude, focused on production-oriented
automation for business operations.

## Projects

### 1. Lead Intake Router
Classifies and routes inbound leads using structured LLM output with validation,
idempotency, and persistence.
→ [View project](01-lead-intake-router/README.md)

### 2. Email Triage Agent
Transforms unstructured inbound emails into operational routing decisions,
with rule-based safeguards for legal/compliance cases.
→ [View project](02-email-triage-agent/README.md)

### 3. Document Review Pipeline
Extracts structured fields from semi-structured business documents, scores risk,
and triggers human review — combining LLM extraction with deterministic validation.
→ [View project](03-document-review-pipeline/README.md)

## Common Patterns

All three projects demonstrate:
- Structured JSON output over free-form model responses
- Output validation with safe fallback
- Human review queues for uncertain cases
- Idempotency and persistence
- Production-oriented documentation

## Stack

n8n · Anthropic Claude API · JSON · PowerShell (testing)
```

### Passos

1. Criar repositório GitHub público chamado `applied-ai-portfolio`
2. Inicializar com o conteúdo da pasta existente
3. Adicionar README na raiz
4. Confirmar que os 3 READMEs dos projetos estão legíveis no GitHub

### Critério de pronto

Repositório GitHub público acessível com README da raiz e os 3 READMEs dos projetos.

---

## Dia 2 — 23 de maio — CV em inglês

### Objetivo
CV de 1 página, formato europeu, em inglês.

### Estrutura

```
[NOME]
[email] · [LinkedIn URL] · [GitHub URL]
Remote / France-based

SUMMARY
AI Automation Engineer with hands-on experience building production-oriented workflows
using n8n and Claude. Specialised in structured output systems, output validation,
and operational automation for business operations.

PROJECTS
Applied AI Portfolio · n8n + Claude · github.com/[username]/applied-ai-portfolio
Built three automation workflows: lead intake classification, email triage, and document
review — all with output validation, fallback handling, and human review queues.
Key patterns: webhook integration, LLM structured output, JSON schema validation,
idempotency, persistence, error handling.

[Experiência anterior relevante]
Reformula para mostrar transferable skills: gestão de processos, análise, comunicação,
multilíngue, capacidade de execução autónoma.

SKILLS
n8n · Anthropic Claude API · JSON · Webhook integration · Prompt engineering
Structured output · REST APIs · PowerShell · Output validation · Error handling

LANGUAGES
Portuguese (native) · French (fluent) · English (fluent)
```

### Regras do CV

- Máximo 1 página
- Sem "AI enthusiast", "passionate about", "eager to learn" — demasiado genérico
- Sem objetivos em vez de resultados
- Cada bullet point deve ter: o que fizeste + o resultado ou o porquê

### Critério de pronto

CV de 1 página escrito, revisto, guardado como PDF em inglês.

---

## Dia 3 — 24 de maio — CV em francês

### Objetivo
Versão francesa do CV para candidaturas a empresas francesas ou FR-first.

Nota: para vagas remote-first europeias não francesas, o CV em inglês é suficiente.

### Adaptações para CV em francês

- Título: "Ingénieure en automatisation IA" ou "AI Workflow Engineer"
- Summary: mais direto, menos "passionate" — os recrutadores franceses preferem factos
- Evitar false friends: "expérience" em francês pode parecer mais formal que em inglês
- Incluir: "statut autoentrepreneur" se relevante (mostra iniciativa profissional)
- Formato: Nom, Prénom — formato europeu padrão

### Critério de pronto

CV em francês de 1 página escrito e guardado como PDF.

---

## Dia 4 — 25 de maio — LinkedIn

### Objetivo
LinkedIn otimizado para aparecer em pesquisas de recrutadores.

### Campos críticos

**Headline (120 chars — usa estes exactamente ou adapta):**
```
AI Automation Engineer · n8n + Claude · Workflow Integration · Open to Remote EU
```

**About (os primeiros 300 chars são visíveis sem clicar):**
```
I build AI automation workflows that solve real operational problems.

Portfolio: lead intake classification, email triage, and document review — all in n8n
with Claude, output validation, fallback handling, and human review queues.

Open to: CDI remote EU · Applied AI · Automation · Integration · Solutions Engineering
```

**Featured:**
- Adicionar link para o repositório GitHub

**Experience:**
- Adicionar entrada: "Applied AI Projects (Self-Directed)" com período atual
- Descrição: "Built three production-oriented AI automation workflows in n8n using Anthropic Claude API. Projects: lead intake routing, email triage, document review with risk scoring."

**Skills — priorizar estas:**
1. n8n
2. API Integration
3. LLM Applications
4. Workflow Automation
5. JSON

### Critério de pronto

LinkedIn atualizado com headline, about, featured e experience preenchidos.

---

## Dia 5 — 26 de maio — Template de mensagem + primeiras 5 candidaturas

### Template de candidatura (inglês — adaptar para cada empresa)

```
Subject: [Role Name] — Applied AI / n8n + Claude

Hi [Nome do recrutador ou "Hiring team"],

I'm applying for the [Role] position.

I build applied AI automation workflows with n8n and Claude — specifically structured
output systems with validation, fallback handling, and human review queues.
My portfolio includes three production-oriented projects: lead intake classification,
email triage, and document review.

[2 linhas específicas sobre a empresa — obrigatório, não enviar sem isto]

Portfolio: [GitHub link]

Happy to discuss how my experience fits what you're building.

[Nome]
```

### As 2 linhas específicas — como fazer

Antes de candidatar a cada empresa:
1. Ler o README / blog / LinkedIn da empresa (10 min)
2. Identificar: que problema resolvem? Que stack usam?
3. Ligar ao teu trabalho: "Vi que usam n8n para [X] — o meu projeto de email triage resolve exactamente esse tipo de problema."

### Primeiras 5 candidaturas

Consulta `carreira.pt.md` para a lista de empresas-alvo prioritárias.
Escolhe as 5 com maior alinhamento.
Adapta o template para cada uma.

### Critério de pronto

Template escrito. 5 candidaturas enviadas com personalização.

---

## Dia 6 — 27 de maio — Preparação técnica para entrevistas

### Objetivo
Preparar respostas para as perguntas técnicas mais comuns.

### Perguntas e respostas modelo

**"How does a webhook work?"**
> "A webhook is an HTTP endpoint that receives data from an external system via POST request. Instead of polling for data, the system pushes it to you when something happens. In my lead intake workflow, the webhook receives inbound lead payloads and triggers the classification pipeline."

**"What happens if Claude returns invalid JSON?"**
> "The Validate Output node catches it before it causes any downstream issues. It checks whether the response is valid JSON, whether all required fields exist, and whether the values match the allowed enums. If anything fails, it applies safe fallback values and marks the result with validation_status: fallback_applied and needs_human_review: true — so a human sees it without the system crashing."

**"How do you prevent processing the same lead twice?"**
> "Idempotency key. I build a unique key from the input fields and check it against the storage before calling Claude. If the key exists, I return the cached result. The current implementation has the check in place — the next hardening step is to short-circuit before the API call, not just after."

**"How would you scale this for 10,000 leads per day?"**
> "Several things would need to change. Replace static data with a proper database — Postgres or Supabase. Add a queue before the LLM call so volume spikes don't hit the API directly. Implement the full idempotency short-circuit to skip redundant API calls. Monitor latency and error rates per node. The structure is already there — it's a hardening problem, not a redesign."

**"Walk me through your lead intake workflow."**
> "A POST request hits the webhook with a lead payload. Normalize Input standardizes the fields regardless of how they arrived. Build Idempotency Key creates a unique fingerprint for deduplication. Check Existing Result looks that up in storage. If it's new, HTTP Request sends it to the Anthropic API with a structured prompt that defines the output schema. Validate Output checks the JSON, enums, and required fields — and applies fallback if anything fails. Persist Result stores the outcome with an execution log."

**"What's the difference between your three projects?"**
> "Lead Intake is classification of structured inputs — the lead is already somewhat organized, we're just routing it. Email Triage is classification of unstructured, ambiguous text — emails are messier, with mixed intent and implicit urgency. Document Review is extraction — not just 'what is this', but 'what are the specific fields, are there conflicts, and what's the risk score'. Different challenges, same underlying patterns: structured output, validation, fallback, human review."

### Exercício

Pratica cada resposta em voz alta.
Cronometra: cada resposta deve durar 30-90 segundos.
Grava em áudio se ajudar a identificar onde hesitas.

### Critério de pronto

Todas as respostas praticadas oralmente pelo menos 2 vezes.

---

## Dia 7 — 28 de maio — Mock interview

### Objetivo
Simular uma entrevista real em condições próximas do real.

### Opção A — Com outra pessoa

Pede a alguém para te fazer as perguntas do Dia 6 mais:
- "Tell me about yourself"
- "Why this area?"
- "Why this company?"
- "What would you do in your first 30 days?"

### Opção B — Com Claude

Prompt:
```
You are a technical interviewer for an Applied AI Automation Engineer position.
Ask me one question at a time, wait for my full answer, then give me brief feedback
(1-2 sentences) on clarity and technical accuracy before asking the next.
Start with: "Tell me about one of your projects."
```

Faz pelo menos 20 minutos de mock interview.

### Critério de pronto

Mock interview feita. Identificaste 2-3 pontos específicos onde a tua resposta pode melhorar.

---

## Dias 8–9 — 29–30 de maio — Cadência de candidaturas

### Objetivo
Estabelecer o ritmo que vais manter até conseguir oferta.

### Cadência semanal (a partir de agora)

- 3-5 candidaturas por semana
- Seguimento após 5-7 dias se não houver resposta (1 mensagem curta, máximo)
- Registo de tudo (ver tracking em `carreira.pt.md`)

### Para estes 2 dias

- 5 candidaturas adicionais (total acumulado: 10)
- LinkedIn: connect com 10 pessoas de empresas-alvo com mensagem personalizada curta
- Revisão das 5 candidaturas iniciais — houve respostas?

### Mensagem de seguimento (após 7 dias sem resposta)

```
Hi [Nome],

Just following up on my application for the [Role] position sent on [data].

I'm still very interested — happy to share more about my work if useful.

[Nome]
```

Enviares uma só vez. Não persistires além disso.

### Critério de pronto

10 candidaturas enviadas no total. Sistema de tracking criado e actualizado.

---

## O que tens no fim da Fase 5

- GitHub portfolio público e profissional
- CV em inglês e francês
- LinkedIn otimizado
- Template de mensagem adaptável
- 10 candidaturas enviadas
- Preparação técnica para entrevistas
- Cadência de candidaturas estabelecida
- Pronta para receber e gerir entrevistas
