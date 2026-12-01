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
-- package org.allbinary.logic.system.os
OperatingSystemInterface = {}
package.loaded['org.allbinary.logic.system.os.OperatingSystemInterface'] = OperatingSystemInterface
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
CharacterSet = java_lazy('org.allbinary.logic.java.character.CharacterSet')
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
OperatingSystemInterface.__index = OperatingSystemInterface
OperatingSystemInterface.className = 'OperatingSystemInterface'
OperatingSystemInterface.javaClassName = 'org.allbinary.logic.system.os.OperatingSystemInterface'
OperatingSystemInterface.getName = =>
  error('abstract method getName')
  return
OperatingSystemInterface.getVersion = =>
  error('abstract method getVersion')
  return
OperatingSystemInterface.getArch = =>
  error('abstract method getArch')
  return
OperatingSystemInterface.getCharacterSet = =>
  error('abstract method getCharacterSet')
  return
OperatingSystemInterface.isOverScan = =>
  error('abstract method isOverScan')
  return
OperatingSystemInterface.getOverScanXPercent = =>
  error('abstract method getOverScanXPercent')
  return
OperatingSystemInterface.getOverScanYPercent = =>
  error('abstract method getOverScanYPercent')
  return
OperatingSystemInterface.isScalable = =>
  error('abstract method isScalable')
  return
OperatingSystemInterface.isAutoHide = =>
  error('abstract method isAutoHide')
  return
OperatingSystemInterface.toString = =>
  error('abstract method toString')
  return
OperatingSystemInterface.__tostring = (self) ->
  return self\toString()
return OperatingSystemInterface

