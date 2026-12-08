## Connect an AI assistant

The Smarty MCP server is at `https://mcp.api.smarty.com`. Your assistant connects to this URL. Then it sends you to Smarty to sign in. You do not need an API key.

Before you start:

- You need a Smarty account.
- Each tool uses one Smarty API. Your account needs a license for each API that you use. A tool returns an error when the license is missing.
- Enter the URL exactly as shown, with no slash at the end.

When you sign in, Smarty shows a consent page. The page names the assistant and the access that it asks for. Select **Allow** to continue.

### Claude (claude.ai, Claude Desktop and Cowork)

Every plan can add custom connectors. The Free plan allows one.

1. Go to **Customize > Connectors**.
2. Select **+ Add**, then **Add custom connector**.
3. Enter `https://mcp.api.smarty.com`, then select **Continue**.
4. Under **Sign-in method**, select **OAuth**, then **Claude's OAuth client (CIMD)**.
5. Select **Add**.
6. Sign in to Smarty when Claude asks you to.
7. In a chat, select **+**, then **Connectors**, and turn on Smarty.

On a Team or Enterprise plan, an Owner adds the connector for the organization:

1. Go to **Organization settings > Connectors**.
2. Select **Add**. Put the pointer on **Custom**, then select **Web**.
3. Enter `https://mcp.api.smarty.com`, then select **Continue**.
4. Under **Sign-in method**, select **OAuth**, then **Claude's OAuth client (CIMD)**.
5. Select **Add**.

Each member then goes to **Customize > Connectors**, finds Smarty, and selects **Connect**.

### Claude Code

Run this command:

```sh
claude mcp add --transport http smarty --scope user https://mcp.api.smarty.com
```

Then, in Claude Code, run `/mcp`, select **smarty**, and sign in to Smarty in your browser.

### ChatGPT

Use ChatGPT on the web.

1. Go to `https://chatgpt.com/plugins`.
2. Select **+**, then **Add custom MCP server**.
3. For the name, enter `Smarty`. For **Server URL**, enter `https://mcp.api.smarty.com`.
4. For authentication, select **OAuth**. Do not enter a client ID or a client secret.
5. Read the risk warning, then select **I understand and want to continue**.
6. Select **Create as a plugin**.
7. Install the plugin from your personal plugins, and sign in to Smarty.
8. In a chat, type `@` and select Smarty.

In a workspace, an admin can add the plugin for everyone. Go to the **Admin console**, then select **Plugins > Add > Create MCP plugin**.

### Gemini CLI

Run this command:

```sh
gemini extensions install https://github.com/smarty/mcp
```

Then, in Gemini CLI, run `/mcp auth smarty` and sign in to Smarty in your browser. The sign-in needs a browser on the same computer. It does not work over SSH or in a container.

### Antigravity

Run this command:

```sh
agy plugin install https://github.com/smarty/mcp
```

Then use a Smarty tool, and sign in to Smarty when Antigravity asks you to.

### VS Code (GitHub Copilot)

1. Run **Chat: Open Customizations**, then select **MCP Servers**.
2. In the **User** group, select **Add Server** (**+**).
3. Select **HTTP (HTTP or Server-Sent Events)**, and enter `https://mcp.api.smarty.com`.
4. For the server ID, enter `smarty`.
5. Select **Global**, then **Copilot Global**.
6. Select **Authenticate** when VS Code asks, and sign in to Smarty.

You can also add the server to `~/.copilot/mcp-config.json`:

```json
{
  "mcpServers": {
    "smarty": {
      "type": "http",
      "url": "https://mcp.api.smarty.com"
    }
  }
}
```

### Other assistants

Smarty supports sign-in from the assistants on this page. Another assistant can show the message "Smarty does not support sign-in from this app yet." If you see it, [contact Smarty support](https://www.smarty.com/contact/support) and name the assistant.

### Troubleshooting

| Problem | Cause | What to do |
|---|---|---|
| The assistant asks you to sign in again | The sign-in ends after 24 hours without use. It can also end when the assistant refreshes its access twice at the same time | Sign in again |
| A tool returns a license error | Your account has no license for that tool's API | Add the license to your account, or use a different tool |
| "Smarty does not support sign-in from this app yet." | Smarty does not accept sign-in from that assistant | [Contact Smarty support](https://www.smarty.com/contact/support) |
| Claude does not connect | The URL has a slash at the end | Remove the connector, and add it again with `https://mcp.api.smarty.com` |
