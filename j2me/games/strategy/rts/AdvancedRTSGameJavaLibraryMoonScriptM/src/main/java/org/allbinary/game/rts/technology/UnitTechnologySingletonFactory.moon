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
UnitTechnologySingletonFactory = {}
package.loaded['org.allbinary.game.rts.technology.UnitTechnologySingletonFactory'] = UnitTechnologySingletonFactory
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
UnitTechnologySingletonFactory.__index = UnitTechnologySingletonFactory
UnitTechnologySingletonFactory.className = 'UnitTechnologySingletonFactory'
UnitTechnologySingletonFactory.javaClassName = 'org.allbinary.game.rts.technology.UnitTechnologySingletonFactory'
UnitTechnologySingletonFactory._init_fields = =>
  if self.damage == nil
    self.damage = 0
  if self.health == nil
    self.health = 0
  if self.reload == nil
    self.reload = 0
  if self.repair == nil
    self.repair = 0
  if self.speed == nil
    self.speed = 0
  return
UnitTechnologySingletonFactory.getInstance = ->
  return UnitTechnologySingletonFactory.instance_f
UnitTechnologySingletonFactory._jinit = (self) ->
  UnitTechnologySingletonFactory._init_fields(self)
  return self
UnitTechnologySingletonFactory.new = (...) ->
  self = setmetatable({}, UnitTechnologySingletonFactory)
  UnitTechnologySingletonFactory._jinit(self, ...)
  return self
UnitTechnologySingletonFactory.init = =>
  self\setDamage(0)
  self\setHealth(0)
  self\setReload(0)
  self\setRepair(0)
  self\setSpeed(0)
  return
UnitTechnologySingletonFactory.getDamage = =>
  return self.damage
UnitTechnologySingletonFactory.setDamage = (damage) =>
  self.damage = damage
  return
UnitTechnologySingletonFactory.getHealth = =>
  return self.health
UnitTechnologySingletonFactory.setHealth = (health) =>
  self.health = health
  return
UnitTechnologySingletonFactory.getReload = =>
  return self.reload
UnitTechnologySingletonFactory.setReload = (reload) =>
  self.reload = reload
  return
UnitTechnologySingletonFactory.getRepair = =>
  return self.repair
UnitTechnologySingletonFactory.setRepair = (repair) =>
  self.repair = repair
  return
UnitTechnologySingletonFactory.getSpeed = =>
  return self.speed
UnitTechnologySingletonFactory.setSpeed = (speed) =>
  self.speed = speed
  return
UnitTechnologySingletonFactory.instance_f = UnitTechnologySingletonFactory.new()
return UnitTechnologySingletonFactory

