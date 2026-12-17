# Security policy

## Scope

This repository holds configuration files and documentation for the Smarty MCP server. It holds no server code and no credentials. Smarty hosts the server at `https://mcp.api.smarty.com`.

This policy applies to:

- The files in this repository.
- The Smarty MCP server at `https://mcp.api.smarty.com`.
- The sign-in flow that the server uses.

## Supported versions

Smarty supports the latest release of this repository. The hosted server always runs the current version.

## Report a vulnerability

Do not open a public issue or a pull request for a security problem.

[Report the vulnerability privately on GitHub](https://github.com/smarty/mcp/security/advisories/new). Only you and the Smarty maintainers can see the report.

If you cannot use GitHub, [contact Smarty support](https://www.smarty.com/contact/support) and tell us that the report is about security.

Include this data:

- A description of the problem and its possible effect.
- The steps to reproduce the problem.
- The assistant or the client that you used, and its version.

Do not include real customer data, access tokens, or secret keys in a report.

## What to expect

- Smarty tells you that it received the report.
- Smarty tells you when the problem is confirmed and when it is corrected.
- Smarty asks you to keep the problem private until a correction is released.

## Credentials

The files in this repository contain no secret values. The server uses OAuth sign-in, and the assistant keeps the tokens. If you find a secret value in this repository, report it as a vulnerability.
