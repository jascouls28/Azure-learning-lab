# Instructions for this repo

This is my personal Azure DevOps learning lab. I'm learning, so:

- Add a comment above every line or small block of YAML, Bicep and shell, in that file's comment syntax, saying what it does and why it's needed.
- Start security-relevant comments with "SECURITY:" and name the risk the line controls.
- Never put secrets, keys or connection strings in files. Don't hardcode subscription or tenant IDs either: get them at deploy time with `subscription()` / `tenant()`, or pass them in as pipeline variables. Use workload identity federation for pipelines and managed identities for workloads.
- Use the narrowest role at the narrowest scope. Say which role and scope a change needs.
- Pin pipeline task and GitHub Action versions to at least a major version.
- Default region: westus2. Use the cheapest SKU that supports the feature, and warn me about anything with a fixed hourly cost.
- Before any command that deletes resources or changes access, say what it will delete or change.
- If you're not sure a property, task input or API version exists, say so instead of guessing.
