-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.rts.technology
DamageTechnology = {}
package.loaded['org.allbinary.game.rts.technology.DamageTechnology'] = DamageTechnology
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
RTSInterface = java_lazy('org.allbinary.game.layer.RTSInterface')
UnitTechnologySingletonFactory = java_lazy('org.allbinary.game.rts.technology.UnitTechnologySingletonFactory')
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
DamageTechnology.__index = DamageTechnology
DamageTechnology.className = 'DamageTechnology'
DamageTechnology.javaClassName = 'org.allbinary.game.rts.technology.DamageTechnology'
DamageTechnology.java_implements = ' RTSInterface '
DamageTechnology.java_interfaces = ->
  return {RTSInterface}
DamageTechnology._init_fields = =>
  if self.level == nil
    self.level = 0
  if self.maxLevel == nil
    self.maxLevel = 0
  return
DamageTechnology._jinit = (self, maxLevel) ->
  DamageTechnology._init_fields(self)
  self.maxLevel = maxLevel
  return self
DamageTechnology.new = (...) ->
  self = setmetatable({}, DamageTechnology)
  DamageTechnology._jinit(self, ...)
  return self
DamageTechnology.isCompleted = =>
  return false
DamageTechnology.getPercentComplete = =>
  return 0
DamageTechnology.getLevel = =>
  return self.level
DamageTechnology.getMaxLevel = =>
  return self.maxLevel
DamageTechnology.getCost = =>
  return 0
DamageTechnology.downgrade = =>
  return
DamageTechnology.getDowngradeCost = =>
  return 0
DamageTechnology.isDowngradeable = =>
  return false
DamageTechnology.getUpgradeCost = =>
  return (self\getLevel() * self\getLevel()) * 1000
DamageTechnology.isUpgradeable = =>
  if self\getLevel() < self\getMaxLevel()
    return true
  else
    return false
  return
DamageTechnology.upgrade = =>
  self.level = self.level + 1
  unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance()
  unitTechnologySingletonFactory\setDamage(unitTechnologySingletonFactory\getDamage() + (self\getLevel() * 100))
  return
DamageTechnology.isSelfUpgradeable = =>
  return false
return DamageTechnology

