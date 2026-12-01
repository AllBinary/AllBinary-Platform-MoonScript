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
-- package org.allbinary.midlet
ExitRunnable = {}
package.loaded['org.allbinary.midlet.ExitRunnable'] = ExitRunnable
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
NullCanvas = java_lazy('javax.microedition.lcdui.NullCanvas')
Processor = java_lazy('org.allbinary.canvas.Processor')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Runnable = require('java.lang.Runnable')
AllBinaryMidlet = java_lazy('org.allbinary.midlet.AllBinaryMidlet')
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
ExitRunnable.__index = ExitRunnable
ExitRunnable.className = 'ExitRunnable'
ExitRunnable.javaClassName = 'org.allbinary.midlet.ExitRunnable'
ExitRunnable.java_implements = ' Runnable '
ExitRunnable.java_interfaces = ->
  return {Runnable}
ExitRunnable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.midlet == nil
    self.midlet = nil
  if self.processor == nil
    self.processor = nil
  if self.isProgress == nil
    self.isProgress = false
  return
ExitRunnable._jinit = (self, midlet, processor, isProgress) ->
  ExitRunnable._init_fields(self)
  self.midlet = midlet
  self.isProgress = isProgress
  self.processor = processor
  return self
ExitRunnable.new = (...) ->
  self = setmetatable({}, ExitRunnable)
  ExitRunnable._jinit(self, ...)
  return self
ExitRunnable.run = =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
    self.midlet\destroyAppInRunnable(false, self.isProgress)
    self.midlet\setDisplay(NullCanvas.NULL_CANVAS)
    self.midlet\notifyDestroyed()
    self.logUtil\putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
    self.processor\process()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
    jm_fn_4 = ->
      self.processor\process()
      return
    try_ok_jm5, try_error_jm6, try_value_jm7 = pcall(jm_fn_4)
    if not try_ok_jm5
      e2 = try_error_jm6
      if type(e2) != 'table'
        e2 = require('java.lang.RuntimeException').new(tostring(e2))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  return
return ExitRunnable

