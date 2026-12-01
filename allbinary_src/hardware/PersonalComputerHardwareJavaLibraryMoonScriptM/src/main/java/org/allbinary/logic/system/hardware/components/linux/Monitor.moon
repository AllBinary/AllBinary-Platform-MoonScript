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
-- package org.allbinary.logic.system.hardware.components.linux
Monitor = {}
package.loaded['org.allbinary.logic.system.hardware.components.linux.Monitor'] = Monitor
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
HardwareComponentInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface')
MonitorInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.MonitorInterface')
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
Monitor.__index = Monitor
Monitor.className = 'Monitor'
Monitor.javaClassName = 'org.allbinary.logic.system.hardware.components.linux.Monitor'
Monitor.java_implements = ' HardwareComponentInterface MonitorInterface '
Monitor.java_interfaces = ->
  return {HardwareComponentInterface, MonitorInterface}
Monitor._init_fields = =>
  if self.data == nil
    self.data = nil
  return
Monitor._jinit = (self, data) ->
  Monitor._init_fields(self)
  self.data = data
  return self
Monitor.new = (...) ->
  self = setmetatable({}, Monitor)
  Monitor._jinit(self, ...)
  return self
Monitor.compareTo = (componentInterface) =>
  return true
Monitor.toString = =>
  return self.data
Monitor.__tostring = (self) ->
  return self\toString()
return Monitor

