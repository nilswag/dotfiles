-- keybinds
local M = {}

local settings = require("settings")

local mainMod = "SUPER" -- set main modifier key

M.binds = {
  { mainMod .. " + RETURN", hl.dsp.exec_cmd(settings.terminal) },
  { mainMod .. " + Q", hl.dsp.window.close() },
}

function M:config()
  for _, bind in pairs(self.binds) do
    hl.bind(table.unpack(bind))
  end
end

return M
