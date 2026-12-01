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
-- package org.allbinary.persistance
PlatformRecordIdUtil = {}
package.loaded['org.allbinary.persistance.PlatformRecordIdUtil'] = PlatformRecordIdUtil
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
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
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
PlatformRecordIdUtil.__index = PlatformRecordIdUtil
PlatformRecordIdUtil.className = 'PlatformRecordIdUtil'
PlatformRecordIdUtil.javaClassName = 'org.allbinary.persistance.PlatformRecordIdUtil'
PlatformRecordIdUtil._init_fields = =>
  self.PLATFORM_SHORT_NAME = 'HTML'
  return
PlatformRecordIdUtil._jinit = (self) ->
  PlatformRecordIdUtil._init_fields(self)
  return self
PlatformRecordIdUtil.new = ->
  return PlatformRecordIdUtil._jinit(setmetatable({}, PlatformRecordIdUtil))
PlatformRecordIdUtil.getInstance = ->
  return PlatformRecordIdUtil.instance_f
PlatformRecordIdUtil.getRecordId = (abeClientInformation, baseRecordId) =>
  return tostring(StringMaker.new()\append(abeClientInformation\toShortString())\append(CommonSeps.getInstance().UNDERSCORE)\append(self.PLATFORM_SHORT_NAME)\append(baseRecordId))
PlatformRecordIdUtil.instance_f = PlatformRecordIdUtil.new()
return PlatformRecordIdUtil

