-- character_sprites.lua: carga perezosa de hojas LPC por personaje.
-- Los metadatos generados mandan: frame, filas y origen salen de meta.lua.
local Json = require("src.utils.json")
local Util = require("src.utils.util")

local CharacterSprites = {}

local cache = {}
local REQUIRED = { "idle", "walk", "attack", "hurt" }

local function validId(id)
  return type(id) == "string" and id:match("^[%w_%-]+$") ~= nil
end

function CharacterSprites.validateMeta(meta)
  if type(meta) ~= "table" then
    return false, "metadatos ausentes"
  end
  if type(meta.frame_size) ~= "number" or meta.frame_size <= 0 then
    return false, "frame_size inválido"
  end
  if type(meta.origin) ~= "table"
    or type(meta.origin.x) ~= "number"
    or type(meta.origin.y) ~= "number" then
    return false, "origen inválido"
  end
  if type(meta.direction_rows) ~= "table" then
    return false, "direction_rows ausente"
  end

  for _, direction in ipairs({ "up", "left", "down", "right" }) do
    local row = meta.direction_rows[direction]
    if type(row) ~= "number" or row < 1 or row > 4 then
      return false, "fila inválida para " .. direction
    end
  end

  for _, name in ipairs(REQUIRED) do
    local anim = meta.animations and meta.animations[name]
    if type(anim) ~= "table" then
      return false, "animación ausente: " .. name
    end
    if type(anim.file) ~= "string" or anim.file:find("/", 1, true) then
      return false, "archivo inválido: " .. name
    end
    if type(anim.frames) ~= "number"
      or anim.frames < 1
      or anim.frames % 1 ~= 0 then
      return false, "frames inválidos: " .. name
    end
    if type(anim.fps) ~= "number" or anim.fps <= 0 then
      return false, "fps inválidos: " .. name
    end
  end

  return true
end

local function loadMeta(id)
  local ok, meta = pcall(require, "assets.characters." .. id .. ".meta")
  if ok and CharacterSprites.validateMeta(meta) then
    return meta
  end

  if not love or not love.filesystem or not love.filesystem.read then
    return nil
  end
  local path = "assets/characters/" .. id .. "/meta.json"
  local okRead, text = pcall(love.filesystem.read, path)
  if not okRead or type(text) ~= "string" then
    return nil
  end

  local okJson, decoded = pcall(Json.decode, text)
  if not okJson or not CharacterSprites.validateMeta(decoded) then
    return nil
  end
  return decoded
end

local function loadSheet(id, meta, name)
  if not love or not love.graphics or not love.graphics.newImage then
    return nil
  end
  local anim = meta.animations[name]
  local path = "assets/characters/" .. id .. "/" .. anim.file
  local okImage, image = pcall(love.graphics.newImage, path)
  if not okImage or not image then
    return nil
  end

  if image.setFilter then
    image:setFilter("nearest", "nearest")
  end
  local width, height = image:getWidth(), image:getHeight()
  if image.getDimensions then
    width, height = image:getDimensions()
  end
  local frameSize = meta.frame_size
  local expectedW = anim.frames * frameSize
  local expectedH = frameSize * 4
  if width ~= expectedW or height ~= expectedH then
    return nil
  end

  if not love.graphics.newQuad then return nil end

  local quads = {}
  for row = 1, 4 do
    for frame = 1, anim.frames do
      quads[(row - 1) * anim.frames + frame] = love.graphics.newQuad(
        (frame - 1) * frameSize,
        (row - 1) * frameSize,
        frameSize,
        frameSize,
        width,
        height
      )
    end
  end

  return {
    image = image,
    quads = quads,
    frames = anim.frames,
    fps = anim.fps,
    duration = anim.frames / anim.fps,
    loop = anim.loop == true,
  }
end

function CharacterSprites.get(id)
  if not validId(id) then return nil end
  local cached = cache[id]
  if cached ~= nil then
    return cached or nil
  end

  local meta = loadMeta(id)
  if not meta then
    cache[id] = false
    return nil
  end

  local sheets = {}
  for _, name in ipairs(REQUIRED) do
    local sheet = loadSheet(id, meta, name)
    if not sheet then
      cache[id] = false
      return nil
    end
    sheets[name] = sheet
  end

  local sprite = {
    id = id,
    meta = meta,
    sheets = sheets,
    frameSize = meta.frame_size,
    origin = meta.origin,
    directionRows = meta.direction_rows,
  }
  cache[id] = sprite
  return sprite
end

function CharacterSprites.clear()
  cache = {}
end

function CharacterSprites.directionFromVector(fx, fy, fallback)
  fx = fx or 0
  fy = fy or 0
  if math.abs(fx) + math.abs(fy) < 0.001 then
    return fallback or "down"
  end
  if math.abs(fx) >= math.abs(fy) then
    return fx >= 0 and "right" or "left"
  end
  return fy >= 0 and "down" or "up"
end

function CharacterSprites.duration(sprite, name)
  if not sprite or not sprite.sheets[name] then return 0 end
  return sprite.sheets[name].duration
end

function CharacterSprites.frameAt(sprite, name, progress)
  local sheet = sprite and sprite.sheets[name]
  if not sheet then return 1 end
  progress = Util.clamp(progress or 0, 0, 1)
  local frame = math.floor(progress * sheet.frames) + 1
  return math.min(sheet.frames, math.max(1, frame))
end

function CharacterSprites.loopFrame(sprite, name, time)
  local sheet = sprite and sprite.sheets[name]
  if not sheet then return 1 end
  local frame = math.floor((time or 0) * sheet.fps) % sheet.frames + 1
  return frame
end

function CharacterSprites.draw(sprite, name, direction, frame, x, y, scale, alpha)
  local sheet = sprite and sprite.sheets[name]
  if not sheet then return false end

  local row = sprite.directionRows[direction] or sprite.directionRows.down
  frame = math.min(sheet.frames, math.max(1, frame or 1))
  local quad = sheet.quads[(row - 1) * sheet.frames + frame]
  if not quad then return false end

  love.graphics.setColor(1, 1, 1, alpha or 1)
  love.graphics.draw(
    sheet.image,
    quad,
    x,
    y,
    0,
    scale or 1,
    scale or 1,
    sprite.origin.x,
    sprite.origin.y
  )
  return true
end

return CharacterSprites
