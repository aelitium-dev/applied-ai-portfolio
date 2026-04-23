# Glossário Human-Friendly — Lead Intake Router

## A

### Anthropic
Empresa que disponibiliza a API da Claude.

### Anthropic API
Serviço que permite enviar pedidos a modelos Claude por HTTP.

### API Key
Chave secreta que autentica o teu acesso à API. Nunca deve ficar hardcoded em ficheiros partilhados.

### Activate
No n8n, ação que coloca o workflow pronto para receber chamadas no endpoint de produção.

---

## C

### Cache
Resultado guardado para reutilização posterior, evitando repetir trabalho desnecessário.

### Canvas
Área visual do n8n onde os nodes aparecem ligados entre si.

### Claude
Família de modelos da Anthropic.

### `HTTP Request` (Anthropic)
Node que envia o pedido HTTP à Anthropic Messages API e recebe a resposta.

### Code Node
Node do n8n que permite escrever lógica em JavaScript.

### CRM
Sistema onde empresas guardam leads, contactos e oportunidades comerciais.

---

## D

### Deployment
Momento em que um sistema deixa de ser só experimento e passa a ser usado de forma operacional.

### Docker
Ferramenta para correr aplicações em containers.

### Duplicate Replay
Situação em que um pedido duplicado recebe um resultado já existente em vez de ser processado do zero.

---

## E

### Endpoint
URL para a qual se pode enviar um pedido HTTP.

### Execution
Uma corrida completa do workflow desde a entrada até ao output final.

---

## F

### Fallback
Resposta de segurança aplicada quando algo falha ou vem incompleto.

Exemplo: se o Claude não devolver `summary`, o sistema cria um `summary` mínimo.

---

## G

### Global Error Workflow
Workflow separado que existe para capturar falhas globais e criar logs ou alertas.

---

## H

### HTTP Request
Node do n8n usado para chamar APIs externas.

---

## I

### Idempotência
Capacidade de repetir o mesmo pedido sem criar duplicação ou efeitos inconsistentes.

### `idempotency_key`
Chave usada para reconhecer que um pedido já foi processado antes.

---

## J

### JSON
Formato estruturado de dados muito usado em APIs.

---

## L

### Lead
Pedido, sinal de interesse ou potencial oportunidade comercial.

### `lead_type`
Categoria atribuída ao lead.

Exemplos:

- `pricing_request`
- `enterprise_inquiry`
- `partnership`

---

## M

### Manual Review
Revisão humana.

### `manual_review_reason`
Explicação do motivo pelo qual o caso foi marcado para revisão manual ou fallback.

### Model
Modelo de linguagem usado para interpretar o texto e devolver classificação.

---

## N

### Node
Bloco funcional dentro do n8n.

### n8n
Ferramenta de automação visual que permite construir workflows com nodes.

### Normalize Input
Passo onde o sistema organiza um payload bruto numa estrutura previsível.

---

## O

### Output Estruturado
Resposta devolvida num formato previsível, normalmente JSON.

---

## P

### Payload
Conjunto de dados enviado para um webhook ou API.

### POST
Método HTTP usado para enviar dados para um webhook ou API.

### Persistência
Ato de guardar dados para que não desapareçam quando a execução termina.

### `Persist Result`
Node que guarda o resultado final e cria um log da execução.

### Prompt
Instrução enviada ao modelo para orientar a resposta.

### Publish
No n8n, ação de guardar/publicar a versão atual do workflow para uso operacional.

---

## Q

### `review_queue`
Campo que indica que um caso deve ser encaminhado para revisão humana.

---

## R

### `responseMode = lastNode`
Configuração do webhook que devolve como resposta aquilo que sai do último node executado.

### Retry
Tentativa automática adicional depois de uma falha temporária.

### `route_to`
Destino operacional atribuído ao lead.

Exemplos:

- `crm_sales`
- `crm_enterprise`
- `manual_review`

---

## S

### Schema
Estrutura esperada de um objeto.

### `summary`
Resumo curto e factual do resultado da classificação.

### Static Data
Armazenamento interno do workflow no n8n usado para guardar dados persistentes simples.

---

## T

### Test Mode
Modo usado no n8n para ouvir eventos de teste em `webhook-test`.

### Trigger
Node que inicia o workflow.

---

## V

### Validate Output
Node que verifica se a resposta do modelo está correta e completa.

### `validation_notes`
Lista de problemas encontrados na validação.

### `validation_status`
Estado final da validação.

Valores típicos:

- `ok`
- `fallback_applied`

---

## W

### Webhook
Endpoint HTTP que recebe pedidos externos e inicia um workflow.

### `webhook-test`
Versão do endpoint usada em modo teste no n8n.

### `webhook`
Versão do endpoint usada em produção no n8n.

### Workflow
Sequência de passos automatizados dentro do n8n.

### Workflow Static Data
Espaço persistente interno do n8n associado ao workflow e usado aqui para guardar resultados e logs.
