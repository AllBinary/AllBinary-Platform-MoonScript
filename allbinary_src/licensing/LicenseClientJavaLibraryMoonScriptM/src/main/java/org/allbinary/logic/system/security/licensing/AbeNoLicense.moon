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
-- package org.allbinary.logic.system.security.licensing
AbeNoLicense = {}
package.loaded['org.allbinary.logic.system.security.licensing.AbeNoLicense'] = AbeNoLicense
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AbeLicenseInterface = require('org.allbinary.logic.system.security.licensing.AbeLicenseInterface')
LicenseType = java_lazy('org.allbinary.logic.system.security.licensing.LicenseType')
LicenseTypeFactory = java_lazy('org.allbinary.logic.system.security.licensing.LicenseTypeFactory')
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
AbeNoLicense.__index = AbeNoLicense
AbeNoLicense.className = 'AbeNoLicense'
AbeNoLicense.javaClassName = 'org.allbinary.logic.system.security.licensing.AbeNoLicense'
AbeNoLicense.java_implements = ' AbeLicenseInterface '
AbeNoLicense.java_interfaces = ->
  return {AbeLicenseInterface}
AbeNoLicense._init_fields = =>
  self.serverVector = BasicArrayListD.new()
  return
AbeNoLicense._jinit = (self) ->
  AbeNoLicense._init_fields(self)
  return self
AbeNoLicense.new = (...) ->
  self = setmetatable({}, AbeNoLicense)
  AbeNoLicense._jinit(self, ...)
  return self
AbeNoLicense.getInstance = ->
  return AbeNoLicense.abeNoLicense
AbeNoLicense.hasKey = =>
  return false
AbeNoLicense.getKey = (keyName) =>
  return StringUtil.getInstance().EMPTY_STRING
AbeNoLicense.getLicenseId = =>
  return StringUtil.getInstance().EMPTY_STRING
AbeNoLicense.getSpecial = =>
  return StringUtil.getInstance().EMPTY_STRING
AbeNoLicense.getServers = =>
  return self.serverVector
AbeNoLicense.isValid = =>
  return false
AbeNoLicense.getLicenseType = =>
  return LicenseTypeFactory.getInstance().UNKNOWN
AbeNoLicense.abeNoLicense = AbeNoLicense.new()
return AbeNoLicense

