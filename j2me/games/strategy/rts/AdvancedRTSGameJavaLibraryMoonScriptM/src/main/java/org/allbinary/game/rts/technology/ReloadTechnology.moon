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
ReloadTechnology = {}
package.loaded['org.allbinary.game.rts.technology.ReloadTechnology'] = ReloadTechnology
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
ReloadTechnology.__index = ReloadTechnology
ReloadTechnology.className = 'ReloadTechnology'
ReloadTechnology.javaClassName = 'org.allbinary.game.rts.technology.ReloadTechnology'
ReloadTechnology.java_implements = ' RTSInterface '
ReloadTechnology.java_interfaces = ->
  return {RTSInterface}
ReloadTechnology._init_fields = =>
  if self.level == nil
    self.level = 0
  if self.maxLevel == nil
    self.maxLevel = 0
  return
ReloadTechnology._jinit = (self, maxLevel) ->
  ReloadTechnology._init_fields(self)
  self.maxLevel = maxLevel
  return self
ReloadTechnology.new = (...) ->
  self = setmetatable({}, ReloadTechnology)
  ReloadTechnology._jinit(self, ...)
  return self
ReloadTechnology.isCompleted = =>
  return false
ReloadTechnology.getPercentComplete = =>
  return 0
ReloadTechnology.getLevel = =>
  return self.level
ReloadTechnology.getMaxLevel = =>
  return self.maxLevel
ReloadTechnology.getCost = =>
  return 0
ReloadTechnology.downgrade = =>
  return
ReloadTechnology.getDowngradeCost = =>
  return 0
ReloadTechnology.isDowngradeable = =>
  return false
ReloadTechnology.getUpgradeCost = =>
  return (self\getLevel() * self\getLevel()) * 1000
ReloadTechnology.isUpgradeable = =>
  if self\getLevel() < self\getMaxLevel()
    return true
  else
    return false
  return
ReloadTechnology.upgrade = =>
  self.level = self.level + 1
  unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance()
  unitTechnologySingletonFactory\setReload(unitTechnologySingletonFactory\getReload() + (self\getLevel() * 10))
  return
ReloadTechnology.isSelfUpgradeable = =>
  return false
return ReloadTechnology

