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
-- package org.allbinary.game.layer
Driver = {}
package.loaded['org.allbinary.game.layer.Driver'] = Driver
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
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
Aggression = java_lazy('org.allbinary.game.layer.Aggression')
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
Driver.__index = Driver
Driver.className = 'Driver'
Driver.javaClassName = 'org.allbinary.game.layer.Driver'
Driver._init_fields = =>
  self.turnSpeed = SmallIntegerSingletonFactory.getInstance()\getAt(0)
  self.trackPathSelectionSkill = SmallIntegerSingletonFactory.getInstance()\getAt(0)
  if self.aggression == nil
    self.aggression = nil
  return
Driver._jinit = (self, turnSpeed, trackPathSelectionSkill, aggression) ->
  Driver._init_fields(self)
  self\setTurnSpeed(turnSpeed)
  self\setTrackPathSelectionSkill(trackPathSelectionSkill)
  self.aggression = aggression
  return self
Driver.new = (...) ->
  self = setmetatable({}, Driver)
  Driver._jinit(self, ...)
  return self
Driver.getTurnSpeed = =>
  return self.turnSpeed
Driver.setTurnSpeed = (turnSpeed) =>
  self.turnSpeed = turnSpeed
  return
Driver.getTrackPathSelectionSkill = =>
  return self.trackPathSelectionSkill
Driver.setTrackPathSelectionSkill = (trackPathSelectionSkill) =>
  self.trackPathSelectionSkill = trackPathSelectionSkill
  return
Driver.getAggression = =>
  return self.aggression
Driver.setAggression = (aggression) =>
  self.aggression = aggression
  return
Driver.NULL_DRIVER = Driver.new(SmallIntegerSingletonFactory.getInstance()\getAt(0), SmallIntegerSingletonFactory.getInstance()\getAt(0), Aggression.new(SmallIntegerSingletonFactory.getInstance()\getAt(0), SmallIntegerSingletonFactory.getInstance()\getAt(0), SmallIntegerSingletonFactory.getInstance()\getAt(0)))
return Driver

