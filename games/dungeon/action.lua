
local Action = {}
Action.__index = Action

function Action:new(o)
  o = o or {
    path = {},
    character = {},
    running = false,
    finished = true
  }
  setmetatable(o, self)
  return o
end

function Action:begin()
end

function Action:loop(delta)
end

function Action:finish()
end

return Action
