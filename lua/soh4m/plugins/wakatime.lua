return {
	-- Add WakaTime plugin
	{
		"wakatime/vim-wakatime",
		event = "VeryLazy",
		build = function()
			-- Ensure WakaTime CLI is installed
			if vim.fn.executable("wakatime") ~= 1 then
				print("WakaTime CLI not found. Please install it first:")
				print("https://wakatime.com/terminal")
			end
		end,
		init = function()
			-- Check for API key
			local config_file = vim.fn.expand("~/.wakatime.cfg")
			if vim.fn.filereadable(config_file) ~= 1 then
				print("WakaTime API key not found. Please set it up:")
				print("1. Get your API key from https://wakatime.com/settings/api-key")
				print("2. Create ~/.wakatime.cfg with content:")
				print("[settings]")
				print("api_key = your-api-key-here")
			end
		end,
		config = function()
			-- Additional WakaTime configuration can go here
			vim.g.wakatime_PythonBinary = "python3" -- Specify Python binary if needed
			-- You can add more WakaTime-specific settings here
		end,
	},
}
