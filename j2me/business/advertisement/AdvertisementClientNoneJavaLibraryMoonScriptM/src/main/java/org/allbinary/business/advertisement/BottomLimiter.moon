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
-- package org.allbinary.business.advertisement
BottomLimiter = {}
package.loaded['org.allbinary.business.advertisement.BottomLimiter'] = BottomLimiter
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
GameAdState = java_lazy('org.allbinary.game.GameAdState')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
GameAdStateFactory = java_lazy('org.allbinary.business.advertisement.GameAdStateFactory')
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
BottomLimiter.__index = BottomLimiter
BottomLimiter.className = 'BottomLimiter'
BottomLimiter.javaClassName = 'org.allbinary.business.advertisement.BottomLimiter'
BottomLimiter._init_fields = =>
  if self.bottom == nil
    self.bottom = 0
  if self.deltaY == nil
    self.deltaY = 0
  if self.lower == nil
    self.lower = 0
  if self.higher == nil
    self.higher = 0
  return
BottomLimiter.getInstance = ->
  return BottomLimiter.instance_f
BottomLimiter._jinit = (self) ->
  BottomLimiter._init_fields(self)
  return self
BottomLimiter.new = (...) ->
  self = setmetatable({}, BottomLimiter)
  BottomLimiter._jinit(self, ...)
  return self
BottomLimiter.init = (lower, higher) =>
  self.lower = lower
  self.higher = higher
  return
BottomLimiter.update = =>
  displayInfo = DisplayInfoSingleton.getInstance()
  gameAdState = GameAdStateFactory.getInstance()\getCurrentInstance()
  if gameAdState\isShowingAt()
    self.deltaY = self.higher
  else
    self.deltaY = self.lower
  self.bottom = displayInfo\getLastHeight() - self.deltaY
  return
BottomLimiter.getDeltaY = =>
  return self.deltaY
BottomLimiter.getBottom = =>
  return self.bottom
BottomLimiter.instance_f = BottomLimiter.new()
return BottomLimiter

