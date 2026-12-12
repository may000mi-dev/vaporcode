-- test_rng.lua: reproducibilidad de los streams y separación por sistema.
package.path = "./?.lua;" .. package.path

local function lcg(seed)
  local state = seed or 1
  return {
    random = function(_, a, b)
      state = (state * 1103515245 + 12345) % 2147483648
      local value = state / 2147483648
      if b ~= nil then
        return math.floor(value * (b - a + 1)) + a
      elseif a ~= nil then
        return math.floor(value * a) + 1
      end
      return value
    end,
  }
end

love = { math = { newRandomGenerator = lcg } }

local Rng = require("src.utils.rng")

local function sequence(rng, count)
  local out = {}
  for index = 1, count do
    out[index] = rng:random(1, 1000)
  end
  return table.concat(out, ",")
end

-- 1. Mismo seed => misma secuencia.
assert(sequence(Rng.new(1234), 20) == sequence(Rng.new(1234), 20),
  "Rng.new con el mismo seed debe repetir la secuencia")

-- 2. Seeds distintos => secuencias distintas.
assert(sequence(Rng.new(1), 20) ~= sequence(Rng.new(2), 20),
  "seeds distintos deben divergir")

-- 3. Semilla derivada estable y distinta por sistema.
assert(Rng.seedFor(99, "loot") == Rng.seedFor(99, "loot"),
  "seedFor debe ser determinista")
assert(Rng.seedFor(99, "loot") ~= Rng.seedFor(99, "combat"),
  "cada sistema debe tener semilla propia")
assert(Rng.seedFor(99, "loot") ~= Rng.seedFor(100, "loot"),
  "pisos distintos deben derivar semillas distintas")

-- 4. forRun cachea y separa sistemas; dos runs iguales reproducen todo.
local function simulate(seed)
  local run = { seed = seed }
  local loot = Rng.forRun(run, "loot")
  local boss = Rng.forRun(run, "boss")
  assert(Rng.forRun(run, "loot") == loot, "forRun debe cachear el stream")
  return sequence(loot, 12) .. "|" .. sequence(boss, 12)
end
assert(simulate(7) == simulate(7), "dos runs con el mismo seed deben coincidir")
assert(simulate(7) ~= simulate(8), "seeds distintos deben divergir")

-- 5. floorSeed tiene prioridad sobre seed para separar pisos.
local runA = { seed = 5, floorSeed = 500 }
local runB = { seed = 5, floorSeed = 900 }
assert(sequence(Rng.forRun(runA, "loot"), 8) ~= sequence(Rng.forRun(runB, "loot"), 8),
  "floorSeed debe separar los streams de cada piso")

-- 6. Fallback sin love.math: determinista e independiente de LÖVE.
love = {}
local fallbackA = Rng.new(42)
local fallbackB = Rng.new(42)
assert(sequence(fallbackA, 20) == sequence(fallbackB, 20),
  "el generador de respaldo debe ser determinista")
local value = fallbackA:random()
assert(value >= 0 and value < 1, "random() del respaldo debe estar en [0,1)")
local bounded = fallbackA:random(2, 6)
assert(bounded >= 2 and bounded <= 6, "random(a,b) del respaldo debe respetar el rango")

-- 7. Utilidades.
local util = Rng.new(3)
local list = { "a", "b", "c" }
local picked = util:pick(list)
assert(picked == "a" or picked == "b" or picked == "c", "pick debe elegir de la lista")
assert(util:chance(0) == false, "chance(0) nunca ocurre")
assert(util:chance(1) == true, "chance(1) siempre ocurre")

print("OK RNG: streams deterministas por sistema y reproducibles por seed")
