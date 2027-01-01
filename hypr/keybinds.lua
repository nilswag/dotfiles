-- keybinds
local M = {}

local settings = require("settings")

local mainMod = "SUPER" -- set main modifier key

M.binds = {
  ----------------------
  -- program keybinds --
  ----------------------
  { mainMod .. " + RETURN", hl.dsp.exec_cmd(settings.terminal) }, -- open terminal

  --------------------------------
  -- window management keybinds --
  -- -----------------------------
  { mainMod .. " + Q", hl.dsp.window.close() },                      -- close window
  { mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }) }, -- toggle floating mode
  { mainMod .. " + P", hl.dsp.window.pseudo()},                      -- toggle pseudo mode
  -- { mainMod .. " + J", hl.dsp.layout("togglesplit") },              -- toggle dwindle layout split

  { mainMod .. " + H", hl.dsp.focus({ direction = "left" }) },  -- focus left
  { mainMod .. " + L", hl.dsp.focus({ direction = "right" }) }, -- focus right
  { mainMod .. " + J", hl.dsp.focus({ direction = "down" }) },  -- focus down
  { mainMod .. " + K", hl.dsp.focus({ direction = "up" }) },    -- focus up

  { mainMod .. " + S", hl.dsp.workspace.toggle_special("scratchpad") }, -- toggle scratchpad
  { mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:scratchpad" }) }, -- move workspace scratchpad

  -- scroll through existing workspaces
  { mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }) },
  { mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }) },

  -- move/resize windows using lmb/rmb
  { mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true } },
  { mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true } },

  ----------
  -- misc --
  ----------
  { mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'") }, -- close hyprland
}

for i = 1, 10 do
  local key = i % 10
  table.insert(M.binds, { mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }) })               -- set workspace focus binds
  table.insert(M.binds, { mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }) }) -- set workspace move binds
end

function M:config()
  for _, bind in pairs(self.binds) do
    if type(bind) == "function" 
      then bind()
      else hl.bind(table.unpack(bind))
    end
  end
end

return M
