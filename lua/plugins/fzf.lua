local function config()
	require("fzf-lua").setup {
		"telescope",
		winopts = {
			preview = {
				layout = "vertical",
			},
		},
		files = {
			-- NOTE: when `cmd` is set, fzf-lua ignores `rg_opts`/`fd_opts`, so all flags go here
			cmd = [[rg --files --color=never --hidden -g "!.git" -g "!.jj" -g "!.cache" -g "!.idea" -g "!Binaries" -g "!Intermediate" -g "!Saved" -g "!DerivedDataCache"]],
		}
	}
end

return {
	"ibhagwan/fzf-lua",
	config = config,
}
