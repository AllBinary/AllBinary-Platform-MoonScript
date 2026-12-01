-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.time
GameTickTimeDelayHelper = {}
package.loaded['org.allbinary.time.GameTickTimeDelayHelper'] = GameTickTimeDelayHelper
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
GameTickTimeDelayHelper.__index = GameTickTimeDelayHelper
GameTickTimeDelayHelper.className = 'GameTickTimeDelayHelper'
GameTickTimeDelayHelper.javaClassName = 'org.allbinary.time.GameTickTimeDelayHelper'
GameTickTimeDelayHelper._init_fields = =>
  if self.timeDelta == nil
    self.timeDelta = 0
  if self.startTime == nil
    self.startTime = 0
  if self.lastStartTime == nil
    self.lastStartTime = 0
  return
GameTickTimeDelayHelper._jinit = (self, startTime) ->
  GameTickTimeDelayHelper._init_fields(self)
  self.startTime = startTime
  self.lastStartTime = 0
  return self
GameTickTimeDelayHelper.new = (...) ->
  self = setmetatable({}, GameTickTimeDelayHelper)
  GameTickTimeDelayHelper._jinit(self, ...)
  return self
GameTickTimeDelayHelper.setStartTime = =>
  self.startTime = require('java.lang.System').currentTimeMillis()
  return self.startTime
GameTickTimeDelayHelper.loop = =>
  if rawequal(self.lastStartTime, require('java.lang.Long').MIN_VALUE)
    self.timeDelta = 0
  else
    self.timeDelta = require('java.lang.System').currentTimeMillis() - self.lastStartTime
  return
GameTickTimeDelayHelper.getTimeFromStart = =>
  return self.startTime - self.lastStartTime
return GameTickTimeDelayHelper

