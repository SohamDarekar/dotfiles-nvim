return {
	{
		"ngtuonghy/live-server-nvim", -- Plugin repository
		event = "VeryLazy", -- Plugin loads after the 'VeryLazy' event
		build = ":LiveServerInstall", -- Run this command to install live-server
		config = function()
			-- Plugin setup
			local live_server = require("live-server-nvim")

			-- Custom setup for live-server
			live_server.setup({
				custom = {
					"--port=8080", -- Set custom port
					"--no-css-inject", -- Optional: disable CSS injection
				},
				serverPath = vim.fn.stdpath("data") .. "/live-server/", -- Default server path
			})

			-- Function to start live server with automatic opening in browser
			local function start_with_custom_directory()
				local dir = vim.fn.input("Enter directory to serve: ", vim.fn.getcwd(), "file")
				if dir and vim.fn.isdirectory(dir) == 1 then
					-- Start the server in the custom directory
					live_server.start({ open = dir })
					print("Server should be running from: " .. dir)

					-- Add a delay to make sure the server starts
					vim.cmd("sleep 1") -- Delay to allow server to start

					-- Open the browser to the server's URL
					vim.cmd("silent !xdg-open http://localhost:8080") -- Linux users
				-- vim.cmd("silent !start http://localhost:8080") -- Windows users
				-- vim.cmd("silent !open http://localhost:8080") -- macOS users
				else
					print("Invalid directory: " .. dir)
				end
			end

			-- Keybindings for live server control
			vim.keymap.set("n", "<leader>lt", function()
				live_server.toggle()
			end, { desc = "Toggle Live Server" })

			vim.keymap.set("n", "<leader>ls", function()
				start_with_custom_directory()
			end, { desc = "Start Live Server (Custom Directory)" })

			vim.keymap.set("n", "<leader>lS", function()
				live_server.stop()
			end, { desc = "Stop Live Server" })
		end,
	},
}
