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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
Health.__index = Health
Health.className = 'Health'
Health.javaClassName = 'org.allbinary.game.health.Health'
Health.java_implements = ' HealthInterface '
Health.java_interfaces = ->
  return {HealthInterface}
Health._init_fields = =>
  if self.health_pHealth == nil
    self.health_pHealth = 0
  if self.maxHealth_pHealth == nil
    self.maxHealth_pHealth = 0
  self.healthListenerInterface_pHealth = NullHealthListener.NULL_HEALTH_LISTENER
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
  newHealth = (((self\getHealth() + ahealth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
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
    stringBuffer\append(require('allbinary_java').to_string(self))
    ForcedLogUtil.log(require('allbinary_java').to_string(stringBuffer), self)
    return
  health = (((self\getHealth() - ahealth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self\setHealth(health)
  return
Health.isAlive = =>
  if self\getHealth() <= 0
    return false
  else
    return true
  return
Health.getMaxHealth = =>
  return self.maxHealth_pHealth
Health.setMaxHealth = (maxHealth) =>
  self.maxHealth_pHealth = maxHealth
  return
Health.setHealth = (health) =>
  if health > self\getMaxHealth()
    self.health_pHealth = self\getMaxHealth()
  elseif health < 0
    self.health_pHealth = 0
  else
    self.health_pHealth = health
  if not rawequal(self.healthListenerInterface_pHealth, nil)
    self.healthListenerInterface_pHealth\onHealthChange()
  return
Health.getHealth = =>
  return self.health_pHealth
Health.addListener = (healthGraphic) =>
  self.healthListenerInterface_pHealth = healthGraphic
  return
Health.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(Health.HEALTH_LABEL)
  stringBuffer\appendint(self.health_pHealth)
  stringBuffer\append(Health.MAX_HEALTH_LABEL)
  stringBuffer\appendint(self.maxHealth_pHealth)
  return require('allbinary_java').to_string(stringBuffer)
Health.__tostring = (self) ->
  return self\toString()
Health.NULL_HEALTH = Health.new(0)
Health.NAME = 'Health Resource'
Health.HEALTH_LABEL = 'Health: '
Health.MAX_HEALTH_LABEL = ' Max: '
return Health

