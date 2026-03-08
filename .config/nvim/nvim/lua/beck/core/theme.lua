-- ~/.config/nvim/lua/beck/core/theme.lua

local M = {}

M.colorschemes = {
	"tokyonight",
	"catppuccin",
	"rose-pine",
	"dracula",
}

M.theme_names = {
	["tokyonight"] = "🌃 Tokyo Night",
	["catppuccin"] = "🐱 Catppuccin",
	["rose-pine"] = "🌹 Rose Pine Moon",
	["dracula"] = "🧛 Dracula",
}

M.current = 1
M.cache_file = vim.fn.stdpath("cache") .. "/current_theme.txt"

function M.load(index)
	if index then
		M.current = index
	end

	local colorscheme = M.colorschemes[M.current]

	-- Essaye de charger le thème SILENCIEUSEMENT
	local ok = pcall(vim.cmd, "colorscheme " .. colorscheme)

	if not ok then
		-- Si échec, utilise desert sans message d'erreur
		pcall(vim.cmd, "colorscheme desert")
		return false
	end

	M.save_current()

	-- Affiche seulement si succès
	local theme_name = M.theme_names[colorscheme] or colorscheme
	vim.notify(theme_name, vim.log.levels.INFO, { title = "Theme" })

	return true
end

function M.toggle()
	M.current = M.current % #M.colorschemes + 1
	M.load()
end

function M.previous()
	M.current = M.current - 1
	if M.current < 1 then
		M.current = #M.colorschemes
	end
	M.load()
end

function M.select()
	local options = {}
	for i, cs in ipairs(M.colorschemes) do
		local name = M.theme_names[cs] or cs
		local marker = (i == M.current) and " ✓ " or "   "
		table.insert(options, string.format("%s%d. %s", marker, i, name))
	end

	vim.ui.select(options, {
		prompt = "🎨 Choisir un thème:",
	}, function(choice, idx)
		if idx then
			M.current = idx
			M.load()
		end
	end)
end

function M.save_current()
	local file = io.open(M.cache_file, "w")
	if file then
		file:write(M.colorschemes[M.current])
		file:close()
	end
end

function M.load_saved()
	-- Attend que les plugins soient chargés
	vim.defer_fn(function()
		local file = io.open(M.cache_file, "r")
		if file then
			local saved = file:read("*all"):gsub("%s+", "")
			file:close()

			for i, cs in ipairs(M.colorschemes) do
				if cs == saved then
					M.current = i
					M.load()
					return
				end
			end
		end

		M.load(1)
	end, 50)
end

function M.show_current()
	local cs = M.colorschemes[M.current]
	local name = M.theme_names[cs] or cs
	vim.notify("Thème actuel: " .. name, vim.log.levels.INFO, { title = "Current Theme" })
end

return M
