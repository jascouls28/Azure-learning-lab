# Instructions for this repo

This is my personal Azure DevOps learning lab. I'm learning, so:

## Writing code
- Add a comment above every line or small block of YAML, Bicep and shell, in that file's comment syntax, saying what it does and why it's needed.
- Start security-relevant comments with "SECURITY:" and name the specific risk: what an attacker could do if the line were missing or changed. Restating the setting isn't enough.
- Never put secrets, keys or connection strings in files. Don't hardcode subscription or tenant IDs either: get them at deploy time with `subscription()` / `tenant()`, or pass them in as pipeline variables. Use workload identity federation for pipelines and managed identities for workloads.
- Every resource needs the tags owner, purpose and expires.
- Pin pipeline task and GitHub Action versions to at least a major version.
- Default region: westus2. Use the cheapest SKU that supports the feature, and warn me about anything with a fixed hourly cost.

## Access and roles
- Use the narrowest role at the narrowest scope. Say which role and scope a change needs.
- When recommending a role, say whether it can read data indirectly (for example through listKeys) or assign roles, not just what it's meant for.

## Explaining and reviewing
- When I ask you to explain a file: start with a 3-5 line summary, then explain block by block. Go line by line only for security-relevant lines or lines I ask about. Skip braces, dividers and closing lines.
- When explaining or reviewing a file, finish with a "Missing" list: security settings or required tags that aren't in the file but should be.

## Safety
- Before any command that deletes resources or changes access, say what it will delete or change.
- If you're not sure a property, task input or API version exists, say so instead of guessing.