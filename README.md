# Smarty MCP

[![HOL Plugin Scanner](https://github.com/smarty/mcp/actions/workflows/plugin-scanner.yml/badge.svg?branch=master)](https://github.com/smarty/mcp/actions/workflows/plugin-scanner.yml)

Use Smarty's address APIs from your AI assistant. The Smarty MCP server lets an assistant verify, standardize, and enrich US and international addresses.

This repository holds the plugins and the configuration files for the Smarty MCP server. The server itself is hosted by Smarty at `https://mcp.api.smarty.com`.

## Before you start

- You need a [Smarty account](https://www.smarty.com).
- Each tool uses one Smarty API. Your account needs a license for each API that you use. A tool returns an error when the license is missing.
- You do not need an API key. Your assistant sends you to Smarty to sign in.

When you sign in, Smarty shows a consent page. The page names the assistant and the access that it asks for. Select **Allow** to continue.

## Install

### Antigravity

Use Antigravity 2.6.0 or later. Run this command:

```sh
agy plugin install https://github.com/smarty/mcp
```

Then use a Smarty tool, and sign in to Smarty when Antigravity asks you to.

### Claude Code

Use Claude Code 2.1.275 or later. In Claude Code, run this command:

```
/plugin install smarty --marketplace smarty/mcp
```

Then run `/mcp`, select **smarty**, and sign in to Smarty in your browser.

If you added the server before with `claude mcp add`, remove that entry first. If you do not, Claude Code shows the server two times. Run `claude mcp remove smarty`.

### Grok

Run this command:

```sh
grok plugin install smarty/mcp --trust
```

Then use a Smarty tool, and sign in to Smarty when Grok asks you to.

### Kimi Code

In Kimi Code, run this command:

```
/plugins install https://github.com/smarty/mcp
```

Then run `/reload`, and sign in to Smarty when Kimi Code asks you to.

### Other assistants

Claude, ChatGPT, and VS Code (GitHub Copilot) connect to the server URL directly. They do not use this repository. See [smarty.com/docs/mcp](https://www.smarty.com/docs/mcp) for the steps.

If you enter the server URL yourself, enter `https://mcp.api.smarty.com` exactly, with no slash at the end.

## Try it

- "Verify and standardize this address: 1600 Pennsylvania Ave NW, Washington, DC"
- "Which cities and counties does ZIP code 84604 cover?"
- "What is the nearest address to latitude 40.2969, longitude -111.6946?"

## Tools

| Tool | What it does |
|---|---|
| `US_Address` | Validates one US address, from one line of text or from parts. |
| `US_Address_Bulk` | Validates a maximum of 1000 US addresses in one call. |
| `US_ZIP_Code` | Finds the city and state for a ZIP Code, or the ZIP Codes for a city and state. |
| `US_Reverse_Geo` | Finds the US addresses near a latitude and longitude. |
| `US_Address_Enrichment_Components`, `US_Address_Enrichment_Smartykey` | Returns property and financial data for an address. |
| `US_Geo_Data_2020_Components`, `US_Geo_Data_2020_Smartykey` | Returns 2020 census data for an address (FIPS codes, tract, block). |
| `US_Geo_Data_2010_Components`, `US_Geo_Data_2010_Smartykey` | Returns 2010 census data for an address. |
| `US_Secondary_data_Components`, `US_Secondary_data_Smartykey` | Lists the units (apartments, suites) at an address. |
| `US_Secondary_Count_Components`, `US_Secondary_Count_Smartykey` | Counts the units at an address. |
| `US_Business_Summary_Components`, `US_Business_Summary_Smartykey` | Lists the businesses at an address, or finds a business by name. |
| `US_Business_Detail` | Returns the details of one business from a business summary. |
| `International_Addresses` | Verifies one address outside the US. |
| `International_Addresses_Bulk` | Verifies a maximum of 100 addresses outside the US in one call. |
| `International_Address_PostalCode` | Finds postal codes for a city or a country. |

A `Components` tool takes an address. A `Smartykey` tool takes the SmartyKey that an earlier lookup returned.

Each address that a tool looks up uses one lookup from your Smarty subscription. Before a bulk tool runs, the assistant tells you the number of lookups and asks for your approval.

## Troubleshooting

| Problem | Cause | What to do |
|---|---|---|
| The assistant asks you to sign in again | The sign-in ends after 24 hours without use. It can also end when the assistant refreshes its access twice at the same time. | Sign in again. |
| A tool returns a license error | Your account has no license for that tool's API. | Add the license to your account, or use a different tool. |
| "Smarty does not support sign-in from this app yet." | Smarty does not accept sign-in from that assistant. | [Contact Smarty support](https://www.smarty.com/contact/support) and name the assistant. |

## Remove

Antigravity:

```sh
agy plugin uninstall smarty
```

Claude Code:

```sh
claude plugin uninstall smarty@smarty-mcp
```

The installation also added the `smarty-mcp` marketplace. To remove it, run this command:

```sh
claude plugin marketplace remove smarty-mcp
```

Grok:

```sh
grok plugin uninstall smarty
```

Kimi Code:

```
/plugins remove smarty
```

Then run `/reload`.

## Support

[Contact Smarty support](https://www.smarty.com/contact/support).

## License

[MIT](LICENSE)
