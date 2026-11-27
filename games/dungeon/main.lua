
local Input = require "games.dungeon.input"
local resources = require "games.dungeon.resources"
local GameScreen = require "games.dungeon.game_screen"
local MenuScreen = require "games.dungeon.menu_screen"
local CharacterCreationScreen = require "games.dungeon.character_creation_screen"
local ColorPicker = require "games.dungeon.color_picker"


screens = {}


function start_game()

  print('dungeon')
  resources.load_assets()
  resources.load_font()
  set_tilemap_path('games/dungeon/maps/')

  math.randomseed(os.time())

end

function loop(delta)
  for i = #screens, 1, -1 do
    local screen = screens[i]
    if screen.running == true then
      screen:loop(delta)
    else
      screen:delete()
      table.remove(screens, i)
    end
  end
end

function on_input(event)
  for _,screen in ipairs(screens) do
    screen:on_input(event)
  end

  local layer = #screens + 3

  if event.type == "text_entered" then

    if event.unicode  == string.byte('1') then
      local screen = GameScreen:new()
      table.insert(screens, screen)
      screen:open(layer)

    elseif event.unicode == string.byte('2') then
      local screen = MenuScreen:new()
      table.insert(screens, screen)
      screen:open(layer)

    elseif event.unicode == string.byte('3') then
      local screen = CharacterCreationScreen:new()
      table.insert(screens, screen)
      screen:open(layer)

    elseif event.unicode == string.byte('4') then
      local screen = ColorPicker:new()
      table.insert(screens, screen)
      screen:open(layer, resources.colors)

    end

  elseif event.type == "key_down" then
    if event.key == Input.BackSpace then
      if #screens > 0 then
        screens[#screens]:delete()
        table.remove(screens, #screens)
      end

    elseif event.key == Input.Escape then
      close_game()

    elseif event.key == Input.Tab then
      local ids = get_entity_ids()
      print("Entities (" .. tostring(#ids) .. "):")
      for i,id in ipairs(ids) do
        print(tostring(i) .. ': ' .. id)
      end
    end
  end
end

function end_game()
  for _,screen in ipairs(screens) do
    screen:delete()
  end
  print('end')
end



function table.contains(list, element)
  for _,elm in ipairs(list) do
    if elm == element then
      return true
    end
  end
  return false
end
