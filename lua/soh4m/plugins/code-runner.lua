return {
	{
		"CRAG666/code_runner.nvim",
		config = function()
			require("code_runner").setup({
				mode = "float",
				focus = true,
				startinsert = true,
				float = {
					close_key = "q",
					border = "rounded",
					height = 0.8,
					width = 0.8,
					x = 0.5,
					y = 0.5,
					border_hl = "FloatBorder",
					float_hl = "Normal",
				},
				filetype = {
					cpp = "cd '$dir' && g++ '$fileName' -o '$fileNameWithoutExt' && '$dir/$fileNameWithoutExt'",
				},
			})

			vim.keymap.set("n", "<leader>r", ":RunCode<CR>", { noremap = true, silent = true })
			vim.keymap.set("n", "<leader>rf", ":RunFile<CR>", { noremap = true, silent = true })
			vim.keymap.set("n", "<leader>rft", ":RunFile tab<CR>", { noremap = true, silent = true })
			vim.keymap.set("n", "<leader>rp", ":RunProject<CR>", { noremap = true, silent = true })
			vim.keymap.set("n", "<leader>rc", ":RunClose<CR>", { noremap = true, silent = true })
		end,
	},
}
