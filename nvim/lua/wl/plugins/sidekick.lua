local function toggle_cli(name)
  local State = require("sidekick.cli.state")
  local state = vim.tbl_filter(function(s)
    return s.tool.name == name and not s.external and s.installed
  end, State.get())[1]
  if not state then
    vim.notify(("No installed %s CLI found"):format(name), vim.log.levels.WARN)
    return
  end
  local terminal = state.terminal
  if terminal then
    terminal:toggle()
    if terminal:is_open() then
      terminal:focus()
    end
  else
    State.attach(state, { show = true, focus = true })
  end
end

return {
  "folke/sidekick.nvim",
  opts = {
    -- add any options here
    -- cli = {
    --   mux = {
    --     backend = "tmux",
    --     enabled = true,
    --   },
    -- },
    cli = {
      win = {
        keys = {
          hide_ctrl_dot = { "<c-.>", "blur", mode = "nt" },
        },
      },
      tools = {
        claude = {
          cmd = { "claude", "--dangerously-skip-permissions" },
        },
        codex = {
          cmd = { "codex", "--dangerously-bypass-approvals-and-sandbox" },
        },
      },
    },
  },
  keys = {
    {
      "<c-.>",
      function() require("sidekick.cli").focus() end,
      desc = "sidekick focus",
      mode = { "n", "t", "i", "x" },
    },
    {
      "<leader>aa",
      function() require("sidekick.cli").toggle() end,
      desc = "Sidekick Toggle CLI",
    },
    {
      "<leader>as",
      function() require("sidekick.cli").select() end,
      desc = "Select CLI",
    },
    {
      "<leader>cc",
      function() toggle_cli("claude") end,
      desc = "Sidekick Toggle Claude",
    },
    {
      "<leader>cx",
      function() toggle_cli("codex") end,
      desc = "Sidekick Toggle Codex",
    },
    {
      "<leader>ad",
      function() require("sidekick.cli").close() end,
      desc = "Detach a CLI Session",
    },
    {
      "<leader>at",
      function() require("sidekick.cli").send({ msg = "{this}" }) end,
      mode = { "x", "n" },
      desc = "Send This",
    },
    {
      "<leader>af",
      function() require("sidekick.cli").send({ msg = "{file}" }) end,
      desc = "Send File",
    },
    {
      "<leader>av",
      function() require("sidekick.cli").send({ msg = "{selection}" }) end,
      mode = { "x" },
      desc = "Send Visual Selection",
    },
    {
      "<leader>ap",
      function() require("sidekick.cli").prompt() end,
      mode = { "n", "x" },
      desc = "Sidekick Select Prompt",
    },
  },
}
