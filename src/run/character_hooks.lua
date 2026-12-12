-- character_hooks.lua: implementaciones de los hooks declarados en CharacterDef.
-- Los datos solo nombran el hook; aquí vive la lógica para que habilidades y
-- slots no comparen IDs de personaje.
local Data = require("src.run.data")

local Hooks = {}
local handlers = {}

local function register(name, fn)
  handlers[name] = fn
end

-- Empuja al enemigo fuera del radio de la onda (Mar).
register("push_outward", function(run, _, enemy, ctx)
  local dx = enemy.x - ctx.centerX
  local dy = enemy.y - ctx.centerY
  local distance = math.sqrt(dx * dx + dy * dy)
  local nx, ny = ctx.fallbackX or 0, ctx.fallbackY or 0
  if distance > 0.001 then
    nx, ny = dx / distance, dy / distance
  end
  local outside = ctx.radius - distance + enemy.radius + 8
  local push = math.max(ctx.amount, outside)
  enemy.x, enemy.y = run.dungeon:moveCircle(
    enemy.x,
    enemy.y,
    nx * push,
    ny * push,
    enemy.radius
  )
end)

-- Atrae al enemigo sin cruzar el centro (Amileth).
register("pull_inward", function(run, _, enemy, ctx)
  local dx = enemy.x - ctx.centerX
  local dy = enemy.y - ctx.centerY
  local distance = math.sqrt(dx * dx + dy * dy)
  local nx, ny = ctx.fallbackX or 0, ctx.fallbackY or 0
  if distance > 0.001 then
    nx, ny = dx / distance, dy / distance
  end
  local pull = math.min(distance, ctx.amount)
  enemy.x, enemy.y = run.dungeon:moveCircle(
    enemy.x,
    enemy.y,
    -nx * pull,
    -ny * pull,
    enemy.radius
  )
end)

-- Pasiva de Mar: dash corto al usar una habilidad mientras se mueve.
register("dash_if_moving", function(run, def, _, _, meta)
  if meta and meta.skipPassive then return false end
  local player = run.player
  if not player or not player.moving or not def.dash then return false end
  run:characterDash(nil, false)
  return true
end)

-- Mar cambia la sombra y aprovecha el impulso para hacer dash.
register("dash_after_swap", function(run, def, angle)
  if not def.dash then return false end
  run:characterDash(angle, true)
  return true
end)

-- Definición efectiva: la del jugador o, en tests, la del ID de la run.
function Hooks.character(run)
  local player = run.player
  if player and player.character then
    return player.character
  end
  return Data.characters[run.characterId or "amado"] or Data.characters.amado
end

function Hooks.exists(name)
  return handlers[name] ~= nil
end

function Hooks.emit(run, event, ...)
  local def = Hooks.character(run)
  local hooks = def and def.hooks
  local name = hooks and hooks[event]
  if not name then return nil end

  local fn = handlers[name]
  if not fn then
    error("CharacterDef " .. tostring(def.id) .. " usa un hook desconocido: " .. name)
  end
  return fn(run, def, ...)
end

return Hooks
