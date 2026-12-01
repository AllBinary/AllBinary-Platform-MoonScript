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
OperatingSystemFactory = {}
package.loaded['org.allbinary.logic.system.os.OperatingSystemFactory'] = OperatingSystemFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GenericOperatingSystem = java_lazy('org.allbinary.logic.system.os.GenericOperatingSystem')
NoOperatingSystem = java_lazy('org.allbinary.logic.system.os.NoOperatingSystem')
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
OperatingSystemFactory.__index = OperatingSystemFactory
OperatingSystemFactory.className = 'OperatingSystemFactory'
OperatingSystemFactory.javaClassName = 'org.allbinary.logic.system.os.OperatingSystemFactory'
OperatingSystemFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.genericOperatingSystem = NoOperatingSystem.NO_OPERATING_SYSTEM
  return
OperatingSystemFactory.getInstance = ->
  return OperatingSystemFactory.instance_f
OperatingSystemFactory._jinit = (self) ->
  OperatingSystemFactory._init_fields(self)
  return self
OperatingSystemFactory.new = (...) ->
  self = setmetatable({}, OperatingSystemFactory)
  OperatingSystemFactory._jinit(self, ...)
  return self
OperatingSystemFactory.getOperatingSystemInstance = =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    osString = tostring(StringMaker.new()\append('OperatingSystem Info: ')\append(tostring(self.genericOperatingSystem)))
    print(osString)
    self.logUtil\putF(osString, self, commonStrings.GET_INSTANCE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
  return self.genericOperatingSystem
OperatingSystemFactory.instance_f = OperatingSystemFactory.new()
return OperatingSystemFactory

