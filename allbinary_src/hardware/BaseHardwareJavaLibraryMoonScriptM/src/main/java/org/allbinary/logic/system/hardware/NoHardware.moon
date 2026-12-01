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
-- package org.allbinary.logic.system.hardware
NoHardware = {}
package.loaded['org.allbinary.logic.system.hardware.NoHardware'] = NoHardware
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
HardwareComponentInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface')
NoHardwareComponent = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.NoHardwareComponent')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
HardwareInterface = require('org.allbinary.logic.system.hardware.HardwareInterface')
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
NoHardware.__index = NoHardware
NoHardware.className = 'NoHardware'
NoHardware.javaClassName = 'org.allbinary.logic.system.hardware.NoHardware'
NoHardware.java_implements = ' HardwareInterface '
NoHardware.java_interfaces = ->
  return {HardwareInterface}
NoHardware._jinit = (self) ->
  return self
NoHardware.new = ->
  return NoHardware._jinit(setmetatable({}, NoHardware))
NoHardware.getInstance = ->
  return NoHardware.instance_f
NoHardware.getComponent = (index) =>
  return NoHardwareComponent.getInstance()
NoHardware.toString = =>
  return 'No Hardware'
NoHardware.__tostring = (self) ->
  return self\toString()
NoHardware.compareTo = (hardwareInterface) =>
  return true
NoHardware.difference = (hardwareInterface) =>
  return StdUtil.getInstance().NULL_TABLE
NoHardware.instance_f = NoHardware.new()
return NoHardware

