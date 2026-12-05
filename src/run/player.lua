-- player.lua: personaje controlado por el jugador y ataque automático.
local Data = require("src.run.data")
local Util = require("src.utils.util")
local Director = require("src.run.director")
local CharacterSprites = require("src.utils.character_sprites")

local Player = {}
Player.__index = Player

function Player.new(x, y, characterId)
  local self = setmetatable({}, Player)
  self.x = x
  self.y = y
  self.characterId = Data.characters[characterId] and characterId or "amado"
  self.character = Data.characters[self.characterId]
  self.radius = Data.player.radius
  self.sprites = CharacterSprites.get(self.characterId)
  local spriteCfg = Data.player.sprite or {}
  self.spriteScale = self.character.spriteScale or spriteCfg.scale or 1
  self.animName = "idle"
  self.animDirection = "down"
  self.animFrame = 1
  self.animClock = 0
  self.animAttackTimer = 0
  self.animAttackDuration = 0
  self.animHurtTimer = 0
  self.animHurtDuration = 0
  self.facingX = 1
  self.facingY = 0
  self.moveX = 0
  self.moveY = 0
  self.moving = false
  self.attackTimer = 0.3
  self.spinTimer = 0
  self.shieldTimer = 0
  self.invuln = 0
  self.shield = 0
  self.shieldMax = 0
  self.shieldDelay = 0
  self.slowTimer = 0
  self.slowFactor = 1
  self.timeLockTimer = 0
  self.pullTimer = 0
  self.pullTotal = 0
  return self
end

function Player:startPull(x, y, duration)
  self.pullStartX = self.x
  self.pullStartY = self.y
  self.pullX = x
  self.pullY = y
  self.pullTotal = math.max(0.01, duration or 0.4)
  self.pullTimer = self.pullTotal
end

function Player:applySlow(duration, factor)
  self.slowTimer = math.max(self.slowTimer or 0, duration or 0)
  self.slowFactor = math.min(self.slowFactor or 1, factor or 1)
end

function Player:freeze(duration)
  self.timeLockTimer = math.max(self.timeLockTimer or 0, duration or 0)
end

function Player:setupShield(maxHp)
  local percent = self.character.shieldPercent
  if not percent then return end
  self.shieldMax = maxHp * percent
  self.shield = self.shieldMax
  self.shieldDelay = 0
end

function Player:refreshShield(maxHp)
  local percent = self.character.shieldPercent
  if not percent then return end

  local ratio = 1
  if self.shieldMax > 0 then
    ratio = self.shield / self.shieldMax
  end
  self.shieldMax = maxHp * percent
  self.shield = self.shieldMax * ratio
end

function Player:updateShield(dt)
  local def = self.character
  if not def.shieldPercent or self.shieldMax <= 0 then return end

  if self.shieldDelay > 0 then
    self.shieldDelay = math.max(0, self.shieldDelay - dt)
    return
  end

  local repair = self.shieldMax * (def.shieldRepairRate or 0) * dt
  self.shield = math.min(self.shieldMax, self.shield + repair)
end

function Player:meleeRange(level)
  local def = self.character
  local progress = Util.clamp(
    (level - 1) / (def.meleeLevelSpan or 9),
    0,
    1
  )
  local factor = def.meleeRangeMinFactor
    + (def.meleeRangeMaxFactor - def.meleeRangeMinFactor) * progress
  return self.radius * factor
end

function Player:moveDirection()
  if self.moving then
    return self.moveX, self.moveY
  end
  return self.facingX, self.facingY
end

function Player:startAttackAnim(attackRate)
  if not self.sprites then return end
  local clip = CharacterSprites.duration(self.sprites, "attack")
  if clip <= 0 then return end

  -- La cadencia manda: si el clip LPC es más largo, se acelera para terminar
  -- antes del siguiente disparo y no congelar la lectura del combate.
  local cadence = 1 / math.max(attackRate or 1, 0.01)
  self.animAttackDuration = math.max(0.05, math.min(clip, cadence))
  self.animAttackTimer = self.animAttackDuration
  self:updateAnimation(0)
end

function Player:startHurtAnim()
  if not self.sprites then return end
  local clip = CharacterSprites.duration(self.sprites, "hurt")
  if clip <= 0 then return end

  local cfg = Data.player.sprite or {}
  self.animHurtDuration = math.max(0.05, math.min(clip, cfg.hurtDuration or 0.35))
  self.animHurtTimer = self.animHurtDuration
  self:updateAnimation(0)
end

function Player:updateAnimation(dt)
  dt = dt or 0
  self.animClock = (self.animClock or 0) + dt
  self.animDirection = CharacterSprites.directionFromVector(
    self.facingX,
    self.facingY,
    self.animDirection
  )

  if not self.sprites then
    self.animName = self.moving and "walk" or "idle"
    self.animFrame = 1
    return
  end

  if (self.animHurtTimer or 0) > 0 and (self.animHurtDuration or 0) > 0 then
    local progress = 1 - self.animHurtTimer / self.animHurtDuration
    self.animName = "hurt"
    self.animFrame = CharacterSprites.frameAt(self.sprites, "hurt", progress)
  elseif (self.animAttackTimer or 0) > 0 and (self.animAttackDuration or 0) > 0 then
    local progress = 1 - self.animAttackTimer / self.animAttackDuration
    self.animName = "attack"
    self.animFrame = CharacterSprites.frameAt(self.sprites, "attack", progress)
  elseif self.moving then
    self.animName = "walk"
    self.animFrame = CharacterSprites.loopFrame(self.sprites, "walk", self.animClock)
  else
    self.animName = "idle"
    self.animFrame = 1
  end
end

function Player:visualCenterY()
  local cfg = Data.player.sprite or {}
  if not self.sprites then return self.y end
  local footY = self.y + (cfg.footOffsetY or 0)
  return footY - self.sprites.frameSize * self.spriteScale * (cfg.bodyCenterFactor or 0.375)
end

function Player:tryAttack(run, attackRate)
  local basic = self.character.basic

  if basic == "melee" then
    local range = self:meleeRange(run.playerLevel)
    local target = run:nearestEnemy(range, true)
    if not target then return false end

    self.attackTimer = 1 / attackRate
    local angle = Util.atan2(target.y - self.y, target.x - self.x)
    self.facingX = math.cos(angle)
    self.facingY = math.sin(angle)
    run:meleeSpin(self, range, run.stats.damage)
    self:startAttackAnim(attackRate)
    return true
  end

  local range = self.character.attackRange or Data.player.attackRange
  local target = run:nearestEnemy(range, true)
  if not target then return false end

  self.attackTimer = 1 / attackRate
  local angle = Util.atan2(target.y - self.y, target.x - self.x)
  self.facingX = math.cos(angle)
  self.facingY = math.sin(angle)

  if basic == "chain" then
    run:spawnProjectile(self.x, self.y, angle, run.stats.damage, false, {
      kind = "chain",
      chain = self.character.chain,
    })
  else
    run:spawnProjectile(self.x, self.y, angle, run.stats.damage, false, {
      kind = "spark",
      mark = true,
    })
  end
  self:startAttackAnim(attackRate)
  return true
end

function Player:update(dt, dx, dy, run)
  self.animAttackTimer = math.max(0, (self.animAttackTimer or 0) - dt)
  self.animHurtTimer = math.max(0, (self.animHurtTimer or 0) - dt)
  self.slowTimer = math.max(0, (self.slowTimer or 0) - dt)
  self.timeLockTimer = math.max(0, (self.timeLockTimer or 0) - dt)
  if self.slowTimer <= 0 then
    self.slowFactor = 1
  end
  if self.timeLockTimer > 0 then
    dx, dy = 0, 0
  end

  if self.pullTimer > 0 then
    self.pullTimer = math.max(0, self.pullTimer - dt)
    local progress = 1
    if self.pullTotal > 0 then
      progress = 1 - self.pullTimer / self.pullTotal
    end
    progress = Util.clamp(progress, 0, 1)

    self.x = self.pullStartX + (self.pullX - self.pullStartX) * progress
    self.y = self.pullStartY + (self.pullY - self.pullStartY) * progress

    local pdx = self.pullX - self.x
    local pdy = self.pullY - self.y
    local pmag = math.sqrt(pdx * pdx + pdy * pdy)
    if pmag > 0.001 then
      self.facingX = pdx / pmag
      self.facingY = pdy / pmag
    end

    self.moving = false
    self.moveX = 0
    self.moveY = 0
    self:updateShield(dt)
    self.spinTimer = math.max(0, self.spinTimer - dt)
    self.attackTimer = math.max(0, self.attackTimer - dt)

    if self.pullTimer <= 0 then
      self.x, self.y = self.pullX, self.pullY
      self.pullStartX, self.pullStartY = nil, nil
      self.pullX, self.pullY = nil, nil
    end
    self:updateAnimation(dt)
    return
  end

  local mag = math.sqrt(dx * dx + dy * dy)
  if mag > 1 then
    dx = dx / mag
    dy = dy / mag
    mag = 1
  end

  self.moving = mag > 0.01
  self.moveX = dx
  self.moveY = dy

  if self.moving then
    self.facingX = dx / mag
    self.facingY = dy / mag
  end

  local speed = run.stats.speed * (self.character.speedMultiplier or 1)
  if self.slowTimer > 0 then
    speed = speed * self.slowFactor
  end
  local attackRate = run.stats.attackRate
  if run.turboTimer > 0 then
    speed = speed * Data.abilities.turbo.speedMultiplier
    attackRate = attackRate * Data.abilities.turbo.attackRateMultiplier
  end

  self.x, self.y = run.dungeon:moveCircle(
    self.x,
    self.y,
    dx * speed * dt,
    dy * speed * dt,
    self.radius
  )

  self:updateShield(dt)

  self.spinTimer = math.max(0, self.spinTimer - dt)
  self.attackTimer = self.attackTimer - dt
  if self.attackTimer <= 0 and self.timeLockTimer <= 0 then
    -- Si no hay objetivo visible se reintenta en el siguiente frame.
    if not self:tryAttack(run, attackRate) then
      self.attackTimer = 0
    end
  end

  self:updateAnimation(dt)
end

function Player:takeDamage(amount, run, sourceEnemy)
  if run.over then return false end
  if run.sandbox and run.sandboxInvuln then return false end
  if self.invuln > 0 then return false end
  if self.shieldTimer > 0 then return false end

  -- Sifón debe contar el impacto aunque el escudo absorba todo el daño.
  local incoming = amount
  self.shieldDelay = self.character.shieldRepairDelay or 0

  if self.shield > 0 then
    local absorbed = math.min(self.shield, amount)
    self.shield = self.shield - absorbed
    amount = amount - absorbed
  end

  if amount > 0 then
    local before = run.hp
    run.hp = run.hp - amount
    local lost = math.max(0, before - run.hp)
    if lost > 0 then
      Director.onPlayerDamaged(run, lost)
    end
    if run.shake then run:shake(3, 0.16) end
    if sourceEnemy and sourceEnemy.onDamageDealt then
      sourceEnemy:onDamageDealt(amount, run)
    end
    self:startHurtAnim()
  end

  if incoming > 0 and sourceEnemy and sourceEnemy.onPlayerDamaged then
    sourceEnemy:onPlayerDamaged(incoming, run)
  end

  self.invuln = Data.player.invulnTime
  if run.hp <= 0 then
    run.hp = 0
    run:gameOver()
  end
  return true
end

function Player:draw(run)
  local color = self.character.color
  local cfg = Data.player.sprite or {}
  local hasSprite = self.sprites ~= nil
  local footY = self.y
  local centerY = self:visualCenterY()

  love.graphics.setColor(0, 0, 0, 0.35)
  if hasSprite then
    footY = self.y + (cfg.footOffsetY or 0)
    love.graphics.ellipse(
      "fill",
      self.x,
      footY + (cfg.shadowOffsetY or 2),
      self.radius + 2,
      (self.radius + 2) * 0.55
    )
  else
    love.graphics.circle("fill", self.x, self.y + 3, self.radius + 2)
  end

  local drew = false
  if hasSprite then
    drew = CharacterSprites.draw(
      self.sprites,
      self.animName or "idle",
      self.animDirection or "down",
      self.animFrame or 1,
      self.x,
      footY,
      self.spriteScale,
      1
    )
  end

  if not drew then
    love.graphics.setColor(color[1], color[2], color[3])
    love.graphics.circle("fill", self.x, self.y, self.radius)
    love.graphics.setColor(color[1] * 0.30, color[2] * 0.30, color[3] * 0.30)
    love.graphics.circle("line", self.x, self.y, self.radius)

    love.graphics.setColor(1, 1, 1)
    love.graphics.circle("fill", self.x + self.facingX * 8, self.y + self.facingY * 8, 4)
  end

  if self.spinTimer > 0 then
    local t = love.timer.getTime()
    love.graphics.setColor(color[1], color[2], color[3], self.spinTimer * 4)
    love.graphics.setLineWidth(3)
    for i = 0, 2 do
      love.graphics.arc(
        "line",
        self.x,
        centerY,
        self.radius * 1.8,
        t * 18 + i * (math.pi * 2 / 3),
        t * 18 + i * (math.pi * 2 / 3) + 0.8
      )
    end
    love.graphics.setLineWidth(1)
  end

  if self.shieldTimer > 0 then
    love.graphics.setColor(0.95, 0.80, 0.30)
    love.graphics.setLineWidth(2)
    love.graphics.circle("line", self.x, centerY, self.radius + 9)
    love.graphics.setLineWidth(1)
  end

  if self.slowTimer > 0 then
    love.graphics.setColor(0.36, 0.82, 0.45, 0.85)
    love.graphics.setLineWidth(2)
    love.graphics.circle("line", self.x, centerY, self.radius + 5)
    love.graphics.setLineWidth(1)
  end

  if self.timeLockTimer > 0 then
    local t = love.timer.getTime()
    love.graphics.setColor(0.55, 0.72, 1.00, 0.95)
    love.graphics.setLineWidth(2)
    love.graphics.circle("line", self.x, centerY, self.radius + 8)
    love.graphics.line(self.x, centerY, self.x, centerY - self.radius - 10)
    love.graphics.line(
      self.x,
      centerY,
      self.x + math.cos(t * 8) * (self.radius + 7),
      centerY + math.sin(t * 8) * (self.radius + 7)
    )
    love.graphics.setLineWidth(1)
  end

  if self.shield > 0.05 then
    local t = love.timer.getTime()
    local colors = {
      { 1.00, 0.28, 0.35 },
      { 1.00, 0.68, 0.20 },
      { 1.00, 0.94, 0.28 },
      { 0.30, 0.92, 0.48 },
      { 0.34, 0.68, 1.00 },
      { 0.82, 0.42, 1.00 },
    }
    local alpha = 0.45 + 0.35 * (self.shield / self.shieldMax)
    love.graphics.setLineWidth(3)
    for i, color in ipairs(colors) do
      local a1 = t * 1.8 + (i - 1) * (math.pi * 2 / #colors)
      love.graphics.setColor(color[1], color[2], color[3], alpha)
      love.graphics.arc(
        "line",
        "open",
        self.x,
        centerY,
        self.radius + 8,
        a1,
        a1 + 0.55
      )
    end
    love.graphics.setLineWidth(1)
  end

  if run and run.turboTimer > 0 then
    love.graphics.setColor(0.45, 1.00, 0.55, 0.75)
    love.graphics.circle("line", self.x, centerY, self.radius + 13)
  end
end

return Player
