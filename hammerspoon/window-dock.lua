-- ---------------------------------------------------------------
-- window-dock.lua
--
-- Moves windows on the main screen out from under the Dock, e.g.
-- after it changes sides. Run from the menu bar icon (see
-- config-menu.lua): Clear Dock.
--
-- The free space comes from the screen's usable frame, so it works
-- whichever side the Dock is on. A window too wide for that space is
-- narrowed to fit. Windows on other screens are left alone.
-- ---------------------------------------------------------------

local M = {}

function M.clearDock()
  local screen = hs.screen.primaryScreen()
  local usable = screen:frame()
  local right = usable.x + usable.w

  for _, win in ipairs(hs.window.allWindows()) do
    if win:screen() == screen then
      local f = win:frame()
      if f.x < usable.x or f.x + f.w > right then
        f.w = math.min(f.w, usable.w)
        f.x = math.min(math.max(f.x, usable.x), right - f.w)
        win:setFrame(f, 0)
      end
    end
  end
end

return M
