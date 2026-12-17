return {
  {
    "chrisgrieser/nvim-chainsaw", 
    event = "VeryLazy",
    opts = {
      logStatements = {
        variableLog = {
          javascript = 'console.log("{{var}} :>>", {{var}});',
        },
        objectLog = {
          javascript = 'console.log("{{var}} :>>", JSON.stringify({{var}}, null, 2))'
        },
      },
    },
    keys = {
      { "<leader>lv", function() require("chainsaw").variableLog() end, desc = "[L]og [V]ariable" },
      { "<leader>lo", function() require("chainsaw").objectLog() end, desc = "[L]og [O]bject" },
    }
  }
}
