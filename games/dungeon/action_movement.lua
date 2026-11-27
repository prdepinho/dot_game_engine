
local Action = require "games.dungeon.action"

local ActionMovement = {}
ActionMovement.__index = ActionMovement

setmetatable(ActionMovement, {__index = Action})

function ActionMovement:new(o)
  o = o or {
    path = {},
    character = {},
    running = false,
    finished = true
  }
  setmetatable(o, self)
  return o
end

function ActionMovement:begin()
  self.running = true
  self.finished = false
  self.window = 0.05  -- seconds
  self.count = 0.0
  self.pix = {
    x = 0,
    y = 0
  }
  self.index = 0
end

function ActionMovement:loop(delta)
  self.count = self.count + delta

  if self.count >= self.window then
    self.count = self.count - self.window
    self.index = self.index + 1
    self.pix.x = self.path[self.index].x * 8
    self.pix.y = self.path[self.index].y * 8
    move_character(self.character, self.pix.x, self.pix.y)
  end
  self.running = #self.path ~= self.index
end

function ActionMovement:finish()
  self.finished = true
end


function move_character(character, pix_x, pix_y)
  local pos = { x = 0, y = 0 }
  pos.x = pix_x - 4
  pos.y = pix_y - 8
  character:set_position(pos.x, pos.y)
  if selected_character == character then
    set_position("selection", pos.x, pos.y)
  end
end

return ActionMovement
