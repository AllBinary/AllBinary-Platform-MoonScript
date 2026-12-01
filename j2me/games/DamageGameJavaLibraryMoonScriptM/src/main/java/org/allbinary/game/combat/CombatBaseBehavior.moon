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
-- package org.allbinary.game.combat
CombatBaseBehavior = {}
package.loaded['org.allbinary.game.combat.CombatBaseBehavior'] = CombatBaseBehavior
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
DamageableBaseBehavior = java_lazy('org.allbinary.game.combat.damage.DamageableBaseBehavior')
DestroyableBaseBehavior = java_lazy('org.allbinary.game.combat.destroy.DestroyableBaseBehavior')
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
CombatBaseBehavior.__index = CombatBaseBehavior
CombatBaseBehavior.className = 'CombatBaseBehavior'
CombatBaseBehavior.javaClassName = 'org.allbinary.game.combat.CombatBaseBehavior'
CombatBaseBehavior._init_fields = =>
  if self.damageableBaseBehavior == nil
    self.damageableBaseBehavior = nil
  if self.destroyableBaseBehavior == nil
    self.destroyableBaseBehavior = nil
  if self.readyForExplosion == nil
    self.readyForExplosion = false
  return
CombatBaseBehavior._jinit = (self, damageableBaseBehavior, destroyableBaseBehavior) ->
  CombatBaseBehavior._init_fields(self)
  self.damageableBaseBehavior = damageableBaseBehavior
  self.destroyableBaseBehavior = destroyableBaseBehavior
  return self
CombatBaseBehavior.new = (...) ->
  self = setmetatable({}, CombatBaseBehavior)
  CombatBaseBehavior._jinit(self, ...)
  return self
CombatBaseBehavior.getDamageableBaseBehavior = =>
  return self.damageableBaseBehavior
CombatBaseBehavior.getDestroyableBaseBehavior = =>
  return self.destroyableBaseBehavior
CombatBaseBehavior.isReadyForExplosion = =>
  return self.readyForExplosion
CombatBaseBehavior.setReadyForExplosion = (readyForExplosion) =>
  self.readyForExplosion = readyForExplosion
  return
CombatBaseBehavior.NULL_COMBAT_BEHAVIOR = CombatBaseBehavior.new(DamageableBaseBehavior.getInstance(), DestroyableBaseBehavior.getInstance())
return CombatBaseBehavior

