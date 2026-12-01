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
-- package org.allbinary.game.layer.hud
LapInfo = {}
package.loaded['org.allbinary.game.layer.hud.LapInfo'] = LapInfo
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
LapInfo.__index = LapInfo
LapInfo.className = 'LapInfo'
LapInfo.javaClassName = 'org.allbinary.game.layer.hud.LapInfo'
LapInfo._init_fields = =>
  if self.numberOfLaps == nil
    self.numberOfLaps = 0
  if self.totalLaps == nil
    self.totalLaps = 0
  return
LapInfo._jinit = (self, totalLaps) ->
  LapInfo._init_fields(self)
  self.totalLaps = totalLaps
  self.numberOfLaps = 1
  return self
LapInfo.new = (...) ->
  self = setmetatable({}, LapInfo)
  LapInfo._jinit(self, ...)
  return self
LapInfo.add = =>
  self.numberOfLaps = self.numberOfLaps + 1
  return
LapInfo.getCurrentLap = =>
  return self.numberOfLaps
LapInfo.getTotalLaps = =>
  return self.totalLaps
LapInfo.isDone = =>
  if self.numberOfLaps >= self.totalLaps
    return true
  return false
LapInfo.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('isDone: ')
  stringBuffer\appendboolean(self\isDone())
  stringBuffer\append(' CurrentLap: ')
  stringBuffer\appendint(self\getCurrentLap())
  stringBuffer\append(' Total Laps: ')
  stringBuffer\appendint(self\getTotalLaps())
  return tostring(stringBuffer)
LapInfo.__tostring = (self) ->
  return self\toString()
LapInfo.NULL_LAP_INFO = LapInfo.new(-1)
return LapInfo

