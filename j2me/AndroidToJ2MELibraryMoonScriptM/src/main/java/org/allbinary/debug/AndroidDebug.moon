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
-- package org.allbinary.debug
AndroidDebug = {}
package.loaded['org.allbinary.debug.AndroidDebug'] = AndroidDebug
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
Debug = java_lazy('android.os.Debug')
DebugInterface = require('org.allbinary.debug.DebugInterface')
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
AndroidDebug.__index = AndroidDebug
AndroidDebug.className = 'AndroidDebug'
AndroidDebug.javaClassName = 'org.allbinary.debug.AndroidDebug'
AndroidDebug.java_implements = ' DebugInterface '
AndroidDebug.java_interfaces = ->
  return {DebugInterface}
AndroidDebug._init_fields = =>
  self.startTime = require('java.lang.Long').MAX_VALUE
  self.running = false
  self.bufferSize = 32 * 1024 * 1024
  return
AndroidDebug._jinit = (self) ->
  AndroidDebug._init_fields(self)
  return self
AndroidDebug.new = ->
  return AndroidDebug._jinit(setmetatable({}, AndroidDebug))
AndroidDebug.start = =>
  self\setStartTime(require('java.lang.System').currentTimeMillis())
  Debug.startMethodTracing('trace', self.bufferSize)
  self\setRunning(true)
  return
AndroidDebug.stop = =>
  self.startTime = require('java.lang.Long').MAX_VALUE
  Debug.stopMethodTracing()
  self\setRunning(false)
  return
AndroidDebug.getMaxTime = =>
  return 120000
AndroidDebug.setStartTime = (startTime) =>
  self.startTime = startTime
  return
AndroidDebug.getStartTime = =>
  return self.startTime
AndroidDebug.setRunning = (running) =>
  self.running = running
  return
AndroidDebug.isRunning = =>
  return self.running
return AndroidDebug

