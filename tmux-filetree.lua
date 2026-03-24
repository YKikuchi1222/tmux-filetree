local delay = tonumber(os.getenv("TMUX_FILETREE_DELAY")) or 1.0
local command = os.getenv("TMUX_FILETREE_COMMAND") or 'tree -C -L 1 %s'

local function err(...)
	io.stderr:write(table.concat {...}, "\n")
	os.exit(1)
end

-- parse command-line arguments
arg = arg or {...}
do
	local i = 1
	while i <= #arg do
		if arg[i] == '-c' then
			i = i + 1
			command = arg[i] or err("Expected COMMAND after -c")
		elseif arg[i]:match '^%-d.+$' then
			delay = tonumber(arg[i]:match '^%-d([0-9.]+)$') or err("Expected '-dNUMBER', got: ", arg[i])
		elseif arg[i] == '-d' then
			i = i + 1
			delay = tonumber(arg[i] and arg[i]:match '^([0-9.]+)$') or err("Expected '-d NUMBER', got: '-d ", arg[i] or '', "'")
		elseif arg[i] == '-h' then
			print "Usage: tmux-filetree [-d NUMBER] [-c COMMAND]"
			print "  -d NUMBER         Delay between updates in seconds"
			print "  -c COMMAND        Command to execute to view files, %s is the target directory"
			print "  -h                Show this help message"
			print "See manual page tmux-filetree(1) for more information"
			os.exit(0)
		else
			err("Unknown option: ", arg[i])
		end
		i = i + 1
	end
end

local function shellquote(s)
	return "'" .. tostring(s):gsub("'", [['"'"']]) .. "'"
end

-- returns the working directory of active tmux pane (or nil)
local function activedir()
	local p = io.popen("tmux list-panes -F '#{pane_active} #{pane_current_path}' 2>/dev/null")
	if not p then
		return nil
	end
	for line in p:lines() do
		local dir = line:match "^1%s+(.+)$"
		if dir then
			p:close()
			return dir
		end
	end
	p:close()
	return nil
end

-- returns the desired output for files in given directory
local function listfiles(dir)
	local cmdline = command:gsub("%%s", shellquote(dir or "."))
	local p = io.popen(cmdline)
	if not p then
		return "Error: failed to execute command: " .. cmdline
	end
	local lines = {}
	for line in p:lines() do
		lines[#lines + 1] = line
	end
	p:close()
	return table.concat(lines, "\n")
end

-- read the terminal control byte sequence once
-- (it may vary for each terminal)
-- write it to stdout to clear terminal
local TPUT_CLEAR = io.popen'tput reset; tput cup 0 0':read 'a'


local oldoutput = ""

while true do
	local dir = activedir()
	local output
	if dir then
		output = listfiles(dir)
	else
		output = "Error: could not read active tmux pane path."
	end

	if output ~= oldoutput then
		oldoutput = output
		io.write(TPUT_CLEAR)
		print(output)
	end
	os.execute('sleep ' .. delay)
end
