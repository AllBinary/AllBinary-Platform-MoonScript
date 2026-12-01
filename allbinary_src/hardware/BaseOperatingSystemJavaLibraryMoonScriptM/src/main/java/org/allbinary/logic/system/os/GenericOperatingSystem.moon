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
GenericOperatingSystem = {}
package.loaded['org.allbinary.logic.system.os.GenericOperatingSystem'] = GenericOperatingSystem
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
OperatingSystemInterface = require('org.allbinary.logic.system.os.OperatingSystemInterface')
SystemProperties = java_lazy('org.allbinary.logic.system.os.SystemProperties')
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
GenericOperatingSystem.__index = GenericOperatingSystem
GenericOperatingSystem.className = 'GenericOperatingSystem'
GenericOperatingSystem.javaClassName = 'org.allbinary.logic.system.os.GenericOperatingSystem'
GenericOperatingSystem.java_implements = ' OperatingSystemInterface '
GenericOperatingSystem.java_interfaces = ->
  return {OperatingSystemInterface}
GenericOperatingSystem._init_fields = =>
  if self.osName == nil
    self.osName = nil
  if self.osArch == nil
    self.osArch = nil
  if self.osVersion == nil
    self.osVersion = nil
  self.characterSet = CharacterSet.new()
  self.scalable = false
  return
GenericOperatingSystem._jinit = (self) ->
  GenericOperatingSystem._init_fields(self)
  systemProperties = SystemProperties.getInstance()
  stringValidationUtil = StringValidationUtil.getInstance()
  EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  if stringValidationUtil\isEmpty(systemProperties\getName())
    self.osName = EMPTY_STRING
  else
    self.osName = systemProperties\getName()
  if stringValidationUtil\isEmpty(systemProperties\getArch())
    self.osArch = EMPTY_STRING
  else
    self.osArch = systemProperties\getArch()
  if stringValidationUtil\isEmpty(systemProperties\getVersion())
    self.osVersion = EMPTY_STRING
  else
    self.osVersion = systemProperties\getVersion()
  return self
GenericOperatingSystem.new = (...) ->
  self = setmetatable({}, GenericOperatingSystem)
  GenericOperatingSystem._jinit(self, ...)
  return self
GenericOperatingSystem.getName = =>
  return self.osName
GenericOperatingSystem.getVersion = =>
  return self.osVersion
GenericOperatingSystem.getArch = =>
  return self.osArch
GenericOperatingSystem.getCharacterSet = =>
  return self.characterSet
GenericOperatingSystem.isOverScan = =>
  return false
GenericOperatingSystem.getOverScanXPercent = =>
  return 100
GenericOperatingSystem.getOverScanYPercent = =>
  return 100
GenericOperatingSystem.isScalable = =>
  return self.scalable
GenericOperatingSystem.isAutoHide = =>
  return false
GenericOperatingSystem.toString = =>
  NEW_LINE = CommonSeps.getInstance().NEW_LINE
  osBuffer = StringMaker.new()
  osBuffer\append('Operating System Info: \n')
  osBuffer\append(self\getName())
  osBuffer\append(NEW_LINE)
  osBuffer\append(self\getArch())
  osBuffer\append(NEW_LINE)
  osBuffer\append(self\getVersion())
  osBuffer\append(NEW_LINE)
  osBuffer\append(StringUtil.getInstance()\toString(self\getCharacterSet()))
  osBuffer\append(NEW_LINE)
  return tostring(osBuffer)
GenericOperatingSystem.__tostring = (self) ->
  return self\toString()
return GenericOperatingSystem

