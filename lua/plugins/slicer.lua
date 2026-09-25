return {
	"pepedinho/slicer.nvim",
	name = "slicer.nvim",
	config = function()
		require("slicer").setup({
			work_duration = 25 * 60,
			extend_amount = 10 * 60,
			gauge_width = 8,
			bar_color = "#a682ff",
			bar_bold = false,
		})

		vim.keymap.set("n", "<leader>ss", "<cmd>SlicerStart<cr>", { desc = "Slicer: Démarrer" })
		vim.keymap.set("n", "<leader>se", "<cmd>SlicerExtend<cr>", { desc = "Slicer: Prolongation (+10m)" })
		vim.keymap.set("n", "<leader>sp", "<cmd>SlicerPause<cr>", { desc = "Slicer: Pause/Reprise" })
		vim.keymap.set("n", "<leader>sx", "<cmd>SlicerStop<cr>", { desc = "Slicer: Stopper" })
	end
}
