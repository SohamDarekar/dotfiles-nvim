return {
	"Pocco81/auto-save.nvim",
	event = "VeryLazy", -- Lazy load the plugin
	config = function()
		require("auto-save").setup({
			enabled = true, -- Auto-save is enabled by default
			execution_message = {
				message = function()
					return ""
				end, -- Disable execution messages
			},
			trigger_events = { "InsertLeave", "TextChanged" }, -- Save on insert leave or text change
			debounce_delay = 135, -- Delay in milliseconds before saving
		})
	end,
}
