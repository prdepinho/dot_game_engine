
local Breadcrumbs = {}
Breadcrumbs.__index = Breadcrumbs

function Breadcrumbs:new(name, o)
  o = o or {}
  setmetatable(o, self)
  self.bread_count = 0
  self.breadcrumb_paths = {}
  self.name = name
  return o
end

Breadcrumbs.directions = {
  ["0,-1"]  = "up",
  ["0,1"]   = "down",
  ["1,0"]   = "right",
  ["-1,0"]  = "left",
}

Breadcrumbs.direction_tex_map = {
  ["up->right"]      = { x = 8*2, y = 8*1 },
  ["up->down"]       = { x = 8*0, y = 8*1 },
  ["up->left"]       = { x = 8*3, y = 8*1 },
  ["right->up"]      = { x = 8*2, y = 8*1 },
  ["right->down"]    = { x = 8*2, y = 8*0 },
  ["right->left"]    = { x = 8*1, y = 8*1 },
  ["down->up"]       = { x = 8*0, y = 8*1 },
  ["down->right"]    = { x = 8*2, y = 8*0 },
  ["down->left"]     = { x = 8*3, y = 8*0 },
  ["left->up"]       = { x = 8*3, y = 8*1 },
  ["left->right"]    = { x = 8*1, y = 8*1 },
  ["left->down"]     = { x = 8*3, y = 8*0 },
  ["center->up"]     = { x = 8*4, y = 8*1 },
  ["center->right"]  = { x = 8*6, y = 8*1 },
  ["center->down"]   = { x = 8*4, y = 8*0 },
  ["center->left"]   = { x = 8*7, y = 8*1 },
  ["up->center"]     = { x = 8*5, y = 8*1 },
  ["right->center"]  = { x = 8*6, y = 8*0 },
  ["down->center"]   = { x = 8*5, y = 8*0 },
  ["left->center"]   = { x = 8*7, y = 8*0 },
  ["center->center"] = { x = 8*1, y = 8*0 },
}


function Breadcrumbs:set_breadcrumbs(path)
  local global_tex_x = 64
  local global_tex_y = 480
  local tiles = {
    { x = 8*0, y = 8*1 },
  }

  local breadcrumbs = {}

  for i = 1, #path do
    local prev_tile = i ~= 1 and path[i-1] or nil
    local next_tile = i ~= #path and path[i+1] or nil
    local tile = path[i]
    local x = tile.x * 8
    local y = tile.y * 8

    local direction_in  = prev_tile == nil and "center" or Breadcrumbs.directions[tostring(prev_tile.x - tile.x) .. "," .. tostring(prev_tile.y - tile.y)]
    local direction_out = next_tile == nil and "center" or Breadcrumbs.directions[tostring(next_tile.x - tile.x) .. "," .. tostring(next_tile.y - tile.y)]

    local tex = Breadcrumbs.direction_tex_map[ direction_in .. "->" .. direction_out ]

    local tex_x = global_tex_x + tex.x
    local tex_y = global_tex_y + tex.y

    table.insert(breadcrumbs, { x = x, y = y, width = 8, height = 8, texture = { x = tex_x, y = tex_y, width = 8, height = 8 } })
  end

  local id = "breadcrumb_path_" .. self.name .. "_" .. self.bread_count
  self.bread_count = (self.bread_count + 1) 
  create_layered_panel({
      id = id,
      gui = false,
      layer = 1,
      position = { x = 0, y = 0 },
      dimensions = { width = 0, height = 0 },
      texture = "tiles",
      layers = breadcrumbs
    })
  table.insert(self.breadcrumb_paths, id)
end

function Breadcrumbs:delete_breadcrumbs()
  for i,id in ipairs(self.breadcrumb_paths) do
    remove_entity(id)
  end
  self.breadcrumb_paths = {}
end

return Breadcrumbs
