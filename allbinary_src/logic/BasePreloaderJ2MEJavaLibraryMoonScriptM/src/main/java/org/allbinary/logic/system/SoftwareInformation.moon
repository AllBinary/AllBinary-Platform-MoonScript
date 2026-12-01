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
-- package org.allbinary.logic.system
SoftwareInformation = {}
package.loaded['org.allbinary.logic.system.SoftwareInformation'] = SoftwareInformation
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
KotlinUtil = java_lazy('org.allbinary.KotlinUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
SoftwareInformation.__index = SoftwareInformation
SoftwareInformation.className = 'SoftwareInformation'
SoftwareInformation.javaClassName = 'org.allbinary.logic.system.SoftwareInformation'
SoftwareInformation._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.shortName == nil
    self.shortName = nil
  if self.version == nil
    self.version = nil
  return
SoftwareInformation._jinit = (self, name, version, shortName) ->
  SoftwareInformation._init_fields(self)
  self.name_f = name
  self.version = version
  self.shortName = tostring(StringMaker.new()\append(shortName)\append(KotlinUtil.getShortName()))
  return self
SoftwareInformation.new = (...) ->
  self = setmetatable({}, SoftwareInformation)
  SoftwareInformation._jinit(self, ...)
  return self
SoftwareInformation.getName = =>
  return self.name_f
SoftwareInformation.getVersion = =>
  return self.version
SoftwareInformation.toShortString = =>
  return self.shortName
SoftwareInformation.toString = =>
  NAME = 'Name: '
  VERSION = 'Version: '
  stringBuffer = StringMaker.new()
  stringBuffer\append(NAME)
  stringBuffer\append(self\getName())
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(VERSION)
  stringBuffer\append(self\getVersion())
  return tostring(stringBuffer)
SoftwareInformation.__tostring = (self) ->
  return self\toString()
return SoftwareInformation

