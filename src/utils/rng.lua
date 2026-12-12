-- rng.lua: generadores deterministas por sistema a partir de la semilla del piso.
-- Separa la aleatoriedad de simulación (botín, jefes, IA) de la cosmética (FX,
-- cámara, fases visuales). Así un mismo seed y las mismas acciones producen la
-- misma run, y agregar un efecto visual no altera el resultado del juego.
local Rng = {}
Rng.__index = Rng

local MOD = 2147483647

-- Hash estable de una cadena a un entero; multiplicador pequeño para no perder
-- precisión en Lua 5.1/LuaJIT (los productos quedan por debajo de 2^53).
local function hashString(text)
  local h = 5381
  for index = 1, #text do
    h = (h * 33 + text:byte(index)) % MOD
  end
  return h
end

-- Acepta cualquier generador con :random; se usa cuando love.math no existe
-- (tests sin LÖVE) para mantener la reproducibilidad sin dependencias.
local function fallback(seed)
  local state = math.floor(math.abs(tonumber(seed) or 1)) % MOD
  if state <= 0 then state = 1 end

  local gen = {}

  function gen:random(a, b)
    state = (state * 48271) % MOD
    local value = (state - 1) / (MOD - 1)
    if b ~= nil then
      return math.floor(value * (b - a + 1)) + a
    elseif a ~= nil then
      return math.floor(value * a) + 1
    end
    return value
  end

  return gen
end

function Rng.new(seed)
  seed = math.floor(tonumber(seed) or 1)
  local gen
  if love and love.math and love.math.newRandomGenerator then
    gen = love.math.newRandomGenerator(seed)
  else
    gen = fallback(seed)
  end
  return setmetatable({ gen = gen, seed = seed }, Rng)
end

-- Envuelve un generador ya existente sin crear otro (útil para reutilizar el
-- RNG del mapa sin duplicar estado).
function Rng.wrap(gen)
  if getmetatable(gen) == Rng then return gen end
  return setmetatable({ gen = gen, seed = nil }, Rng)
end

-- Semilla derivada: combina la base con el nombre del sistema. El barajado
-- evita que dos sistemas arranquen con secuencias casi idénticas.
function Rng.seedFor(baseSeed, key)
  baseSeed = math.floor(math.abs(tonumber(baseSeed) or 1)) % MOD
  local h = (hashString(key) + baseSeed) % MOD
  h = (h * 131 + 17) % MOD
  if h <= 0 then h = 1 end
  return h
end

function Rng:random(a, b)
  if b ~= nil then
    return self.gen:random(a, b)
  elseif a ~= nil then
    return self.gen:random(a)
  end
  return self.gen:random()
end

function Rng:chance(probability)
  return self:random() < (probability or 0)
end

function Rng:range(min, max)
  return self:random(min, max)
end

function Rng:pick(list)
  if not list or #list == 0 then return nil end
  return list[self:random(1, #list)]
end

-- Crea un stream persistente por sistema para una run/piso. Se cachea en
-- run.rngStreams para que cada llamada continúe la misma secuencia.
function Rng.forRun(run, key)
  if type(run) ~= "table" then return Rng.new(1) end
  local streams = run.rngStreams
  if type(streams) ~= "table" then
    streams = {}
    run.rngStreams = streams
  end
  local stream = streams[key]
  if not stream then
    local base = run.floorSeed or run.seed or 1
    stream = Rng.new(Rng.seedFor(base, key))
    streams[key] = stream
  end
  return stream
end

return Rng
