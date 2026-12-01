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
-- package org.allbinary.game.displayable.canvas
GameRunnable = {}
package.loaded['org.allbinary.game.displayable.canvas.GameRunnable'] = GameRunnable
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
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
Runnable = require('java.lang.Runnable')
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
GameRunnable.__index = GameRunnable
GameRunnable.className = 'GameRunnable'
GameRunnable.javaClassName = 'org.allbinary.game.displayable.canvas.GameRunnable'
GameRunnable.java_implements = ' Runnable '
GameRunnable.java_interfaces = ->
  return {Runnable}
GameRunnable._init_fields = =>
  self.WAIT = 240
  self.FAST = 60
  self.waitInMillis = self.WAIT
  return
GameRunnable._jinit = (self) ->
  GameRunnable._init_fields(self)
  return self
GameRunnable.new = (...) ->
  self = setmetatable({}, GameRunnable)
  GameRunnable._jinit(self, ...)
  return self
GameRunnable.run = =>
  DisplayInfoSingleton.getInstance()\process()
  return
GameRunnable.processLoopSleep = =>
  require('java.lang.Thread').sleep(self.waitInMillis)
  return
return GameRunnable

