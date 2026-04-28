const fs = require("fs");
const path = require("path");

const workflowPath = path.join(__dirname, "email-triage-agent.n8n.json");
const wf = JSON.parse(fs.readFileSync(workflowPath, "utf8"));

function setNodeCode(name, jsCode) {
  const node = wf.nodes.find((candidate) => candidate.name === name);
  if (!node) {
    throw new Error(`${name} node not found`);
  }
  node.parameters.jsCode = jsCode.trim();
}

setNodeCode("Check Existing Result", `
const fs = require('fs');
const item = $input.first().json;
const storePath = '/home/node/.n8n/storage/email-triage-results.json';

function readStore() {
  try {
    if (!fs.existsSync(storePath)) {
      return { results: {}, logs: [] };
    }
    const parsed = JSON.parse(fs.readFileSync(storePath, 'utf8'));
    return {
      results: parsed.results || {},
      logs: Array.isArray(parsed.logs) ? parsed.logs : []
    };
  } catch (error) {
    return { results: {}, logs: [] };
  }
}

const store = readStore();
const existing = store.results[item.idempotency_key] || null;

return [{
  json: {
    ...item,
    idempotency_hit: Boolean(existing),
    existing_result: existing,
    storage_lookup: existing ? 'hit' : 'miss'
  }
}];
`);

setNodeCode("Validate Output", `
const response = $input.first().json;

let context = null;
try {
  context = $('Check Existing Result').first().json;
} catch (error) {}

if (!context) {
  try {
    const items = $items('Check Existing Result', 0, 0);
    if (Array.isArray(items) && items.length) {
      context = items[0].json;
    }
  } catch (error) {}
}

if (!context || !context.idempotency_key) {
  context = response;
}

if (context.idempotency_hit && context.existing_result) {
  return [{
    json: {
      ...context.existing_result,
      idempotency_key: context.idempotency_key,
      idempotency_hit: true,
      storage_lookup: 'hit',
      request_status: 'duplicate_replayed',
      replayed_at: new Date().toISOString()
    }
  }];
}

let raw = String(response.content?.[0]?.text || '').trim();
const fence = String.fromCharCode(96).repeat(3);

raw = raw
  .replace(new RegExp('^' + fence + 'json\\\\s*', 'i'), '')
  .replace(new RegExp('^' + fence + '\\\\s*', 'i'), '')
  .replace(new RegExp('\\\\s*' + fence + '$', 'i'), '')
  .trim();

const allowedCategories = [
  'billing_issue',
  'technical_support',
  'sales_inquiry',
  'partnership',
  'complaint',
  'hr_internal',
  'spam',
  'other'
];

const allowedPriorities = ['urgent', 'high', 'medium', 'low'];

const allowedRoutes = [
  'billing_team',
  'tech_support',
  'sales',
  'partnerships',
  'customer_success',
  'hr',
  'spam_filter',
  'manual_review'
];

let parsed;
const validationNotes = [];

try {
  parsed = JSON.parse(raw);
} catch (error) {
  validationNotes.push('Invalid JSON returned by Claude');
  parsed = {
    email_category: 'other',
    priority: 'medium',
    route_to: 'manual_review',
    summary: 'Model output invalid; routed to manual review.',
    needs_human_review: true
  };
}

if (!allowedCategories.includes(parsed.email_category)) {
  validationNotes.push('Invalid email_category: ' + parsed.email_category);
  parsed.email_category = 'other';
}

if (!allowedPriorities.includes(parsed.priority)) {
  validationNotes.push('Invalid priority: ' + parsed.priority);
  parsed.priority = 'medium';
}

if (!allowedRoutes.includes(parsed.route_to)) {
  validationNotes.push('Invalid route_to: ' + parsed.route_to);
  parsed.route_to = 'manual_review';
}

if (!parsed.summary || !String(parsed.summary).trim()) {
  validationNotes.push('Missing summary');
  parsed.summary = 'Email routed for review.';
}

if (parsed.needs_human_review) {
  parsed.route_to = 'manual_review';
}

if (parsed.email_category === 'spam' && parsed.route_to !== 'spam_filter') {
  parsed.route_to = 'spam_filter';
}

if (parsed.email_category === 'complaint' && !parsed.needs_human_review) {
  parsed.route_to = 'customer_success';
}

return [
  {
    json: {
      email_id: context.email_id || null,
      from: context.from || null,
      from_domain: context.from_domain || null,
      subject: context.subject || null,
      body_text: context.body_text || null,
      received_at: context.received_at || null,
      source: context.source || null,
      idempotency_key: context.idempotency_key || null,
      idempotency_hit: false,
      storage_lookup: context.storage_lookup || 'miss',
      request_status: 'processed',
      email_category: parsed.email_category,
      priority: parsed.priority,
      route_to: parsed.route_to,
      summary: parsed.summary,
      needs_human_review: Boolean(parsed.needs_human_review),
      validation_status: validationNotes.length ? 'fallback_applied' : 'ok',
      validation_notes: validationNotes,
      manual_review_reason: validationNotes.length ? validationNotes.join('; ') : null,
      review_queue: Boolean(parsed.needs_human_review) ? 'manual_review_queue' : null,
      destination_status: Boolean(parsed.needs_human_review)
        ? 'queued_for_manual_review'
        : 'ready_for_operational_routing',
      anthropic_model: response.model || null,
      anthropic_id: response.id || null,
      raw_model_output: response.content?.[0]?.text || null,
      execution_timestamp: new Date().toISOString()
    }
  }
];
`);

setNodeCode("Persist Result", `
const fs = require('fs');
const item = $input.first().json;
const storePath = '/home/node/.n8n/storage/email-triage-results.json';

function readStore() {
  try {
    if (!fs.existsSync(storePath)) {
      return { results: {}, logs: [] };
    }
    const parsed = JSON.parse(fs.readFileSync(storePath, 'utf8'));
    return {
      results: parsed.results || {},
      logs: Array.isArray(parsed.logs) ? parsed.logs : []
    };
  } catch (error) {
    return { results: {}, logs: [] };
  }
}

const store = readStore();
const results = { ...store.results };
const logs = [...store.logs];
const savedAt = new Date().toISOString();

const persistedResult = item.idempotency_hit && item.request_status === 'duplicate_replayed'
  ? (results[item.idempotency_key] || item)
  : item;

if (!results[item.idempotency_key]) {
  results[item.idempotency_key] = persistedResult;
}

logs.push({
  idempotency_key: item.idempotency_key,
  email_id: item.email_id,
  request_status: item.request_status,
  email_category: persistedResult.email_category,
  route_to: persistedResult.route_to,
  needs_human_review: persistedResult.needs_human_review,
  execution_timestamp: savedAt
});

fs.mkdirSync('/home/node/.n8n/storage', { recursive: true });
const nextStore = {
  results,
  logs: logs.slice(-500),
  updated_at: savedAt
};
const tmpPath = storePath + '.' + Date.now() + '.' + Math.random().toString(16).slice(2) + '.tmp';
fs.writeFileSync(tmpPath, JSON.stringify(nextStore, null, 2), 'utf8');
fs.renameSync(tmpPath, storePath);

return [{
  json: {
    ...persistedResult,
    idempotency_key: item.idempotency_key,
    idempotency_hit: Boolean(item.idempotency_hit),
    storage_lookup: item.storage_lookup || persistedResult.storage_lookup || null,
    request_status: item.request_status,
    duplicate_handling: item.idempotency_hit ? 'returned_cached_result' : 'processed_and_persisted',
    persistence_backend: 'n8n_file_storage',
    total_persisted: Object.keys(results).length,
    saved_at: savedAt,
    log_entry: {
      event: 'email_triage_completed',
      status: item.idempotency_hit ? 'duplicate_replayed' : 'stored',
      timestamp: savedAt
    }
  }
}];
`);

fs.writeFileSync(workflowPath, JSON.stringify(wf, null, 2), "utf8");

console.log("Updated Email Triage idempotency nodes");
