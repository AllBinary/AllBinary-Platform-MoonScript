-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.game.health
Health = {}
package.loaded['org.allbinary.game.health.Health'] = Health
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
HealthInterface = require('org.allbinary.game.health.HealthInterface')
HealthListenerInterface = java_lazy('org.allbinary.game.health.HealthListenerInterface')
NullHealthListener = java_lazy('org.allbinary.game.health.NullHealthListener')
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
Health.__index = Health
Health.className = 'Health'
Health.javaClassName = 'org.allbinary.game.health.Health'
Health.java_implements = ' HealthInterface '
Health.java_interfaces = ->
  return {HealthInterface}
Health._init_fields = =>
  if self.health == nil
    self.health = 0
  if self.maxHealth == nil
    self.maxHealth = 0
  self.healthListenerInterface = NullHealthListener.NULL_HEALTH_LISTENER
  return
Health._jinit = (self, maxHealth) ->
  Health._init_fields(self)
  self\setMaxHealth(maxHealth)
  self\setHealth(maxHealth)
  return self
Health.new = (...) ->
  self = setmetatable({}, Health)
  Health._jinit(self, ...)
  return self
Health.heal = (ahealth) =>
  newHealth = self\getHealth() + ahealth
  if newHealth > self\getMaxHealth()
    self\setHealth(self\getMaxHealth())
  else
    self\setHealth(newHealth)
  return
Health.healMax = =>
  self\setHealth(self\getMaxHealth())
  return
Health.isDamaged = =>
  if not rawequal(self\getHealth(), self\getMaxHealth())
    return true
  else
    return false
  return
Health.damage = (ahealth) =>
  if ahealth < 0
    stringBuffer = StringMaker.new()
    stringBuffer\append('******* Trying to heal when damaging. Damage: ')
    stringBuffer\appendint(ahealth)
    stringBuffer\append(CommonSeps.getInstance().SPACE)
    stringBuffer\append(tostring(self))
    ForcedLogUtil.log(tostring(stringBuffer), self)
    return
  health = self\getHealth() - ahealth
  self\setHealth(health)
  return
Health.isAlive = =>
  if self\getHealth() <= 0
    return false
  else
    return true
  return
Health.getMaxHealth = =>
  return self.maxHealth
Health.setMaxHealth = (maxHealth) =>
  self.maxHealth = maxHealth
  return
Health.setHealth = (health) =>
  if health > self\getMaxHealth()
    self.health = self\getMaxHealth()
  elseif health < 0
    self.health = 0
  else
    self.health = health
  if not rawequal(self.healthListenerInterface, nil)
    self.healthListenerInterface\onHealthChange()
  return
Health.getHealth = =>
  return self.health
Health.addListener = (healthGraphic) =>
  self.healthListenerInterface = healthGraphic
  return
Health.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(Health.HEALTH_LABEL)
  stringBuffer\appendint(self.health)
  stringBuffer\append(Health.MAX_HEALTH_LABEL)
  stringBuffer\appendint(self.maxHealth)
  return tostring(stringBuffer)
Health.__tostring = (self) ->
  return self\toString()
Health.NULL_HEALTH = Health.new(0)
Health.NAME = 'Health Resource'
Health.HEALTH_LABEL = 'Health: '
Health.MAX_HEALTH_LABEL = ' Max: '
return Health

