-- test_character_sprites.lua: metadatos, quads y dirección de los sprites LPC.
package.path = "./?.lua;" .. package.path

local dimensions = {
  ["assets/characters/amado/attack.png"] = { 832, 256 },
  ["assets/characters/amado/hurt.png"] = { 384, 256 },
  ["assets/characters/amado/idle.png"] = { 64, 256 },
  ["assets/characters/amado/walk.png"] = { 512, 256 },
  ["assets/characters/mar/attack.png"] = { 384, 256 },
  ["assets/characters/mar/hurt.png"] = { 384, 256 },
  ["assets/characters/mar/idle.png"] = { 64, 256 },
  ["assets/characters/mar/walk.png"] = { 512, 256 },
  ["assets/characters/amileth/attack.png"] = { 448, 256 },
  ["assets/characters/amileth/hurt.png"] = { 384, 256 },
  ["assets/characters/amileth/idle.png"] = { 64, 256 },
  ["assets/characters/amileth/walk.png"] = { 512, 256 },
}

local failPath = false
local function noop() end

love = {
  filesystem = {
    read = function()
      return nil
    end,
  },
  graphics = {
    setColor = noop,
    draw = noop,
    newImage = function(path)
      if failPath and path:find("attack", 1, true) then
        error("fallo simulado")
      end
      local size = dimensions[path]
      assert(size, "ruta de imagen inesperada: " .. path)
      local image = {
        width = size[1],
        height = size[2],
        setFilter = noop,
        getWidth = function(self) return self.width end,
        getHeight = function(self) return self.height end,
        getDimensions = function(self) return self.width, self.height end,
      }
      return image
    end,
    newQuad = function(x, y, w, h)
      return { x = x, y = y, w = w, h = h }
    end,
  },
}

local CharacterSprites = require("src.utils.character_sprites")

local expected = {
  amado = { attack = 13, hurt = 6, idle = 1, walk = 8 },
  mar = { attack = 6, hurt = 6, idle = 1, walk = 8 },
  amileth = { attack = 7, hurt = 6, idle = 1, walk = 8 },
}

for _, id in ipairs({ "amado", "mar", "amileth" }) do
  local sprite = CharacterSprites.get(id)
  assert(sprite, "debe cargar el sprite de " .. id)
  assert(sprite.frameSize == 64, "el frame debe ser de 64 px")
  assert(sprite.origin.x == 32 and sprite.origin.y == 62, "el origen debe estar en los pies")

  for name, frames in pairs(expected[id]) do
    local sheet = sprite.sheets[name]
    assert(sheet and sheet.frames == frames, id .. "/" .. name .. " debe tener sus frames")
    assert(#sheet.quads == frames * 4, id .. "/" .. name .. " debe tener quads para 4 filas")
    assert(
      math.abs(sheet.duration - frames / sheet.fps) < 0.0001,
      "la duración debe derivarse de frames y fps"
    )
  end
end

assert(CharacterSprites.directionFromVector(1, 0, "down") == "right", "derecha")
assert(CharacterSprites.directionFromVector(-1, 0, "down") == "left", "izquierda")
assert(CharacterSprites.directionFromVector(0, 1, "down") == "down", "abajo")
assert(CharacterSprites.directionFromVector(0, -1, "down") == "up", "arriba")
assert(CharacterSprites.directionFromVector(0, 0, "left") == "left", "conserva el fallback")

local amado = CharacterSprites.get("amado")
assert(CharacterSprites.frameAt(amado, "attack", 0) == 1, "el ataque inicia en frame 1")
assert(CharacterSprites.frameAt(amado, "attack", 1) == 13, "el ataque termina en el último frame")
assert(CharacterSprites.frameAt(amado, "attack", 0.5) == 7, "el ataque avanza proporcionalmente")
assert(CharacterSprites.loopFrame(amado, "walk", 0) == 1, "el walk inicia en frame 1")
assert(CharacterSprites.loopFrame(amado, "walk", 0.125) == 2, "el walk avanza a 8 fps")

assert(CharacterSprites.duration(amado, "attack") > 0, "el ataque debe tener duración")
assert(CharacterSprites.duration(nil, "attack") == 0, "sin sprite no hay duración")

assert(CharacterSprites.get("no_existe") == nil, "un id inválido debe caer al fallback")
assert(CharacterSprites.get("../amado") == nil, "no debe aceptar rutas arbitrarias")
assert(not CharacterSprites.validateMeta({}), "los metadatos incompletos deben rechazarse")

CharacterSprites.clear()
failPath = true
assert(CharacterSprites.get("amado") == nil, "si falta una hoja debe usar el fallback")
failPath = false
CharacterSprites.clear()
assert(CharacterSprites.get("amado") ~= nil, "el fallback no debe envenenar la caché")

local drawn = false
love.graphics.draw = function()
  drawn = true
end
assert(CharacterSprites.draw(amado, "walk", "down", 1, 10, 20, 1, 1), "debe dibujar")
assert(drawn, "debe llamar a love.graphics.draw")

print("OK sprites LPC, orientación, frames y fallback")
