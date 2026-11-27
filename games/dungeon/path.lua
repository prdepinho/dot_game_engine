
local Path = {}


function Path.find_path(src, dst)
  local tilemap_dimensions = get_tilemap_dimensions()
  local rows = tilemap_dimensions.rows * 2
  local columns = tilemap_dimensions.columns * 2
  local graph = {}
  for y = 0, rows -1 do
    for x = 0, columns -1 do
      graph[x + y * columns + 1] = Path.is_half_tile_free(x * 8, y * 8)
    end
  end
  local path = find_path({
    graph = graph,
    rows = rows,
    columns = columns,
    start = { x = src.x, y = src.y, },
    destination = { x = dst.x, y = dst.y }
  })
  return path
end

-- If any point of the half-tile is on a free tile, then it is a free half-tile.
-- Except if it is an open door, then only the middle half-tile free.
function Path.is_half_tile_free(pix_x, pix_y)
  local points = {
    { x = pix_x,   y = pix_y   },
    { x = pix_x+8, y = pix_y   },
    { x = pix_x+8, y = pix_y+8 },
    { x = pix_x,   y = pix_y+8 },
  }

  local open_door = true

  for _,pos in ipairs(points) do
    local tile = get_tile("floor", pos.x, pos.y)
    local props = get_tile_properties(tile.id)

    if props.type ~= "wall" and props.type ~= "door" then
      return true
    end

    open_door = open_door and (props.type == "door" and props.state == "open")
  end

  if open_door then 
    return true
  end
  
  return false
end


function Path.print_map(graph, rows, columns)
  print("length: " .. tostring(#graph))
  print("rows: " .. tostring(rows) .. ", columns: " .. tostring(columns) .. " => " .. tostring(rows * columns))
  for y = 0, rows -1 do
    local line = ""
    for x = 0, columns -1 do
      line = line .. tostring(graph[x + y * columns + 1] == true and '.' or 'x')
    end
    print(line)
  end
end

function Path.print_path(path)
  print(tostring(type(path)) .. ": " .. tostring(path))
  for i,node in ipairs(path) do
    print(tostring(i) .. ": " .. tostring(node.x) .. ", " .. tostring(node.y))
  end
end

return Path
