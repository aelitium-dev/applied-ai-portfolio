const fs = require("fs");
const path = require("path");

const workflowPath = path.join(__dirname, "email-triage-agent.n8n.json");
const promptPath = path.join(__dirname, "prompt.txt");

const wf = JSON.parse(fs.readFileSync(workflowPath, "utf8"));
const systemPrompt = fs.readFileSync(promptPath, "utf8");

const node = wf.nodes.find((candidate) => candidate.name === "Build Claude Payload");

if (!node) {
  throw new Error("Build Claude Payload node not found");
}

node.parameters.jsCode = `
const item = $input.first().json;

const systemPrompt = ${JSON.stringify(systemPrompt)};

const emailId = item.email_id || item.id || item.message_id || null;
const subject = item.subject || "";
const sender = item.sender || item.from || "";
const body = item.body || item.body_text || item.text || "";

const userMessage = \`<email>
email_id: \${emailId || ""}
subject: \${subject}
sender: \${sender}
body: \${body}
</email>\`;

const payload = {
  model: $env.ANTHROPIC_MODEL || "claude-haiku-4-5-20251001",
  max_tokens: 500,
  temperature: 0,
  system: systemPrompt,
  messages: [
    {
      role: "user",
      content: userMessage
    }
  ]
};

return [{
  json: {
    ...item,
    claude_payload: JSON.stringify(payload)
  }
}];
`.trim();

fs.writeFileSync(workflowPath, JSON.stringify(wf, null, 2), "utf8");

console.log("Updated Build Claude Payload node with workflow/prompt.txt");
