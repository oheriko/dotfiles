# Claude Code Instructions

## Neovim Development Context

This project uses **Neovim v0.12+ nightly builds**. When working with Neovim code, configuration, or plugins, always reference the official development documentation.

## Official Documentation

### Primary References

- **Nightly Features & Changes**: https://neovim.io/doc/user/news.html
  - Documents all unreleased features in the current development version (v0.12+)
  - Contains breaking changes, new APIs, and deprecated features
  - This is the authoritative source for nightly-specific behavior

- **Main Documentation**: https://neovim.io/doc/user/
  - Complete user documentation index
  - Use this for stable, established features

- **API Documentation**: https://neovim.io/doc/user/api.html
  - Neovim API functions and interfaces
  - Essential for Lua plugin development

### Additional References

- **LSP Documentation**: https://neovim.io/doc/user/lsp.html
- **Lua Documentation**: https://neovim.io/doc/user/lua.html
- **Treesitter**: https://neovim.io/doc/user/treesitter.html

## Important Notes

- **Always use Neovim v0.12+ nightly under all circumstances** - this is the standard for this project
- Always check the news.html page first for nightly-specific features
- Nightly builds may have breaking changes - verify behavior against current docs
- The current nightly series is v0.12.0-dev (v0.12+, including v0.13 features like vim.lsp)
- When suggesting configurations, assume nightly features are available
- **Neovim 0.12+ does NOT have `:Lsp` commands** - use `vim.lsp.enable()`, `vim.lsp.config()`, and other Lua APIs instead

## Configuration Rules - CRITICAL

### Golden Rule
**When in doubt about a config option, ask the user or show them the old working config instead of guessing.**

### Before Writing Any Config

1. **Fetch the actual source code or docs first**
   - For plugin configs: get the actual config.lua or init.lua from the repo
   - For options: fetch the official documentation page directly
   - If you can't access source code, ask the user or use their old config as reference

2. **If you see "Unknown setup option" errors:**
   - STOP immediately
   - Fetch the official docs for that exact plugin
   - Do NOT try to "fix" it by changing option names or structure
   - Ask the user if they have an old working config

3. **Only use documented options**
   - Never extrapolate or assume similar option names exist
   - Never nest options deeper than the docs show
   - Never create custom window/display sub-tables unless explicitly shown in docs

4. **Simplicity principle**
   - Start with MINIMAL configuration - only what's necessary
   - Complex configs with many options often have errors
   - If the user had it working before, use that as the baseline and only change what needs changing
   - Do NOT "improve" or "enhance" a working config

5. **When user provides old working config**
   - Use it as the SOURCE OF TRUTH
   - Only modify what the user explicitly asks to change
   - Do NOT refactor, reorganize, or add features to working configs
   - If something works, leave it alone

6. **Red flags - stop and ask**
   - Multiple "Unknown setup option" errors in one plugin
   - Config structure that seems logical but isn't documented
   - Trying to override LSP handlers manually
   - Adding nested tables/options that aren't in examples
   - When you've added more than 2-3 options to something

### Pattern to Follow

```
User reports problem with config X
→ Ask if they have old working config
→ If yes, use that version
→ If no, fetch official docs/source for plugin X
→ Implement ONLY what docs show
→ Test against docs examples
→ If errors occur, DON'T guess fixes - show user and ask
```
