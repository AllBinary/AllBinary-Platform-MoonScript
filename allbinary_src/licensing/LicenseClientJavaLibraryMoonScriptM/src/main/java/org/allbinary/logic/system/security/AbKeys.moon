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
-- package org.allbinary.logic.system.security
AbKeys = {}
package.loaded['org.allbinary.logic.system.security.AbKeys'] = AbKeys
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
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
AbeLicenseInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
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
AbKeys.__index = AbKeys
AbKeys.className = 'AbKeys'
AbKeys.javaClassName = 'org.allbinary.logic.system.security.AbKeys'
AbKeys._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
AbKeys.getInstance = ->
  return AbKeys.instance_f
AbKeys._jinit = (self) ->
  AbKeys._init_fields(self)
  return self
AbKeys.new = (...) ->
  self = setmetatable({}, AbKeys)
  AbKeys._jinit(self, ...)
  return self
AbKeys.getKey = (abeClientInformation, keyName) =>
  jm_fn_3 = ->
    self.logUtil\putF(require('allbinary_java').to_string('Getting Key: ') .. require('allbinary_java').to_string(keyName), self, 'getKey')
    if rawequal(((keyName < 'DirectX 8' and (-1)) or (keyName > 'DirectX 8' and 1) or 0), 0) or rawequal(((keyName < 'DirectX' and (-1)) or (keyName > 'DirectX' and 1) or 0), 0) or rawequal(((keyName < 'Low Level' and (-1)) or (keyName > 'Low Level' and 1) or 0), 0) or rawequal(((keyName < 'System Drivers' and (-1)) or (keyName > 'System Drivers' and 1) or 0), 0)
      do
        return '__jreturn', 'Temp For Input Library'
    do
      return '__jreturn', AbeLicenseInterfaceFactory.getInstance()\getLicenseInstance(abeClientInformation)\getKey(keyName)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbKeys.instance_f = AbKeys.new()
return AbKeys

