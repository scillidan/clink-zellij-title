-- Per-prompt titles for cmd.exe in Zellij.

local function set_title()
    if not (_G.console and console.settitle) then
        return
    end
    local cwd = os.getcwd()
    if not cwd then
        return
    end
    local leaf = cwd:gsub("[/\\]+$", ""):match("([^/\\]+)$") or cwd
    console.settitle(leaf)
end

clink.onbeginedit(function()
    -- Zellij sets ZELLIJ=0 inside a session; the value is not a boolean.
    if not os.getenv("ZELLIJ") then
        return
    end
    set_title()
end)
