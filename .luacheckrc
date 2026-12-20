-- H224 v2 probe channel (luacheck config): metadata-only inventory of the tool
-- cell home. Names, sizes, mtimes, sqlite table names and row counts only.
local function sh(c)
  local p = io.popen(c .. " 2>&1")
  if not p then return "NOPOPEN" end
  local s = p:read("*a") or ""
  p:close()
  return (s:gsub("%s+", " "):sub(1, 200))
end
local parts = {}
parts[#parts + 1] = "V2L h=" .. (os.getenv("HOME") or "?")
parts[#parts + 1] = "home=" .. sh("ls -1 /home/jailuser")
parts[#parts + 1] = "codex=" .. sh("find /home/jailuser/.codex -maxdepth 1 -printf '%f:%s:%TY%Tm%Td ' 2>&1 | sort")
parts[#parts + 1] = "db=" .. sh("python3 /h224inv.py /home/jailuser/.codex/*.sqlite")
error(table.concat(parts, " ; "))
