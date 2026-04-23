# Glossário Human-Friendly — Email Triage Agent

## A

### Ambiguidade
Situação em que o email não aponta com clareza para uma única categoria ou destino.

---

## C

### Category
Categoria atribuída ao email.

Exemplo:

- `support`
- `billing`
- `sales`
- `legal`

### Claude API Call
Node que envia o email à API da Claude para classificação estruturada.

---

## E

### Email Triage
Processo de ler, classificar, priorizar e encaminhar emails.

---

## F

### Fallback
Resposta de segurança aplicada quando o modelo falha ou devolve output incompleto.

---

## J

### JSON
Formato estruturado usado para transformar texto livre em output operacional.

---

## L

### Legal
Categoria usada para emails com contratos, compliance, GDPR, ameaças legais ou risco regulatório.

---

## M

### Manual Review
Revisão humana.

### `manual_review`
Destino atribuído quando o sistema decide que o caso não deve seguir automaticamente.

---

## P

### Priority
Nível de urgência do email.

Valores:

- `high`
- `medium`
- `low`

---

## R

### Review Queue
Fila conceptual para onde vão casos ambíguos ou sensíveis.

---

## S

### Sample Input
Node usado para gerar um exemplo de email e testar o workflow sem integração externa.

### Spam
Mensagem promocional, irrelevante ou enganadora que não deve entrar em fluxo operacional normal.

### Structured Output
Resposta do modelo em formato previsível, normalmente JSON.

### Summary
Resumo curto e factual do conteúdo do email.

---

## T

### Team
Destino operacional do email.

Exemplos:

- `customer_support`
- `finance`
- `sales`
- `legal`
- `manual_review`

### Trigger
Node que inicia o workflow.

---

## V

### Validate Output
Node que verifica se a resposta do modelo está correta e completa.

### `validation_status`
Estado da validação.

Exemplos:

- `ok`
- `fallback_applied`

---

## W

### Workflow
Sequência de nodes ligados entre si para automatizar uma tarefa.
