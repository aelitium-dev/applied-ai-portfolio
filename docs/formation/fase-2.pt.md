# Fase 2 — Lead Intake Router: Fechar

**Datas:** 30 abril–4 maio
**Duração:** 5 dias
**Horas por dia:** 3–4h

---

## Objetivo desta fase

Transformar o Lead Intake Router de "workflow que funciona" em "projeto de portefólio apresentável".

Um projeto conta para candidatura quando tem estas 6 coisas:
1. Problema claro
2. Fluxo claro
3. Exemplo de input/output
4. Failure modes documentados
5. Considerações de produção
6. Demonstração (screenshot ou vídeo)

Esta fase fecha tudo isso.

---

## Dia 1 — 30 de abril — Verificar estado e exportar

### Objetivo
Garantir que a versão canónica do workflow está estável e exportada corretamente.

### Checklist técnica

- [ ] Abrir n8n
- [ ] Confirmar que o workflow importado é `workflow/lead-intake-router.n8n.json`
- [ ] Confirmar que o endpoint é `/webhook/lead-intake-router`
- [ ] Confirmar que as credenciais estão configuradas (`ANTHROPIC_API_KEY`, `ANTHROPIC_MODEL`)
- [ ] Ativar o workflow

### Teste de verificação

Enviar este payload via PowerShell:

```powershell
$body = @{
  lead_id     = "verify_001"
  source      = "website_form"
  name        = "Ana Costa"
  company     = "Empresa Teste"
  role        = "Operations Manager"
  country     = "Portugal"
  team_size   = 10
  email       = "ana@example.com"
  message     = "We want pricing details and a product demo."
  received_at = (Get-Date -Format "o")
} | ConvertTo-Json

Invoke-RestMethod -Method Post `
  -Uri "http://localhost:5678/webhook/lead-intake-router" `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

Output esperado deve incluir:
- `lead_type` com valor válido
- `priority` com valor válido
- `route_to` com valor válido
- `validation_status: ok` (ou `fallback_applied` se houver problema)

### Se falhar

Ver secção 27 do training-guide do Lead Intake Router — Troubleshooting rápido.

### Exportar o workflow final

No n8n: Menu → Export → Download
Guardar como `workflow/lead-intake-router.n8n.json` (substituir o ficheiro existente)

### Critério de pronto

O workflow corre, devolve output válido, e o ficheiro exportado está guardado.

---

## Dia 2 — 1 de maio — Testar todos os cenários

### Objetivo
Confirmar que o sistema se comporta corretamente em 4 cenários diferentes.

### Cenário 1 — Pricing request

```powershell
$body = @{
  lead_id = "test_pricing_001"
  name    = "Marc Dupont"
  company = "Petit Commerce"
  role    = "Owner"
  message = "How much does your product cost? We are a small team of 5."
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Espera: `lead_type: pricing_request`, `priority: low` ou `medium`

### Cenário 2 — Enterprise inquiry

```powershell
$body = @{
  lead_id   = "test_enterprise_001"
  name      = "Sarah Johnson"
  company   = "Global Logistics Corp"
  role      = "VP Operations"
  team_size = 500
  message   = "We need an enterprise solution for our 500-person operations team. Looking for SLA, security compliance, and dedicated support."
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Espera: `lead_type: enterprise_inquiry`, `priority: high`, `route_to: crm_enterprise`

### Cenário 3 — Caso ambíguo

```powershell
$body = @{
  lead_id = "test_unclear_001"
  name    = "Unknown"
  message = "hi"
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Espera: `needs_human_review: true` ou `lead_type: unclear`

### Cenário 4 — Duplicado (idempotência)

Envia o Cenário 1 duas vezes com o mesmo `lead_id`.
Observa se o sistema regista o duplicado.

### Guardar resultados

Para cada cenário, faz screenshot do output no PowerShell.
Guarda em `docs/screenshots/lead-intake-router/` com nome descritivo:
- `cenario-1-pricing.png`
- `cenario-2-enterprise.png`
- `cenario-3-ambiguo.png`
- `cenario-4-duplicado.png`

### Critério de pronto

4 cenários testados, outputs guardados em screenshots.

---

## Dia 3 — 2 de maio — Documentar failure modes

### Objetivo
Documentar o que pode correr mal e como o sistema trata isso.

### Exercício

Abre `01-lead-intake-router/docs/limitations.md`.

Para cada limitação, escreve no teu caderno (ou num doc):
- O que acontece na prática
- Qual é o impacto para o utilizador/negócio
- O que seria necessário para resolver em produção real

Depois testa 2 failure modes manualmente:

**Failure 1 — Payload incompleto:**
```powershell
$body = @{ lead_id = "incomplete_001" } | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

O que acontece? Regista o comportamento.

**Failure 2 — Mensagem extremamente longa:**
```powershell
$body = @{
  lead_id = "extreme_001"
  message = "We are interested in your product. " * 100
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

O que acontece? Regista o comportamento.

### Critério de pronto

Tens documentado (texto simples) o comportamento do sistema em pelo menos 3 failure scenarios.

---

## Dia 4 — 3 de maio — Escrever README final

### Objetivo
O README é o que um recrutador, entrevistador ou colega técnico vai ler primeiro.
Tem de ser claro, profissional, e mostrar que pensas em deployment — não só em fazer funcionar.

### Estrutura do README

Substitui o conteúdo de `01-lead-intake-router/README.md` com esta estrutura, preenchida com dados reais:

```markdown
# Lead Intake Router

## Problem

Inbound leads often arrive as unstructured text through forms, webhooks, or email.
Without a consistent classification system, leads get misrouted, ignored, or handled
inconsistently — resulting in lost revenue and poor customer experience.

## Solution

An n8n workflow that receives lead payloads via webhook, classifies intent using Claude,
validates the structured output, and routes the lead with full persistence and idempotency.

## System Design

Webhook → Normalize Input → Build Idempotency Key → Check Existing Result
→ HTTP Request (Claude) → Validate Output → Persist Result

## Stack

- n8n (workflow orchestration)
- Anthropic Claude API (LLM classification)
- n8n static data (persistence layer — prototype)

## Example Input

[colar aqui o payload do Cenário 2 — Enterprise]

## Example Output

[colar aqui o output real que recebeste no Cenário 2]

## Failure Modes Handled

- **Duplicate leads**: idempotency key prevents double-processing
- **Invalid model output**: schema validation with safe fallback values
- **Ambiguous intent**: routed to manual_review queue with reason logged
- **API retries**: HTTP Request node configured with retry logic

## Production Considerations

- Current persistence uses n8n static data (suitable for demo/prototype)
- Production deployment would use Postgres or dedicated data store
- Idempotency short-circuit (skip Claude call on duplicate) is the next hardening step
- No CRM push implemented yet — routing decision is structural, not connected

## Testing

See `data/leads_dataset.json` for test cases and `data/expected_outputs.json` for expected outputs.

Test with:

    $body = @{
      lead_id = "test_001"
      name    = "Test User"
      company = "Test Corp"
      message = "We want pricing details."
    } | ConvertTo-Json
    Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

### Critério de pronto

README escrito e guardado com todos os campos preenchidos com dados reais do teu workflow.

---

## Dia 5 — 4 de maio — Demo e elevator pitch

### Objetivo
Ter prova visual e verbal do projeto pronto para candidaturas.

### Exercício 1 — Screenshots organizados (30 min)

Confirma que tens em `docs/screenshots/lead-intake-router/`:
1. Screenshot do workflow completo no canvas do n8n
2. Screenshot do node HTTP Request com a configuração
3. Screenshot do output de um lead enterprise
4. Screenshot de um output com `validation_status: fallback_applied` (se conseguires)

### Exercício 2 — Elevator pitch (1h)

Prepara e pratica 3 versões do pitch:

**30 segundos (para recruiter):**
> "I built a lead intake workflow in n8n that receives inbound leads via webhook, classifies them with Claude, validates the structured JSON output, and routes leads with idempotency and persistence — production-oriented, not just a demo."

**2 minutos (para entrevista técnica):**
Usa a secção 24 do training-guide como base. Pratica até conseguires dizer sem ler.

**5 minutos (para demo ao vivo):**
Abre o n8n, mostra o workflow, envia um payload ao vivo, mostra o output.

### Exercício 3 — Gravar vídeo (opcional mas recomendado)

Grava um vídeo de 2-4 minutos:
1. Explica o problema (30s)
2. Mostra o workflow no canvas (30s)
3. Envia um payload ao vivo e mostra o output (1-2min)
4. Explica o que acontece se o modelo falhar (30s)

Guarda em `docs/demos/` ou usa Loom/YouTube (link no README).

### Critério de pronto

- Screenshots organizados em `docs/screenshots/lead-intake-router/`
- Elevator pitch de 30 segundos memorizado e fluente
- Vídeo gravado ou data definida para gravar

---

## O que tens no fim da Fase 2

- Lead Intake Router completamente fechado e documentado
- README profissional com estrutura de portefólio
- Screenshots de outputs reais
- Elevator pitch fluente em 3 durações
- Projeto pronto para candidatura
