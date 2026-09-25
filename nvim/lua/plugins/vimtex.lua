return {
	{
		"lervag/vimtex",
		lazy = false,
		init = function()
      vim.g.vimtex_view_method = "zathura"
			vim.g.tex_flavor = "latex"
			vim.g.vimtex_quickfix_mode = 0
			vim.g.tex_conceal = "abdmg"
      vim.cmd("filetype plugin on")
      vim.g.vimtex_compiler_latexmk = {
        aux_dir = "aux", -- create a directory called aux that will contain all the auxiliary files
      }
    end,
		config = function()
      vim.opt.conceallevel = 1
    end,
	},
}

