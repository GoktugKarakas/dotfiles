return {
	"goolord/alpha-nvim",
	event = "VimEnter",
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")
		local branch, session

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "alpha",
			callback = function()
				vim.wo.foldenable = false
			end,
		})

		-- Alpha repositions the cursor on resize, but can leave the banner scrolled offscreen.
		vim.api.nvim_create_autocmd("WinResized", {
			callback = function()
				if vim.bo.filetype == "alpha" then
					vim.schedule(function()
						if
							vim.bo.filetype == "alpha"
							and vim.api.nvim_buf_line_count(0) <= vim.api.nvim_win_get_height(0)
						then
							vim.fn.winrestview({ topline = 1 })
						end
					end)
				end
			end,
		})

		-- Only query metadata when the dashboard actually opens.
		vim.api.nvim_create_autocmd("User", {
			pattern = "AlphaReady",
			callback = function(event)
				branch, session = nil, nil
				local function query(command, update)
					if vim.fn.executable(command[1]) == 0 then
						return
					end
					vim.system(
						command,
						{ text = true },
						vim.schedule_wrap(function(result)
							if
								result.code == 0
								and vim.api.nvim_get_current_buf() == event.buf
								and vim.bo.filetype == "alpha"
							then
								update(vim.trim(result.stdout))
								alpha.redraw()
							end
						end)
					)
				end

				query({ "git", "branch", "--show-current" }, function(name)
					branch = name
				end)
				if vim.env.TMUX and vim.env.TMUX_PANE then
					query({ "tmux", "display-message", "-p", "-t", vim.env.TMUX_PANE, "#S" }, function(name)
						session = name
					end)
				end
			end,
		})

		local banner = {
			[[███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗]],
			[[████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║]],
			[[██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║]],
			[[██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║]],
			[[██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║]],
			[[╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
		}

		-- Alpha follows the normal-mode mapping when no command is supplied.
		local actions = {
			{ "e", "  New file", "<cmd>enew<CR>" },
			{ "SPC ff", "  Find files" },
			{ "SPC fr", "  Recent files" },
			{ "SPC fs", "  Search project" },
			{ "SPC e", "  File explorer" },
			{ "SPC gg", "  LazyGit" },
			{ "c", "  Edit config", "<cmd>edit $MYVIMRC<CR>" },
			{ "q", "  Quit", "<cmd>qa<CR>" },
		}

		local function text(value, highlight)
			return { type = "text", val = value, opts = { position = "center", hl = highlight } }
		end

		local function padding(rows)
			return { type = "padding", val = math.max(0, rows) }
		end

		local version = vim.version()
		local function footer(width)
			local path = vim.fn.fnamemodify(vim.fn.getcwd(), ":~")
			if vim.fn.strdisplaywidth(path) > width then
				path = vim.fn.pathshorten(path)
			end
			local details = { ("NVIM v%d.%d.%d"):format(version.major, version.minor, version.patch) }
			if branch and branch ~= "" then
				table.insert(details, " " .. branch)
			end
			if session and session ~= "" then
				table.insert(details, "tmux " .. session)
			end
			local info = table.concat(details, "  ·  ")
			local line = path .. "  ·  " .. info
			if vim.fn.strdisplaywidth(line) <= width then
				return { line }
			end
			local function fit(value)
				if vim.fn.strdisplaywidth(value) <= width then
					return value
				end
				local shortened = vim.fn.strcharpart(value, 0, width - 1)
				while vim.fn.strdisplaywidth(shortened) >= width do
					shortened = vim.fn.strcharpart(shortened, 0, vim.fn.strchars(shortened) - 1)
				end
				return shortened .. "…"
			end
			return { fit(path), fit(info) }
		end

		local banner_width = 0
		for _, line in ipairs(banner) do
			banner_width = math.max(banner_width, vim.fn.strdisplaywidth(line))
		end

		local function layout()
			local cols, rows = vim.api.nvim_win_get_width(0), vim.api.nvim_win_get_height(0)
			local width = math.min(48, math.max(29, cols - 4))
			local foot = footer(math.max(1, math.min(88, cols - 2)))
			local large = cols >= banner_width + 2 and rows >= #banner + 15
			local header = large and banner or { "◆   N E O V I M   ◆" }
			local spaced = rows >= 32
			local gap = rows >= 26 and 2 or (rows >= 15 and 1 or 0)
			-- Reserve two column-heading rows, a footer rule and optional inter-row space.
			local used = #header + gap + 2 + #actions + (spaced and #actions - 1 or 0) + 1 + #foot
			local spare = math.max(0, rows - used)
			local top = math.floor(spare * 0.4)
			local rule = string.rep("─", width)
			local elements = {
				padding(top),
				text(header, "Title"),
				padding(gap),
				text("   Action" .. string.rep(" ", width - 19) .. "Shortcut  ", "Type"),
				text(rule, "Comment"),
			}
			for i, action in ipairs(actions) do
				local key, label, command = unpack(action)
				local item = dashboard.button(key, "  " .. label, command)
				item.opts.width = width
				item.opts.hl = { { "Function", 2, 5 } }
				local inset = string.rep(" ", math.floor((6 - #key) / 2))
				item.opts.shortcut = ("[ %-6s ] "):format(inset .. key)
				item.opts.hl_shortcut = "Keyword"
				table.insert(elements, item)
				if spaced and i < #actions then
					table.insert(elements, padding(1))
				end
			end
			table.insert(elements, padding(spare - top - math.floor(spare / 6)))
			table.insert(elements, text(rule, "Comment"))
			for _, line in ipairs(foot) do
				table.insert(elements, text(line, "Comment"))
			end
			return elements
		end

		dashboard.config.layout = { { type = "group", val = layout } }
		alpha.setup(dashboard.config)
	end,
}
